import csv, collections, sys
def cnt(f):
    return collections.Counter((r["severity"], r["issue"]) for r in csv.DictReader(open(f)))
a, b = cnt(sys.argv[1]), cnt(sys.argv[2])
for k in sorted(set(a) | set(b), key=lambda k: ({"high":0,"medium":1,"low":2}[k[0]], -a[k])):
    print("%-6s %6d -> %6d  %s" % (k[0], a[k], b[k], k[1]))
print("total", sum(a.values()), "->", sum(b.values()))
