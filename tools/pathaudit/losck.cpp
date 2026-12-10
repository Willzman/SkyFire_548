// losck: line-of-sight and height queries against the vmaps (buildings, WMOs, big M2s), batch on stdin.
//   L key map x1 y1 z1 x2 y2 z2  -> L key 1|0     (1 = clear line)
//   H key map x y z              -> H key height  (vmap surface under z within 200 yd, or -200000)
// Build on the server (needs a built core for libcollision.a / libg3dlib.a), S = source, B = S/build:
//   g++ -O2 -std=c++20 -o losck losck.cpp -I$B -I$S/dep/g3dlite/include -I$S/src/server/shared //     -I$S/src/server/shared/Debugging -I$S/src/server/shared/Dynamic -I$S/src/server/collision //     -I$S/src/server/collision/Management -I$S/src/server/collision/Maps -I$S/src/server/collision/Models //     -I$S/src/server/game/Conditions $B/src/server/collision/libcollision.a $B/dep/g3dlite/libg3dlib.a -lz -lpthread
#include "VMapManager2.h"
#include "DisableMgr.h"
#include <cstdlib>
#include <cstdio>
#include <iostream>
#include <sstream>
#include <set>
#include <tuple>
#include <string>
// what the collision library needs from the rest of the core
uint32 GetLiquidFlags(uint32) { return 0; }
namespace DisableMgr { bool IsDisabledFor(DisableType, uint32, Unit const*, uint8) { return false; } }
namespace Skyfire { void Assert(char const* f, int l, char const* fn, char const* m) { fprintf(stderr, "assert %s:%d %s %s\n", f, l, fn, m); abort(); } }
static std::set<std::tuple<int,int,int>> loaded;
static VMAP::VMapManager2 vm;
static std::string base;
static void need(int m, float x, float y)
{
    int gx = int(32 - x / 533.33333f), gy = int(32 - y / 533.33333f);
    for (int dx = -1; dx <= 1; ++dx) for (int dy = -1; dy <= 1; ++dy)
        if (loaded.insert({m, gx + dx, gy + dy}).second) vm.loadMap(base.c_str(), m, gx + dx, gy + dy);
}
int main(int argc, char** argv)
{
    if (argc < 2) { fprintf(stderr, "usage: losck <vmaps dir>\n"); return 1; }
    base = argv[1];
    std::string line, key; char k; int m;
    while (std::getline(std::cin, line))
    {
        std::istringstream is(line);
        if (!(is >> k >> key >> m)) continue;
        if (k == 0x4C) { float a, b, c, d, e, f; is >> a >> b >> c >> d >> e >> f; need(m, a, b); need(m, d, e);
            printf("L\t%s\t%d\n", key.c_str(), vm.isInLineOfSight(m, a, b, c, d, e, f) ? 1 : 0); }
        else { float a, b, c; is >> a >> b >> c; need(m, a, b);
            printf("H\t%s\t%.2f\n", key.c_str(), vm.getHeight(m, a, b, c, 200.0f)); }
    }
}
