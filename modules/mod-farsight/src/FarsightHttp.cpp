/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* mod-farsight HTTP + WebSocket server. Everything here runs on one thread
* (the io_context thread); the world/map threads only post to it.
*/

#include "FarsightHttp.h"
#include "FarsightSnapshot.h"
#include "Log.h"

#include <boost/asio/executor_work_guard.hpp>
#include <boost/asio/io_context.hpp>
#include <boost/asio/ip/tcp.hpp>
#include <boost/asio/post.hpp>
#include <boost/beast/core.hpp>
#include <boost/beast/http.hpp>
#include <boost/beast/websocket.hpp>

#include <atomic>
#include <charconv>
#include <chrono>
#include <deque>
#include <mutex>
#include <optional>
#include <string_view>
#include <thread>
#include <vector>

namespace net = boost::asio;
namespace beast = boost::beast;
namespace http = beast::http;
namespace websocket = beast::websocket;
using tcp = net::ip::tcp;

namespace Farsight
{
    namespace
    {
        constexpr size_t MaxQueuedMessages = 256;   // per WebSocket client; slower clients are dropped
        constexpr size_t DefaultEventLimit = 1000;
        constexpr size_t MaxEventLimit = 5000;
        constexpr char const* ServerName = "mod-farsight";

        uint64_t NowMs()
        {
            return uint64_t(std::chrono::duration_cast<std::chrono::milliseconds>(
                std::chrono::system_clock::now().time_since_epoch()).count());
        }

        // Compares without returning early, so the time taken doesn't leak the token.
        bool TokenEquals(std::string_view given, std::string_view expected)
        {
            size_t const n = given.size() > expected.size() ? given.size() : expected.size();
            unsigned char diff = given.size() == expected.size() ? 0 : 1;
            for (size_t i = 0; i < n; ++i)
            {
                unsigned char a = i < given.size() ? static_cast<unsigned char>(given[i]) : 0;
                unsigned char b = i < expected.size() ? static_cast<unsigned char>(expected[i]) : 0;
                diff |= static_cast<unsigned char>(a ^ b);
            }
            return diff == 0;
        }

        std::string_view ToStd(boost::core::string_view s) { return std::string_view(s.data(), s.size()); }

        // Returns the value of "name" in a query string such as "since=5&limit=10".
        std::optional<std::string_view> QueryParam(std::string_view query, std::string_view name)
        {
            while (!query.empty())
            {
                size_t const amp = query.find('&');
                std::string_view pair = query.substr(0, amp);
                size_t const eq = pair.find('=');
                if (pair.substr(0, eq) == name)
                    return eq == std::string_view::npos ? std::string_view() : pair.substr(eq + 1);
                if (amp == std::string_view::npos)
                    break;
                query.remove_prefix(amp + 1);
            }
            return std::nullopt;
        }

        bool ParseU64(std::string_view s, uint64_t& out)
        {
            if (s.empty())
                return false;
            auto [ptr, ec] = std::from_chars(s.data(), s.data() + s.size(), out);
            return ec == std::errc() && ptr == s.data() + s.size();
        }
    }

    class WsSession;

    class HttpServer::Impl
    {
    public:
        explicit Impl(Callbacks callbacks) : callbacks(std::move(callbacks)), ioc(1) { }

        bool Start(std::string const& bindIp, uint16_t port, std::string const& tokenIn,
            uint32_t maxClientsIn, std::string& error);
        void Shutdown();

        http::response<http::string_body> Handle(http::request<http::string_body> const& req);
        std::optional<http::response<http::string_body>> CheckStreamRequest(
            http::request<http::string_body> const& req);

        void Register(std::shared_ptr<WsSession> const& session);
        void Broadcast(std::shared_ptr<std::string const> const& msg);
        std::shared_ptr<std::string const> Latest() const
        {
            std::lock_guard<std::mutex> guard(snapLock);
            return latestSnapshot;
        }
        void SetLatest(std::shared_ptr<std::string const> json)
        {
            std::lock_guard<std::mutex> guard(snapLock);
            latestSnapshot = std::move(json);
        }

