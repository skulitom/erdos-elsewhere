"""Exact finite board searches for Glow. Add --large for the last sizes."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, permutations
import sys


def board(n):
    full = (1 << (n*n))-1
    left = full//((1 << n)-1)
    right = left << (n-1)

    def tick(m):
        a, b = m >> n, m << n
        c, d = (m & ~right) << 1, (m & ~left) >> 1
        return m | ((a & b | c & d | (a | b) & (c | d)) & full)

    def duration(m):
        t = 0
        while m != full:
            z = tick(m)
            if m == z:
                return None
            t += 1
            m = z
        return t
    return tick, duration


def band(n):
    return {(0, 0), (n-1, n-1)} | {(i, i+2) for i in range(0, n-1, 2)} | {
        (i+2, i) for i in range(0, n-1, 2)}


def mask(n, points):
    return sum(1 << (n*i+j) for i, j in points)


def two_per_line(h):
    left = [2]*h

    def visit(i, rows):
        if i == h:
            yield rows
            return
        forced = [j for j, r in enumerate(left) if r == h-i]
        allowed = [j for j, r in enumerate(left) if 0 < r < h-i]
        if len(forced) > 2:
            return
        for more in combinations(allowed, 2-len(forced)):
            row = list(more)+forced
            for j in row:
                left[j] -= 1
            yield from visit(i+1, rows+[(2*i, 2*j) for j in row])
            for j in row:
                left[j] += 1

    yield from visit(0, [])


def survives(n, points):
    _, duration = board(n)
    s = mask(n, points)
    return all(duration(s ^ (1 << (i*n+j))) is not None for i, j in points)


def check_spare(n):
    ok, total = set(), 0
    for s in two_per_line((n+1)//2):
        total += 1
        if survives(n, s):
            ok.add(mask(n, s))
    assert ok == {mask(n, band(n)), mask(n, {(i, n-1-j) for i, j in band(n)})}
    print("EE-052", n, len(ok), "out of", total)


def rooks(p):
    return mask(len(p), enumerate(p))


@lru_cache(None)
def separable(n):
    if n == 1:
        return {(0,)}
    out = set()
    for k in range(1, n):
        for a in separable(k):
            for b in separable(n-k):
                out.add(a+tuple(k+x for x in b))
                out.add(tuple(n-k+x for x in a)+b)
    return out


def check_rooks(n):
    tick, duration = board(n)
    perms = separable(n)
    if n <= 7:
        assert perms == {p for p in permutations(range(n)) if duration(rooks(p)) is not None}
    pictures, times = Counter(), Counter()
    for p in perms:
        m = rooks(p)
        t = duration(m)
        assert t is not None
        times[t] += 1
        pictures[tick(m)] += 1
    if n % 2 == 0 and n >= 4:
        assert max(pictures.values()) == 3*2**(n//2-2)
    mean = sum(t*c for t, c in times.items())/len(perms)
    print("EE-053 and EE-055", n, len(perms), round(mean, 6), max(times), max(pictures.values()))


def check_profile(n):
    tick, duration = board(n)
    best = [0]*n
    for s in combinations(range(n*n), n):
        m = sum(1 << i for i in s)
        if duration(m) is None:
            continue
        for t in range(n):
            best[t] = max(best[t], m.bit_count())
            m = tick(m)
    assert best == [n*n-(n-t)*(n-t-1) for t in range(n)]
    print("EE-054", n, best)


def view(n, state, marked=0):
    return ["".join("-" if (marked >> j) & 1 else "*" if (state >> j) & 1 else "."
                    for j in range(i*n, (i+1)*n)) for i in range(n)]


def frames(n, s, times, hole=0):
    tick, _ = board(n)
    images = []
    for t in range(max(times)+1):
        if t in times:
            lit = s.bit_count()
            caption = f"{lit} lit and {n*n-lit} dark."
            if hole:
                caption += " The failed light starts in coral and can light up later."
            images.append((f"Tick {t}", ["grid", view(n, s, hole if not t else 0)], caption))
        s = tick(s)
    return images


def examples():
    tick, _ = board(4)
    s = mask(7, band(7))
    starts = [(0, 1, 3, 2), (1, 0, 2, 3), (1, 0, 3, 2), (0, 1, 2, 3)]
    fast = rooks(tuple(range(5)))
    slow = rooks((0, 2, 4, 3, 1))
    return {
        52: frames(7, s ^ 1, [0, 1, 3, 6, 10, 16], 1),
        53: [(name, ["grid", view(5, state)],
              f"This permutation of lights fills the board in {board(5)[1](state)} ticks.")
             for name, state in [("Diagonal", fast), ("Zigzag", slow)]],
        54: frames(6, rooks(tuple(range(6))), range(6)),
        55: [(f"Start {j+1}", ["pair", view(4, rooks(p)), view(4, tick(rooks(p)))],
              "Before and after the first tick. "+("The two extra center cells reveal this choice."
                if j == 3 else "The photograph is identical for the first three starts."))
             for j, p in enumerate(starts)]
    }


if __name__ == "__main__":
    large = "--large" in sys.argv
    for size in range(3, 38, 2):
        assert survives(size, band(size))
    for size in range(3, 12 if large else 10, 2):
        check_spare(size)
    for size in range(2, 11 if large else 9):
        check_rooks(size)
    for size in range(2, 7 if large else 6):
        check_profile(size)
