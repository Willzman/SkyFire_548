/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* mod-farsight: read-only HTTP + WebSocket endpoint on its own thread
* (Boost.Beast). Loopback addresses only, bearer token on every request.
*/

#ifndef MOD_FARSIGHT_HTTP_H
#define MOD_FARSIGHT_HTTP_H

#include <cstdint>
#include <functional>
#include <memory>
#include <string>

namespace Farsight
{
    struct Snapshot;

    class HttpServer
    {
    public:
        struct Callbacks
        {
            std::function<std::string()> health;                          // GET /v1/health
            std::function<std::string(uint64_t since, size_t limit)> events; // GET /v1/events
            // GET /v1/path: status code and body. Answered by the world thread (the io thread waits).
            std::function<std::pair<int, std::string>(std::string_view query)> path;
            // GET /v1/units: live creatures near a character. Answered by the world thread.
            std::function<std::pair<int, std::string>(std::string_view query)> units;
            // GET /v1/combat, /v1/combat/start, /v1/combat/stop (combat log capture for tests).
            std::function<std::pair<int, std::string>(std::string_view path, std::string_view query)> combat;
            // GET /v1/player: one online character's live stats, bags and quest state. Answered by the world thread.
            std::function<std::pair<int, std::string>(std::string_view query)> player;
        };

        explicit HttpServer(Callbacks callbacks);
        ~HttpServer();

        HttpServer(HttpServer const&) = delete;
        HttpServer& operator=(HttpServer const&) = delete;

        bool Start(std::string const& bindIp, uint16_t port, std::string const& token,
            uint32_t maxClients, std::string& error);
        void Stop();
        bool Running() const;

        // Thread-safe. The snapshot is serialised on the HTTP thread, then sent to
        // every WebSocket client and kept for GET /v1/snapshot.
        void PublishSnapshot(std::shared_ptr<Snapshot const> snap, std::string revision);
        // Thread-safe. Sends one event (already JSON) to every WebSocket client.
        void PublishEvent(std::shared_ptr<std::string const> json);

        uint32_t ClientCount() const;
        uint32_t StreamCount() const;
        uint64_t LastSnapshotMs() const;   // wall-clock ms when the last snapshot was published, 0 if none

        class Impl;   // defined in FarsightHttp.cpp

    private:
        std::shared_ptr<Impl> _impl;
        Callbacks _callbacks;
    };
}

#endif