        // Declared before ioc on purpose: handlers destroyed with ioc still touch these.
        Callbacks callbacks;
        std::string token;
        uint32_t maxClients = 8;
        std::atomic<uint32_t> clients{ 0 };
        std::atomic<uint32_t> streams{ 0 };
        std::atomic<uint64_t> lastSnapshotMs{ 0 };
        std::atomic<bool> running{ false };
        mutable std::mutex snapLock;
        std::shared_ptr<std::string const> latestSnapshot;
        std::vector<std::weak_ptr<WsSession>> wsSessions;   // io thread only

        net::io_context ioc;
        std::optional<net::executor_work_guard<net::io_context::executor_type>> work;
        std::unique_ptr<tcp::acceptor> acceptor;
        std::thread thread;

    private:
        void DoAccept();
        http::response<http::string_body> MakeResponse(http::request<http::string_body> const& req,
            http::status status, std::string body);
        bool Authorized(http::request<http::string_body> const& req) const;
    };

    // ---------------------------------------------------------------- WebSocket

    class WsSession : public std::enable_shared_from_this<WsSession>
    {
    public:
        WsSession(tcp::socket&& socket, HttpServer::Impl& impl) : _ws(std::move(socket)), _impl(impl)
        {
            ++_impl.clients;
            ++_impl.streams;
        }

        ~WsSession()
        {
            --_impl.streams;
            --_impl.clients;
        }

        void Run(http::request<http::string_body> req)
        {
            _ws.set_option(websocket::stream_base::timeout::suggested(beast::role_type::server));
            _ws.set_option(websocket::stream_base::decorator([](websocket::response_type& res)
            {
                res.set(http::field::server, ServerName);
            }));
            _ws.read_message_max(4096);   // clients only send pings/close
            _ws.auto_fragment(false);     // one frame per message

            auto request = std::make_shared<http::request<http::string_body>>(std::move(req));
            _ws.async_accept(*request, [self = shared_from_this(), request](beast::error_code ec)
            {
                self->OnAccept(ec);
            });
        }

        void Send(std::shared_ptr<std::string const> const& msg)
        {
            if (_closed)
                return;
            if (_queue.size() >= MaxQueuedMessages)
            {
                SF_LOG_WARN("modules", "[mod-farsight] Dropping a stream client that fell %u messages behind.",
                    unsigned(_queue.size()));
                Abort();
                return;
            }
            _queue.push_back(msg);
            if (_queue.size() == 1)
                DoWrite();
        }

    private:
        void OnAccept(beast::error_code ec)
        {
            if (ec)
                return;
            _impl.Register(shared_from_this());
            if (auto snap = _impl.Latest())
                Send(snap);
            DoRead();
        }

        void DoRead()
        {
            _ws.async_read(_readBuffer, [self = shared_from_this()](beast::error_code ec, std::size_t bytes)
            {
                if (ec)
                {
                    self->_closed = true;
                    return;
                }
                self->_readBuffer.consume(bytes);   // ignore anything a client sends
                self->DoRead();
            });
        }

        void DoWrite()
        {
            _ws.text(true);
            _ws.async_write(net::buffer(*_queue.front()), [self = shared_from_this()](beast::error_code ec, std::size_t)
            {
                if (ec)
                {
                    self->_closed = true;
                    self->_queue.clear();
                    return;
                }
                self->_queue.pop_front();
                if (!self->_queue.empty() && !self->_closed)
                    self->DoWrite();
            });
        }

        void Abort()
        {
            _closed = true;
            _queue.clear();
            beast::get_lowest_layer(_ws).close();   // cancels the pending read/write
        }

        websocket::stream<beast::tcp_stream> _ws;
        beast::flat_buffer _readBuffer;
        std::deque<std::shared_ptr<std::string const>> _queue;
        bool _closed = false;
        HttpServer::Impl& _impl;
    };

