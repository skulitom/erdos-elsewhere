"""Disks on a common supporting line. Comparisons use integers and fractions."""
from itertools import combinations, permutations
from collections import Counter
from functools import lru_cache
from fractions import Fraction as F
from math import gcd


def pack(w):
    x = []
    for i, s in enumerate(w):
        x.append(max([s * s] + [x[j] + 2 * t * s for j, t in enumerate(w[:i])]))
    return max((t * t + u for t, u in zip(w, x)), default=0), x


def repeat_cost(w, k):
    sizes = sorted(set(w))
    counts = Counter(w)

    @lru_cache(None)
    def search(rem, offset):
        if not any(rem):
            return 0
        best = None
        for i, y in enumerate(sizes):
            if rem[i] == 0:
                continue
            x = offset[i]
            added = max(0, x + y * y)
            new = tuple(max(o, x + 2 * s * y) - added for o, s in zip(offset, sizes))
            left = rem[:i] + (rem[i] - 1,) + rem[i + 1 :]
            score = added + search(left, new)
            if best is None or score < best:
                best = score
        return best

    v = search(tuple(counts[s] * k for s in sizes), tuple(s * s for s in sizes))
    search.cache_clear()
    return v


def reverse(w, i, k):
    return w[:i] + w[i : i + k][::-1] + w[i + k :]


def pattern(r):
    fr = sorted({F(i, j) for j in range(1, r + 1) for i in range(j + 1) if gcd(i, j) == 1})
    return [(F(r, z.denominator), r * r * (1 + 2 * z)) for z in fr]


def verify(coins, width):
    assert all(s > 0 and s * s <= x <= width - s * s for s, x in coins)
    gaps = [y - x - 2 * s * t for (s, x), (t, y) in combinations(coins, 2)]
    assert min(gaps, default=0) >= 0
    return gaps.count(0)


def draw(coins, W):
    colors = sorted(set(s for s, x in coins), reverse=True)
    return ["coins", [[float(s * s), float(x), colors.index(s)] for s, x in coins], float(W)]


def scene(w):
    d, x = pack(w)
    return draw(list(zip(w, x)), d)


def examples():
    return {
        193: [
            (
                "One gap",
                draw(pattern(3), 36),
                "The large disks touch. Three smaller ones fit between their floor contacts. From left to right the square roots of the radii are 3, 1, 1.5, 1 and 3.",
            ),
            (
                "Three gaps",
                draw(
                    [(s, x + 18 * j) for j in range(3) for s, x in pattern(3)[:-1]] + [(3, 63)], 72
                ),
                "Consecutive gaps share a large disk. Each additional 18 units of shelf supports 26.5 more units of diameter.",
            ),
        ],
        194: [
            (
                "No improving flip",
                scene((2, 3, 2, 6, 3)),
                "Every reversal of a consecutive block costs at least 97. An improvement has to look farther than a single flip.",
            ),
            (
                "Shorter order",
                scene((3, 2, 6, 2, 3)),
                "The same five disks in a different order fit in width 90. The center of the largest disk is at 45.",
            ),
        ],
        195: [
            (
                "Denominators to 2",
                draw(pattern(2), 16),
                "Fractions 0, one half and 1 give three mutually tangent disks.",
            ),
            (
                "Denominators to 3",
                draw(pattern(3), 36),
                "Two extra fractions give two more disks. The graph now has seven contacts.",
            ),
            (
                "Denominators to 5",
                draw(pattern(5), 100),
                "Eleven disks make nineteen contacts. A touching pair need not be consecutive along the floor.",
            ),
        ],
        196: [
            ("One copy", scene((2, 5, 7, 6)), "One copy of sizes 2, 5, 6, 7 needs width 215."),
            (
                "Two copies",
                scene((2, 6, 5, 7, 2, 5, 7, 6)),
                "Two copies cooperate to save four units of width.",
            ),
            (
                "Increments",
                ["bars", [211, 212, 212, 212, 212, 212, 212], list(range(2, 9)), [0]],
                "Width added by each new copy. The second costs 211. The next six cost 212 each.",
            ),
        ],
    }


if __name__ == "__main__":
    for k in range(1, 10):
        w = (3, 1, F(3, 2), 1) * k + (3,)
        d, x = pack(w)
        assert d == 18 * (k + 1) and 53 * d - 36 * (2 * sum(a * a for a in w)) == 306
        assert verify(list(zip(w, x)), d) == 7 * k
    print("EE-193 repeated gaps through nine copies")
    a = (2, 3, 2, 6, 3)
    assert min(pack(reverse(a, i, k))[0] for i in range(5) for k in range(6 - i)) == 97
    best = min(pack(w)[0] for w in set(permutations(a)))
    print("EE-194 best of all orders", best)
    assert pack(a)[0] == 97 and pack((3, 2, 6, 2, 3))[0] == 90
    for r in range(2, 17):
        pieces = pattern(r)
        total = verify(pieces, 4 * r * r)
        assert total == 2 * len(pieces) - 3
    print("EE-195 checked to denominator", r)
    costs = [repeat_cost((2, 5, 6, 7), k) for k in range(1, 9)]
    assert costs == [215, 426, 638, 850, 1062, 1274, 1486, 1698]
    assert pack((2, 5, 7, 6))[0] == 215 and pack((2, 6, 5, 7, 2, 5, 7, 6))[0] == 426
    print("EE-196", costs)
