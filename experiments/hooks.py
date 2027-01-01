"""Exact tests on Young diagrams. Pass --large to follow the champions to 47."""
import sys
from itertools import combinations_with_replacement
import math
from collections import Counter


def partitions(n, cap=None):
    if n == 0:
        yield ()
        return
    for a in range(min(cap or n, n), 0, -1):
        for t in partitions(n - a, a):
            yield (a,) + t


def conj(t):
    return tuple(sum(x > j for x in t) for j in range(t[0])) if t else ()


def hooks(t):
    q = conj(t)
    return tuple(x + q[j] - i - j - 1 for i, x in enumerate(t) for j in range(x))


def dist(t, u):
    return sum(max(0, x - y) for x, y in zip(t, u + (0,) * len(t)))


def diagonals(t):
    return Counter(i + j for i, x in enumerate(t) for j in range(x))


def capped(t):
    return max(Counter(t).values()) <= 2 and max(Counter(conj(t)).values()) <= 2


TWINS = (
    ((9, 7, 6, 3, 3, 3, 3, 3), (9, 9, 4, 4, 4, 4, 2, 1)),
    ((11, 9, 9, 8, 8, 6, 4, 3, 3, 2), (11, 9, 8, 8, 7, 5, 5, 4, 4, 2)),
)


def comb(m, r):
    return conj(tuple(max(r, m - (r - 1) * j) for j in range(m)))


def minimum(m):
    best = (m,) * m
    for a in combinations_with_replacement(range(1, m + 1), m - 1):
        t = (m,) + a[::-1]
        if sum(t) < sum(best) and len(set(hooks(t))) == 2 * m - 1:
            best = t
    return best


def ledge(n):
    m = math.isqrt(n)
    w = m + int(n >= m * (m + 1))
    r = n - m * w
    return (w,) * m + ((r,) if r else ())


def moment(h, p):
    return sum(x**p for x in h)


def champions(n):
    best = None
    winners = []
    for t in partitions(n):
        cost = math.prod(hooks(t))
        if best is None or cost < best:
            best = cost
            winners = []
        if cost == best:
            winners.append(t)
    return winners


def picture(t, other=(), mask=()):
    return [
        "".join(
            "."
            if j >= a
            else "+"
            if (i, j) in mask
            else "-"
            if other and (i >= len(other) or j >= other[i])
            else "#"
            for j in range(t[0])
        )
        for i, a in enumerate(t)
    ]


def marked(t, values):
    return {
        (i, j)
        for (i, j), v in zip(((i, j) for i, row in enumerate(t) for j in range(row)), hooks(t))
        if v in values
    }


def examples():
    s = (7, 7, 3, 3, 3, 2, 1)
    a, b = (6, 4, 2, 1, 1), (5, 4, 3, 2, 1)
    u, v = (11, 9, 7, 5, 4, 3, 2, 2, 1, 1, 1), (10, 8, 7, 6, 5, 4, 3, 2, 1, 1)
    return {
        157: [
            (
                str(sum(x)) + " squares",
                ["pair", picture(x, mask=marked(x, [3])), picture(y, mask=marked(y, [3]))],
                "Gold marks the hooks of length three at their starting squares. Both complete readings agree. "
                + (
                    "Each row length and column height occurs at most twice."
                    if capped(x)
                    else "Here some rows repeat five times."
                ),
            )
            for x, y in TWINS
        ],
        158: [
            (
                "Stepped",
                ["grid", picture(comb(7, 3), mask={(i, j) for i in range(3) for j in range(7)})],
                "In the 27-square construction the three gold rows alone give every hook length from 1 to 13.",
            ),
            (
                "One saved",
                ["grid", picture(s, mask=marked(s, [6, 7]))],
                "This diagram uses 26 squares. Only the lower rows supply lengths 6 and 7, marked in gold.",
            ),
        ],
        159: [
            (
                "Six squares",
                ["pair", picture((3, 2, 1)), picture((3, 3))],
                "The staircase wins on the sum, 14 to 15. The rectangle wins on the sum of squares, 43 to 46.",
            ),
            (
                "Ten squares",
                ["pair", picture(ledge(10), mask={(3, 0)}), picture((4, 4, 2))],
                "A ledge of one square gives a cubic cost of 541 on the left. The right diagram costs 583.",
            ),
        ],
        160: [
            (
                "14 to 15",
                ["pair", picture(a, b), picture(b, a)],
                "The red square on the left vanishes. The red pair on the right appears. Neither orientation of the old champion fits inside the new one.",
            ),
            (
                "46 to 47",
                ["pair", picture(u, v), picture(v, u)],
                "The left champion loses three squares, even with the best choice of orientations. Four fresh squares complete the new champion.",
            ),
        ],
    }


if __name__ == "__main__":
    for i, (x, y) in enumerate(TWINS):
        assert x != y and x != conj(y) and sum(x) == sum(y)
        assert tuple(sorted(x, reverse=True)) == x and tuple(sorted(y, reverse=True)) == y
        assert Counter(hooks(x)) == Counter(hooks(y)) and diagonals(x) == diagonals(y)
        assert not i or (capped(x) and capped(y))
        print("EE-157", sum(x), sorted(diagonals(x).items()))
    for m, total in enumerate((4, 7, 11, 16, 21, 26, 33, 39), 2):
        w = minimum(m)
        assert sum(w) == total
        for r in range(2, m + 1):
            assert set(hooks(comb(m, r))) == set(range(1, 2 * m))
        print("EE-158", m, total, w)
    for n in range(1, 31):
        h = hooks(ledge(n))
        scores = {p: moment(h, p) for p in (2, 3, 4, 6, 10)}
        for t in partitions(n):
            g = hooks(t)
            assert all(moment(g, p) >= v for p, v in scores.items())
    print("EE-159 checked through 30 at powers", list(scores))
    prev = []
    record = 0
    first = []
    for n in range(1, 48 if "--large" in sys.argv else 23):
        wins = champions(n)
        if prev:
            d = min(dist(t, u) for t in prev for u in wins)
            if d > record:
                record = d
                first.append((d, n))
                print("EE-160 new record", d, "at", n, prev, wins)
        prev = wins
    assert first == ([(1, 15), (2, 38), (3, 47)] if "--large" in sys.argv else [(1, 15)])