    // --------------------------------------------------------------------- HTTP

    class HttpSession : public std::enable_shared_from_this<HttpSession>
    {
    public:
        HttpSession(tcp::socket&& socket, HttpServer::Impl& impl) : _stream(std::move(socket)), _impl(impl)
        {
            ++_impl.clients;
        }

        ~HttpSession() { --_impl.clients; }

        void Run() { DoRead(); }

    private:
        void DoRead()
        {
            _parser.emplace();
            _parser->header_limit(8 * 1024);
            _parser->body_limit(4 * 1024);
            _stream.expires_after(std::chrono::seconds(30));
            http::async_read(_stream, _buffer, *_parser, [self = shared_from_this()](beast::error_code ec, std::size_t)
            {
                self->OnRead(ec);
            });
        }

        void OnRead(beast::error_code ec)
        {
            if (ec)
            {
                if (ec == http::error::end_of_stream)
                    Close();
                return;
            }

            http::request<http::string_body> req = _parser->release();

            if (websocket::is_upgrade(req))
            {
                if (auto refusal = _impl.CheckStreamRequest(req))
                {
                    refusal->keep_alive(false);
                    Send(std::move(*refusal));
                    return;
                }
                _stream.expires_never();
                std::make_shared<WsSession>(_stream.release_socket(), _impl)->Run(std::move(req));
                return;
            }

            Send(_impl.Handle(req));
        }

        void Send(http::response<http::string_body>&& res)
        {
            bool const close = res.need_eof();
            auto response = std::make_shared<http::response<http::string_body>>(std::move(res));
            http::async_write(_stream, *response, [self = shared_from_this(), response, close](beast::error_code ec, std::size_t)
            {
                if (ec)
                    return;
                if (close)
                    self->Close();
                else
                    self->DoRead();
            });
        }

        void Close()
        {
            beast::error_code ec;
            _stream.socket().shutdown(tcp::socket::shutdown_send, ec);
        }

        beast::tcp_stream _stream;
        beast::flat_buffer _buffer;
        std::optional<http::request_parser<http::string_body>> _parser;
        HttpServer::Impl& _impl;
    };

    // --------------------------------------------------------------------- Impl

    bool HttpServer::Impl::Start(std::string const& bindIp, uint16_t port, std::string const& tokenIn,
        uint32_t maxClientsIn, std::string& error)
    {
        token = tokenIn;
        maxClients = maxClientsIn ? maxClientsIn : 1;

        beast::error_code ec;
        net::ip::address const address = net::ip::make_address(bindIp, ec);
        if (ec)
        {
            error = "bad bind address '" + bindIp + "': " + ec.message();
            return false;
        }
        if (!address.is_loopback())
        {
            error = "bind address '" + bindIp + "' is not a loopback address; refusing to listen on it";
            return false;
        }

        tcp::endpoint const endpoint(address, port);
        acceptor = std::make_unique<tcp::acceptor>(ioc);
        acceptor->open(endpoint.protocol(), ec);
        if (!ec)
            acceptor->set_option(net::socket_base::reuse_address(true), ec);
        if (!ec)
            acceptor->bind(endpoint, ec);
        if (!ec)
            acceptor->listen(16, ec);
        if (ec)
        {
            error = "cannot listen on " + bindIp + ":" + std::to_string(port) + ": " + ec.message();
            acceptor.reset();
            return false;
        }

        DoAccept();
        work.emplace(ioc.get_executor());
        running = true;
        thread = std::thread([this]
        {
            for (;;)
            {
                try
                {
                    ioc.run();
                    break;
                }
                catch (std::exception const& e)
                {
                    SF_LOG_ERROR("modules", "[mod-farsight] HTTP thread error: %s", e.what());
                }
            }
        });
        return true;
    }

    void HttpServer::Impl::Shutdown()
    {
        running = false;
        work.reset();
        ioc.stop();
        if (thread.joinable())
            thread.join();
        // Sockets and pending handlers are destroyed with the io_context.
    }

