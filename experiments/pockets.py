"""First Fit with integer loads and exact random-order expectations."""
import sys
from collections import Counter
from itertools import combinations_with_replacement, permutations
from functools import lru_cache
from fractions import Fraction as F


def place(c, b, x):
    for i, a in enumerate(b):
        if a + x <= c:
            return b[:i] + (a + x,) + b[i + 1 :]
    return b + (x,)


def ff(c, w):
    b = ()
    for x in w:
        b = place(c, b, x)
    return b


def mean(c, w):
    @lru_cache(80000)
    def visit(b, left):
        if not left:
            return 1, len(b)
        num = 0
        tot = 0
        for i, x in enumerate(left):
            if i and x == left[i - 1]:
                continue
            cnt, cost = visit(place(c, b, x), left[:i] + left[i + 1 :])
            num += cnt
            tot += cost
        return num, tot

    a, b = visit((), tuple(sorted(w)))
    visit.cache_clear()
    return F(b, a)


curve = [5, 5, 21, 5, 19, 12, 19, 11, 16, 14, 11, 25, 27, 10, 28, 9, 16, 18, 21]
shuffle = (13, 15, 3, 18, 11, 9, 9)
ring = (2, 8, 5, 6, 4, 5)


def rotations(w):
    return [w[i:] + w[:i] for i in range(len(w))]


def exchange(c, n):
    # If the first pair fits, both runs have exactly the same single bin.
    states = {((x, y), (y, x)) for x in range(1, c + 1) for y in range(x + 1, c + 1) if x + y > c}
    for k in range(2, n + 1):
        assert all(abs(len(a) - len(b)) <= 1 for a, b in states)
        if k < n:
            states = {(place(c, a, x), place(c, b, x)) for a, b in states for x in range(1, c + 1)}
    return len(states)


def bins(c, w):
    boxes = []
    used = []
    for i, x in enumerate(w):
        j = next((j for j, a in enumerate(used) if a + x <= c), len(boxes))
        if j == len(boxes):
            boxes.append([])
            used.append(0)
        boxes[j].append([used[j], used[j] + x, i % 5, str(x)])
        used[j] += x
    return ["segments", boxes, [str(i + 1) for i in range(len(boxes))]]


def examples():
    return {
        189: [
            (
                "Capacity sweep",
                ["plot", [[len(ff(b, curve)) for b in range(28, 57)]], ["Bins used"]],
                "Capacity runs from 28 to 56. Look for the three upward steps as bins get larger.",
            ),
            (
                "Three increases",
                ["bars", [11, 12, 8, 9, 6, 7], ["30", "31", "41", "42", "51", "52"], [1, 3, 5]],
                "The same list needs an extra bin at capacities 31, 42 and 52 compared with the preceding capacity.",
            ),
        ],
        190: [
            (
                "Capacity 27",
                bins(27, shuffle),
                "Three bins suffice for this order. Read each row as a bin, with parcels appended from left to right.",
            ),
            (
                "Capacity 28",
                bins(28, shuffle),
                "The first two parcels now fit together. That success leaves the last 9 without a place.",
            ),
            (
                "All shuffles",
                ["bars", [34, 658, 4348], ["More", "Less", "Same"], [0]],
                "Among all labeled orders only 34 get worse, 658 improve and 4348 stay level.",
            ),
        ],
        191: [
            (
                "2 then 3",
                bins(4, (2, 3, 1, 2)),
                "The 1 goes with the 2. That leaves no room in either bin for the other 2.",
            ),
            (
                "3 then 2",
                bins(4, (3, 2, 1, 2)),
                "Swapping only the first pair lets the 1 complete the first bin and the last 2 complete the second.",
            ),
        ],
        192: [
            (
                "A ring",
                ["circle", list(ring), [[0, 1, 0], [2, 5, 1], [3, 4, 2]]],
                "The pairs each sum to ten. Their three bins achieve the lower bound from the total weight.",
            ),
            (
                "A linear scan",
                bins(10, ring),
                "Starting with 2 and reading clockwise uses four bins. Every other starting point also costs four.",
            ),
        ],
    }


if __name__ == "__main__":
    large = "--large" in sys.argv
    m = max(curve)
    assert m <= 6 * min(curve)
    bumps = [c for c in range(m, 2 * m) if len(ff(c, curve)) < len(ff(c + 1, curve))]
    assert bumps == [30, 41, 51]
    print("EE-189 rises", [(c, ff(c, curve), ff(c + 1, curve)) for c in bumps])
    stats = Counter((len(ff(27, w)), len(ff(28, w))) for w in permutations(shuffle))
    assert stats == {(3, 3): 2518, (4, 4): 1830, (3, 4): 34, (4, 3): 658}
    assert mean(27, shuffle) == F(17608, 5040) and mean(28, shuffle) == F(16984, 5040)
    print("EE-190 labeled counts", stats)
    for c in range(3, 10 if large else 7):
        total = 0
        for n in range(1, 9 if large else 7):
            for w in combinations_with_replacement(range(1, c + 1), n):
                assert mean(c + 1, w) <= mean(c, w), (c, w)
                total += 1
        print("EE-190 capacity", c, "multisets", total)
    for c in range(1, 7):
        print("EE-191 capacity", c, "final paired states", exchange(c, 8))
    assert [len(ff(10, w)) for w in rotations(ring)] == [4] * 6
    for c in range(2, 11):
        for m in range(1, 4):
            for small in combinations_with_replacement(range(1, c // 2 + 1), m):
                items = small + tuple(c - x for x in small)
                # Fix one minimum at the start to remove rotations.
                for tail in set(permutations(items[1:])):
                    w = items[:1] + tail
                    assert 3 * min(len(ff(c, a)) for a in rotations(w)) <= 4 * m
    print("EE-192 all complementary rings up to three pairs, capacity at most ten")
