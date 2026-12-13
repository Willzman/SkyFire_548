/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* mod-farsight: bounded event buffer. Written from the world thread and the map
* update threads, read from the HTTP thread; one mutex guards it.
*/

#ifndef MOD_FARSIGHT_EVENTS_H
#define MOD_FARSIGHT_EVENTS_H

#include <cstdint>
#include <deque>
#include <memory>
#include <mutex>
#include <string>

namespace Farsight
{
    class EventBuffer
    {
    public:
        // Assigns the next sequence number; buildJson(seq) must return the full event object.
        template<class Build>
        std::shared_ptr<std::string const> Push(Build&& buildJson)
        {
            std::lock_guard<std::mutex> guard(_lock);
            uint64_t const seq = ++_lastSeq;
            auto json = std::make_shared<std::string const>(buildJson(seq));
            _events.push_back(Entry{ seq, json });
            while (_events.size() > _capacity)
                _events.pop_front();
            return json;
        }

        void SetCapacity(size_t capacity);

        // {"first_seq":..,"last_seq":..,"more":bool,"events":[...]} for events with seq > since.
        std::string Since(uint64_t since, size_t limit) const;

        uint64_t FirstSeq() const;
        uint64_t LastSeq() const;
        size_t Size() const;

    private:
        struct Entry
        {
            uint64_t seq;
            std::shared_ptr<std::string const> json;
        };

        mutable std::mutex _lock;
        std::deque<Entry> _events;
        size_t _capacity = 10000;
        uint64_t _lastSeq = 0;
    };
}

#endif