    void HttpServer::Impl::DoAccept()
    {
        acceptor->async_accept([this](beast::error_code ec, tcp::socket socket)
        {
            if (ec)
            {
                if (ec == net::error::operation_aborted || !acceptor->is_open())
                    return;
            }
            else if (clients.load() >= maxClients)
            {
                beast::error_code ignored;
                socket.close(ignored);
            }
            else
                std::make_shared<HttpSession>(std::move(socket), *this)->Run();

            DoAccept();
        });
    }

    bool HttpServer::Impl::Authorized(http::request<http::string_body> const& req) const
    {
        std::string_view header = ToStd(req[http::field::authorization]);
        constexpr std::string_view prefix = "Bearer ";
        if (token.empty() || header.size() <= prefix.size() || header.substr(0, prefix.size()) != prefix)
            return false;
        return TokenEquals(header.substr(prefix.size()), token);
    }

    http::response<http::string_body> HttpServer::Impl::MakeResponse(http::request<http::string_body> const& req,
        http::status status, std::string body)
    {
        http::response<http::string_body> res{ status, req.version() };
        res.set(http::field::server, ServerName);
        res.set(http::field::content_type, "application/json");
        res.set(http::field::cache_control, "no-store");
        if (status == http::status::unauthorized)
            res.set(http::field::www_authenticate, "Bearer");
        res.keep_alive(req.keep_alive());
        res.body() = std::move(body);
        res.prepare_payload();
        return res;
    }

    std::optional<http::response<http::string_body>> HttpServer::Impl::CheckStreamRequest(
        http::request<http::string_body> const& req)
    {
        if (!Authorized(req))
            return MakeResponse(req, http::status::unauthorized, R"({"error":"unauthorized"})");
        std::string_view target = ToStd(req.target());
        if (target.substr(0, target.find('?')) != "/v1/stream")
            return MakeResponse(req, http::status::not_found, R"({"error":"not found"})");
        return std::nullopt;
    }

    http::response<http::string_body> HttpServer::Impl::Handle(http::request<http::string_body> const& req)
    {
        if (!Authorized(req))
            return MakeResponse(req, http::status::unauthorized, R"({"error":"unauthorized"})");
        if (req.method() != http::verb::get)
            return MakeResponse(req, http::status::method_not_allowed, R"({"error":"read-only: GET only"})");

        std::string_view const target = ToStd(req.target());
        size_t const qmark = target.find('?');
        std::string_view const path = target.substr(0, qmark);
        std::string_view const query = qmark == std::string_view::npos ? std::string_view() : target.substr(qmark + 1);

        if (path == "/v1/health")
            return MakeResponse(req, http::status::ok, callbacks.health());

        if (path == "/v1/snapshot")
        {
            if (auto snap = Latest())
                return MakeResponse(req, http::status::ok, *snap);
            return MakeResponse(req, http::status::service_unavailable, R"({"error":"no snapshot yet"})");
        }

        if (path == "/v1/events")
        {
            uint64_t since = 0;
            uint64_t limit = DefaultEventLimit;
            if (auto s = QueryParam(query, "since"); s && !ParseU64(*s, since))
                return MakeResponse(req, http::status::bad_request, R"({"error":"bad since"})");
            if (auto l = QueryParam(query, "limit"); l && (!ParseU64(*l, limit) || limit == 0))
                return MakeResponse(req, http::status::bad_request, R"({"error":"bad limit"})");
            if (limit > MaxEventLimit)
                limit = MaxEventLimit;
            return MakeResponse(req, http::status::ok, callbacks.events(since, size_t(limit)));
        }

        if (path == "/v1/stream")
            return MakeResponse(req, http::status::upgrade_required, R"({"error":"use a WebSocket"})");

        if ((path == "/v1/combat" || path == "/v1/combat/start" || path == "/v1/combat/stop") && callbacks.combat)
        {
            auto [status, body] = callbacks.combat(path, query);
            return MakeResponse(req, http::status(status), body);
        }

        if (path == "/v1/path" && callbacks.path)
        {
            auto [status, body] = callbacks.path(query);
            return MakeResponse(req, http::status(status), body);
        }

        if (path == "/v1/units" && callbacks.units)
        {
            auto [status, body] = callbacks.units(query);
            return MakeResponse(req, http::status(status), body);
        }

        if (path == "/v1/player" && callbacks.player)
        {
            auto [status, body] = callbacks.player(query);
            return MakeResponse(req, http::status(status), body);
        }

        return MakeResponse(req, http::status::not_found, R"({"error":"not found"})");
    }

