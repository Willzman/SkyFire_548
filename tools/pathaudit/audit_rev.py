from common import dist

def reversing(pts):
    """turning index of an out-and-back path (A B C B), else None"""
    n = len(pts)
    if n < 3: return None
    best = 0
    for t in range(1, n - 1):
        pairs = min(t, n - 1 - t)
        if pairs < 1: continue
        ok = sum(1 for j in range(1, pairs + 1) if dist(pts[t - j], pts[t + j]) < 2.5)
        if ok == pairs and pairs * 2 + 2 >= n and pairs > best: best = pairs; turn = t
    return turn if best else None
