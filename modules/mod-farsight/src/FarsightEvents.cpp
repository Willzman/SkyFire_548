/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "FarsightEvents.h"
#include "FarsightJson.h"

namespace Farsight
{
    void EventBuffer::SetCapacity(size_t capacity)
    {
        std::lock_guard<std::mutex> guard(_lock);
        _capacity = capacity ? capacity : 1;
        while (_events.size() > _capacity)
            _events.pop_front();
    }

    std::string EventBuffer::Since(uint64_t since, size_t limit) const
    {
        std::lock_guard<std::mutex> guard(_lock);

        std::string out;
        JsonWriter w(out);
        w.BeginObject();
        w.Key("v").Value(1);
        w.Key("first_seq").Value(_events.empty() ? uint64_t(0) : _events.front().seq);
        w.Key("last_seq").Value(_lastSeq);
        // Events after "since" were dropped from the buffer before the reader caught up.
        w.Key("gap").Value(!_events.empty() && since + 1 < _events.front().seq);

        // Events are in sequence order: find the first one after "since".
        auto it = _events.begin();
        if (!_events.empty() && since >= _events.front().seq)
        {
            uint64_t const offset = since - _events.front().seq + 1;
            it = offset >= _events.size() ? _events.end() : _events.begin() + std::ptrdiff_t(offset);
        }

        size_t count = 0;
        w.Key("events").BeginArray();
        for (; it != _events.end() && count < limit; ++it, ++count)
            w.Raw(*it->json);
        w.EndArray();
        w.Key("more").Value(it != _events.end());
        w.EndObject();
        return out;
    }

    uint64_t EventBuffer::FirstSeq() const
    {
        std::lock_guard<std::mutex> guard(_lock);
        return _events.empty() ? 0 : _events.front().seq;
    }

    uint64_t EventBuffer::LastSeq() const
    {
        std::lock_guard<std::mutex> guard(_lock);
        return _lastSeq;
    }

    size_t EventBuffer::Size() const
    {
        std::lock_guard<std::mutex> guard(_lock);
        return _events.size();
    }
}
