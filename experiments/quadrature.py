"""Exact moment conditions, support searches and permutation rules."""
import sys
from fractions import Fraction as F
from itertools import combinations, permutations


def avg(k):
    return F(0) if k % 2 else F(1, k + 1)


def weights(x, mu, nonnegative=True):
    # Lagrange cardinal polynomials
    result = []
    for j, s in enumerate(x):
        p = [1]
        den = 1
        for i, t in enumerate(x):
            if i == j:
                continue
            p = [a - t * b for a, b in zip([0] + p, p + [0])]
            den *= s - t
        v = sum(c * mu(i) for i, c in enumerate(p)) / den
        if nonnegative and v < 0:
            return None
        result.append(v)
    return result


def possible(X, d, mu=avg):
    for xs in combinations(X, min(d + 1, len(X))):
        w = weights(xs, mu)
        if w is not None and all(
            sum(b * x**j for x, b in zip(xs, w)) == mu(j) for j in range(len(xs), d + 1)
        ):
            return list(zip(xs, w))


def grid(n):
    return [F(2 * i - n, n) for i in range(n + 1)]


def ok(d, n):
    return possible(sorted({x * x for x in grid(n)}), d, lambda i: avg(2 * i))


def robust(n, d, t):
    for lost in combinations(range(n + 1), t):
        a = [x for j, x in enumerate(grid(n)) if j not in lost]
        if possible(a, d) is None:
            return lost


def powers(x, k):
    return sum(t**k for t in x) / len(x)


def count_permutations(n):
    a = tuple(2 * i - n + 1 for i in range(n))

    # Scale both axes by the same number to give variance 1/3.
    # These are all nontrivial mixed moments of degree at most three.
    def dot(i, j, p):
        return sum(x**i * y**j for x, y in zip(a, p))

    return sum(1 for p in permutations(a) if dot(1, 1, p) == dot(2, 1, p) == dot(1, 2, p) == 0)


def examples():
    samples = [1, 2, 4, 15, 37, 45, 62, 74]
    return {
        177: [
            (
                "Four points",
                ["bars", [15, 45], ["I", "II"]],
                "Each bar represents a pair of opposite points. Divide its height by 90 to get the squared coordinate. The two squares average to one third.",
            ),
            (
                "Sixteen points",
                ["bars", samples, [], [3, 5]],
                "The first two pairs remain in red. All eight squares still average to one third, and their second powers average to one fifth.",
            ),
        ],
        178: [
            (
                "Eight intervals",
                [
                    "bars",
                    [989, 5888, -928, 10496, -4540, 10496, -928, 5888, 989],
                    list(range(9)),
                    [4],
                ],
                "These unique degree-eight weights are scaled by 28350. The center and two other sites have negative weights.",
            ),
            (
                "Nine intervals",
                [
                    "bars",
                    [2857, 15741, 1080, 19344, 5778, 5778, 19344, 1080, 15741, 2857],
                    list(range(10)),
                ],
                "Here the weights scaled by 89600 are all positive. The rule reaches the same degree on a different grid.",
            ),
        ],
        179: [
            (
                "Quadratic",
                ["bars", [0, 0, 3, 0, 0, 0, 1], list(range(7))],
                "After losing sites 0 and 1 the rule on six intervals uses sites 2 and 6 with weights three quarters and one quarter.",
            ),
            (
                "Cubic",
                ["bars", [0, 11, 1, 1, 11, 0], list(range(6))],
                "On five intervals, omit both ends. Divide the four interior weights by 24 to integrate cubics.",
            ),
        ],
        180: [
            (
                "Four sites",
                [
                    "graph",
                    [[-3, -1], [-1, 3], [1, -3], [3, 1]],
                    [[0, 3, 3], [1, 2, 3]],
                    ["1", "2", "3", "4"],
                ],
                "Each coordinate is used once. Opposite points are joined. Divide coordinates by the square root of 15.",
            ),
            (
                "Permutations",
                ["bars", [0, 2, 2, 0, 0, 20, 24], list(range(3, 10))],
                "Counts for 3 to 9 evenly spaced centered levels, rescaled to the required variance. A zero does not rule out unevenly spaced levels.",
            ),
        ],
    }


if __name__ == "__main__":
    large = "--large" in sys.argv
    small = [F(x, 90) for x in [15, 45]]
    big = small + [F(x, 90) for x in [1, 2, 4, 37, 62, 74]]
    for j, xs in enumerate([small, big], 1):
        assert len(set(xs)) == len(xs) == 4**j // 2
        assert all(0 < x <= 1 for x in xs)
        assert all(powers(xs, k) == avg(2 * k) for k in range(2 ** (j - 1) + 1))
        print("EE-177", 2 * len(xs), "nodes", [powers(xs, k) for k in range(2 ** (j - 1) + 1)])
    assert weights(grid(8), avg, nonnegative=False)[4] == F(-4540, 28350)
    assert weights(grid(9), avg) == [
        F(x, 89600) for x in [2857, 15741, 1080, 19344, 5778, 5778, 19344, 1080, 15741, 2857]
    ]
    for d, first in enumerate([2, 4, 6, 9, 13, 17, 22], 1):
        if not large and d > 5:
            break
        last = 23 if large else 14
        success = [n for n in range(1, last + 1) if ok(d, n)]
        assert success == list(range(first, last + 1))
        print("EE-178 degree", 2 * d, "first", first, "through", last)
    for t, limits in [(1, [2, 3, 5, 7, 10]), (2, [4, 6, 10, 14])]:
        for d, n in enumerate(limits, 1):
            if not large and n > 8:
                continue
            assert all(possible(grid(m)[t:], d) is None for m in range(t, n))
            assert robust(n, d, t) is None
            print("EE-179 losses", t, "degree", d, "first", n)
    trials = [count_permutations(n) for n in range(3, 10)]
    assert trials == [0, 2, 2, 0, 0, 20, 24]
    print("EE-180", trials)
