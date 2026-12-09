// navcheck: batch navmesh checks for waypoint audit (SkyFire mmaps, Detour from dep/recastnavigation)
// input (stdin, TSV, sorted by map):
//   P key map x y z                 -> P key found dxy dz area
//   S key map x1 y1 z1 x2 y2 z2     -> S key ok pathlen straight partial
#include "DetourNavMesh.h"
#include "DetourNavMeshQuery.h"
#include "DetourCommon.h"
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <cmath>
#include <dirent.h>
#include <string>
#include <iostream>
#include <sstream>
struct Hdr { unsigned mmapMagic, dtVersion; float mmapVersion; unsigned size; bool usesLiquids : 1; };
static std::string dir; static int curMap = -1; static dtNavMesh* nm = nullptr; static dtNavMeshQuery* q = nullptr;
static bool load(int map) {
  if (map == curMap) return nm != nullptr;
  if (q) { dtFreeNavMeshQuery(q); q = nullptr; } if (nm) { dtFreeNavMesh(nm); nm = nullptr; }
  curMap = map;
  char fn[512]; snprintf(fn, sizeof fn, "%s/%04i.mmap", dir.c_str(), map);
  FILE* f = fopen(fn, "rb"); if (!f) return false;
  dtNavMeshParams p; if (fread(&p, sizeof p, 1, f) != 1) { fclose(f); return false; } fclose(f);
  nm = dtAllocNavMesh(); if (dtStatusFailed(nm->init(&p))) { dtFreeNavMesh(nm); nm = nullptr; return false; }
  char pre[16]; snprintf(pre, sizeof pre, "%04i_", map); int n = 0;
  DIR* d = opendir(dir.c_str()); dirent* e;
  while ((e = readdir(d))) { if (strncmp(e->d_name, pre, 5) || !strstr(e->d_name, ".mmtile")) continue;
    FILE* t = fopen((dir + "/" + e->d_name).c_str(), "rb"); Hdr h; if (fread(&h, sizeof h, 1, t) != 1) { fclose(t); continue; }
    unsigned char* data = (unsigned char*)dtAlloc(h.size, DT_ALLOC_PERM);
    if (fread(data, h.size, 1, t) != 1) { dtFree(data); fclose(t); continue; } fclose(t);
    if (dtStatusSucceed(nm->addTile(data, h.size, DT_TILE_FREE_DATA, 0, nullptr))) n++; else dtFree(data); }
  closedir(d); fprintf(stderr, "map %d tiles %d\n", map, n);
  q = dtAllocNavMeshQuery(); q->init(nm, 65535); return true;
}
int main(int argc, char** argv) {
  dir = argv[1];
  dtQueryFilter flt; flt.setIncludeFlags(0xFFFF); flt.setExcludeFlags(0);
  std::string line; char k; std::string key; int map;
  while (std::getline(std::cin, line)) {
    std::istringstream is(line); is >> k >> key >> map;
    if (k == 'P') {
      float x, y, z; is >> x >> y >> z; float a[3] = { y, z, x };
      if (!load(map)) { printf("P\t%s\t-1\t0\t0\t0\n", key.c_str()); continue; }
      // vertical search: tall extent so we see the surface under/over the point
      float ext[3] = { 3, 30, 3 }; dtPolyRef r = 0; float np[3];
      q->findNearestPoly(a, ext, &flt, &r, np);
      if (!r) { float ext2[3] = { 15, 30, 15 }; q->findNearestPoly(a, ext2, &flt, &r, np);
        if (!r) { printf("P\t%s\t0\t99\t99\t0\n", key.c_str()); continue; } }
      unsigned char area = 0; nm->getPolyArea(r, &area);
      float dxy = sqrtf((np[0]-a[0])*(np[0]-a[0]) + (np[2]-a[2])*(np[2]-a[2]));
      printf("P\t%s\t1\t%.1f\t%.1f\t%u\n", key.c_str(), dxy, z - np[1], area);
    } else if (k == 'S') {
      float x1,y1,z1,x2,y2,z2; is >> x1 >> y1 >> z1 >> x2 >> y2 >> z2;
      float a[3] = { y1, z1, x1 }, b[3] = { y2, z2, x2 };
      float st = sqrtf((x2-x1)*(x2-x1)+(y2-y1)*(y2-y1)+(z2-z1)*(z2-z1));
      if (!load(map)) { printf("S\t%s\t-1\t0\t%.1f\t0\n", key.c_str(), st); continue; }
      float ext[3] = { 3, 8, 3 }; dtPolyRef ra = 0, rb = 0; float na[3], nb[3];
      q->findNearestPoly(a, ext, &flt, &ra, na); q->findNearestPoly(b, ext, &flt, &rb, nb);
      if (!ra || !rb) { printf("S\t%s\t0\t0\t%.1f\t0\n", key.c_str(), st); continue; }
      static dtPolyRef path[1024]; int pc = 0; q->findPath(ra, rb, na, nb, &flt, path, &pc, 1024);
      if (!pc) { printf("S\t%s\t0\t0\t%.1f\t1\n", key.c_str(), st); continue; }
      bool partial = path[pc-1] != rb;
      static float sp[3*512]; int spc = 0; q->findStraightPath(na, nb, path, pc, sp, nullptr, nullptr, &spc, 512);
      float len = 0; for (int i = 1; i < spc; i++) len += dtVdist(&sp[3*(i-1)], &sp[3*i]);
      printf("S\t%s\t1\t%.1f\t%.1f\t%d\n", key.c_str(), len, st, partial ? 1 : 0);
    }
  }
}
