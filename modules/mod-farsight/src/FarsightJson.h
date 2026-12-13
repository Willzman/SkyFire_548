/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* mod-farsight: a minimal JSON writer (no allocation beyond the output string).
* Kept free of game headers so the HTTP thread can use it too.
*/

#ifndef MOD_FARSIGHT_JSON_H
#define MOD_FARSIGHT_JSON_H

#include <cmath>
#include <cstdio>
#include <string>
#include <string_view>
#include <type_traits>
#include <vector>

namespace Farsight
{
    class JsonWriter
    {
    public:
        explicit JsonWriter(std::string& out) : _out(out) { }

        JsonWriter& BeginObject() { Separate(); _out += '{'; _first.push_back(true); return *this; }
        JsonWriter& EndObject() { _out += '}'; _first.pop_back(); return *this; }
        JsonWriter& BeginArray() { Separate(); _out += '['; _first.push_back(true); return *this; }
        JsonWriter& EndArray() { _out += ']'; _first.pop_back(); return *this; }

        JsonWriter& Key(std::string_view key)
        {
            Separate();
            AppendString(key);
            _out += ':';
            _afterKey = true;
            return *this;
        }

        JsonWriter& Value(std::string_view s) { Separate(); AppendString(s); return *this; }
        JsonWriter& Value(char const* s) { return Value(std::string_view(s ? s : "")); }
        JsonWriter& Value(std::string const& s) { return Value(std::string_view(s)); }
        JsonWriter& Value(bool b) { Separate(); _out += b ? "true" : "false"; return *this; }
        JsonWriter& Null() { Separate(); _out += "null"; return *this; }

        template<class T, std::enable_if_t<std::is_integral_v<T> && !std::is_same_v<T, bool>, int> = 0>
        JsonWriter& Value(T v)
        {
            Separate();
            _out += std::to_string(v);
            return *this;
        }

        JsonWriter& Value(double v, int precision = 2)
        {
            Separate();
            if (!std::isfinite(v))
            {
                _out += "null";
                return *this;
            }
            char buf[64];
            int n = std::snprintf(buf, sizeof(buf), "%.*f", precision, v);
            if (n > 0)
                _out.append(buf, size_t(n) < sizeof(buf) ? size_t(n) : sizeof(buf) - 1);
            return *this;
        }

        // Appends an already-serialised JSON value as is.
        JsonWriter& Raw(std::string_view json) { Separate(); _out += json; return *this; }

        // 64-bit GUIDs do not fit a JSON number safely; write them as hex strings.
        JsonWriter& Guid(unsigned long long guid)
        {
            Separate();
            char buf[24];
            std::snprintf(buf, sizeof(buf), "\"0x%016llX\"", guid);
            _out += buf;
            return *this;
        }

    private:
        void Separate()
        {
            if (_afterKey)
            {
                _afterKey = false;
                return;
            }
            if (!_first.empty())
            {
                if (!_first.back())
                    _out += ',';
                _first.back() = false;
            }
        }

        void AppendString(std::string_view s)
        {
            _out += '"';
            for (char c : s)
            {
                switch (c)
                {
                    case '"': _out += "\\\""; break;
                    case '\\': _out += "\\\\"; break;
                    case '\n': _out += "\\n"; break;
                    case '\r': _out += "\\r"; break;
                    case '\t': _out += "\\t"; break;
                    default:
                        if (static_cast<unsigned char>(c) < 0x20)
                        {
                            char buf[8];
                            std::snprintf(buf, sizeof(buf), "\\u%04x", unsigned(static_cast<unsigned char>(c)));
                            _out += buf;
                        }
                        else
                            _out += c;
                }
            }
            _out += '"';
        }

        std::string& _out;
        std::vector<bool> _first;
        bool _afterKey = false;
    };
}

#endif