    void HttpServer::Impl::Register(std::shared_ptr<WsSession> const& session)
    {
        std::erase_if(wsSessions, [](std::weak_ptr<WsSession> const& w) { return w.expired(); });
        wsSessions.push_back(session);
    }

    void HttpServer::Impl::Broadcast(std::shared_ptr<std::string const> const& msg)
    {
        bool expired = false;
        for (std::weak_ptr<WsSession> const& weak : wsSessions)
        {
            if (std::shared_ptr<WsSession> session = weak.lock())
                session->Send(msg);
            else
                expired = true;
        }
        if (expired)
            std::erase_if(wsSessions, [](std::weak_ptr<WsSession> const& w) { return w.expired(); });
    }

    // --------------------------------------------------------------- HttpServer

    namespace
    {
        std::mutex g_implLock;   // guards HttpServer::_impl against Stop() racing a publish
    }

    HttpServer::HttpServer(Callbacks callbacks) : _callbacks(std::move(callbacks)) { }

    HttpServer::~HttpServer()
    {
        Stop();
    }

    bool HttpServer::Start(std::string const& bindIp, uint16_t port, std::string const& token,
        uint32_t maxClients, std::string& error)
    {
        Stop();
        auto impl = std::make_shared<Impl>(_callbacks);
        if (!impl->Start(bindIp, port, token, maxClients, error))
            return false;
        std::lock_guard<std::mutex> guard(g_implLock);
        _impl = std::move(impl);
        return true;
    }

    void HttpServer::Stop()
    {
        std::shared_ptr<Impl> impl;
        {
            std::lock_guard<std::mutex> guard(g_implLock);
            impl = std::move(_impl);
        }
        if (impl)
            impl->Shutdown();
    }

    bool HttpServer::Running() const
    {
        std::lock_guard<std::mutex> guard(g_implLock);
        return _impl && _impl->running.load();
    }

    void HttpServer::PublishSnapshot(std::shared_ptr<Snapshot const> snap, std::string revision)
    {
        std::lock_guard<std::mutex> guard(g_implLock);
        if (!_impl)
            return;
        Impl* impl = _impl.get();   // handlers never outlive the Impl that owns their io_context
        net::post(impl->ioc, [impl, snap = std::move(snap), revision = std::move(revision)]
        {
            auto json = std::make_shared<std::string const>(SerializeSnapshot(*snap, revision));
            impl->SetLatest(json);
            impl->lastSnapshotMs = NowMs();
            impl->Broadcast(json);
        });
    }

    void HttpServer::PublishEvent(std::shared_ptr<std::string const> json)
    {
        std::lock_guard<std::mutex> guard(g_implLock);
        if (!_impl)
            return;
        Impl* impl = _impl.get();
        net::post(impl->ioc, [impl, json = std::move(json)]
        {
            impl->Broadcast(json);
        });
    }

    uint32_t HttpServer::ClientCount() const
    {
        std::lock_guard<std::mutex> guard(g_implLock);
        return _impl ? _impl->clients.load() : 0;
    }

    uint32_t HttpServer::StreamCount() const
    {
        std::lock_guard<std::mutex> guard(g_implLock);
        return _impl ? _impl->streams.load() : 0;
    }

    uint64_t HttpServer::LastSnapshotMs() const
    {
        std::lock_guard<std::mutex> guard(g_implLock);
        return _impl ? _impl->lastSnapshotMs.load() : 0;
    }
}
