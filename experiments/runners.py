"""Integer crossing times, camera frames and triple meetings."""
from itertools import combinations, accumulate
from collections import Counter
import sys


def observations(g):
    offsets = [0]
    for d in g:
        offsets.append(offsets[-1] + d)
    n = len(offsets)
    for t in range(max(g) + 1):
        yield Counter(i * t - x for i, x in enumerate(offsets))


def allpairs(g):
    if not g:
        return True
    recent = set()
    s = 0
    for j, d in enumerate(reversed(g), 1):
        s += d
        if s % j or s // j in recent:
            return False
        recent.add(s // j)
    return True


def build(g, maxgap, n):
    if len(g) == n - 1:
        yield g
        return
    for x in range(maxgap + 1):
        h = g + (x,)
        if allpairs(h):
            yield from build(h, maxgap, n)


def small(n, lo, hi):
    record = -1
    best = ()

    def rec(g, levels, y, score):
        nonlocal record, best
        k = len(g) + 1
        if score + sum(min(n, j) for j in range(k, n)) <= record:
            return
        if k == n:
            record, best = score, g
            return
        for d in range(lo, hi + 1):
            w = y - d
            new = tuple(w + k * t for t in range(n))
            v = sum(x in row for x, row in zip(new, levels))
            rec(g + (d,), [r | {x} for x, r in zip(new, levels)], w, score + v)

    rec((), [{0} for _ in range(n)], 0, 0)
    return record, best


def series(g, ticks):
    return [[i * t - x for t in range(ticks)] for i, x in enumerate(accumulate((0,) + g))]


def saves(g, ticks):
    return [len(g) + 1 - len(set(row)) for row in zip(*series(g, ticks))]


def central(n):
    return tuple(2 * i - (n - 3) // 2 for i in range(n - 1))


def blocks(d):
    m = 2**d
    k = 1
    assert m >= 16 * (d + 1)
    while 2 * k <= m // (16 * (d + 1)):
        k *= 2
    g = list(range(0, 2 * m + 1, 2))
    s = 1
    while s <= k:
        b = list(range(0, 4 * s + 1, 2))
        for _ in range(k // s):
            g.extend([0] + b + [0] + [2 * m - x for x in b])
        s *= 2
    assert len(g) <= 2 * m
    return k, tuple(g + [0] * (2 * m - len(g)))


def meetings(b):
    # All triples are detected by integer cross products. A repeated pair
    # in two triples certifies a line through at least four points.
    pairs = set()
    hits = []
    for x, y, z in combinations(sorted(b), 3):
        if (b[x] - b[y]) * (y - z) != (b[y] - b[z]) * (x - y):
            continue
        for ij in ((x, y), (x, z), (y, z)):
            if ij in pairs:
                return None
            pairs.add(ij)
        hits.append((x, y, z))
    return hits


def examples():
    g = (0, 2, 4, 6)
    w = (0, 2, 0, 6, 4, 6)
    cube = [[x * 6, -(x**3) / 5] for x in range(-4, 5)]
    return {
        165: [
            (
                "Five runners",
                ["plot", series(g, 7)],
                "Each trace gives a runner's position. The ten pairs cross at integer times from 0 to 6, sometimes at different places in the same frame.",
            ),
            (
                "Meetings",
                ["bars", saves(g, 7), list(range(7))],
                "The frame counts add to ten. The middle frame catches speeds 0 and 4 together and speeds 1 and 3 together.",
            ),
        ],
        166: [
            (
                "Shifted starts",
                ["plot", series(central(8), 8)],
                "Eight runners pass through eight frames. Starting the camera later cuts off the quiet parts at each end.",
            ),
            (
                "Dots saved",
                ["bars", saves(central(8), 8), list(range(8))],
                "Of 64 possible dots the camera saves 22 and shows 42. Four pairs meet at time 4.",
            ),
        ],
        167: [
            (
                "Seven runners",
                ["plot", series(w, 7)],
                "The starting gaps are 0, 2, 0, 6, 4, 6. No crossing can fall outside these seven frames.",
            ),
            (
                "Quietest frame",
                ["bars", saves(w, 7), list(range(7))],
                "Six frames save two dots apiece. The middle frame saves three.",
            ),
        ],
        168: [
            (
                "Nine velocities",
                [
                    "graph",
                    cube,
                    [[1, 6, 1]],
                    list(range(-4, 5)),
                    [1 if x in (-3, 1, 2) else 0 for x in range(-4, 5)],
                ],
                "Horizontal position represents velocity, vertical position the starting point. The highlighted velocities −3, 1 and 2 sum to zero and meet at time 7.",
            ),
            (
                "Triple count",
                [
                    "bars",
                    [(m * m + 1) // 2 for m in range(1, 9)],
                    [str(2 * m + 1) for m in range(1, 9)],
                ],
                "Bars count triple meetings as the number of runners goes from 3 to 17. No pair can take part in two triples.",
            ),
        ],
    }


if __name__ == "__main__":
    for n in range(3, 13):
        g = tuple(range(0, 2 * n - 3, 2))
        assert list(build((), 2 * n - 4, n)) == [g, g[::-1]]
    print("EE-165 only the two progressions through n = 12")
    for n in range(3, 8 if "--large" in sys.argv else 7):
        v, w = small(n, -2, n + 1)
        assert v == sum(saves(central(n), n))
        print("EE-166 bounded differences", n, v, w)
    assert saves(central(8), 8) == [2, 2, 3, 3, 4, 3, 3, 2]
    assert saves((0, 2, 0, 6, 4, 6), 7) == [2, 2, 2, 3, 2, 2, 2]
    k, g = blocks(10)
    # Process one frame at a time.
    low = min(len(g) + 1 - len(row) for row in observations(g))
    assert low * 2 >= k
    print("EE-167", len(g) + 1, "runners, K =", k, "minimum saving", low)
    for m in range(1, 17):
        b = {x: -(x**3) for x in range(-m, m + 1)}
        h = meetings(b)
        assert len(h) == (m * m + 1) // 2 and all(sum(t) == 0 for t in h)
        if m == 4:
            tests = [
                meetings({**b, x: b[x] + change}) for x in b for change in range(-12, 13) if change
            ]
            print(
                "EE-168 best one-point perturbation, 9 runners",
                max(len(t) for t in tests if t is not None),
            )
    print("EE-168 cube checked to 33 runners")
