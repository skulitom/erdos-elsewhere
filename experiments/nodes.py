"""EE-353 to EE-356. Integer interpolation certificates. --large checks all reported ranges."""
import argparse
from itertools import combinations
from math import factorial
from math import lcm, cos, pi, prod
from fractions import Fraction as F
from itertools import groupby
from bisect import bisect


def den(w):
    return [prod(abs(x - y) for y in w if x != y) for x in w]


def extremal(n, d):
    # Floating-point cosine only selects a starting set. All certificates use integers.
    w = [0]
    for i in range(1, d):
        w.append(min(n - d + i, max(w[-1] + 1, round(n * (1 - cos(pi * i / d)) / 2))))
    w.append(n)
    steps = 0
    while True:
        # Lagrange interpolation to alternating values, scaled by their common denominator.
        D = den(w)
        L = lcm(*D)
        W = [L // v for v in D]

        def val(t):
            if t in w:
                return (-1) ** (d - w.index(t)) * L
            P = prod(t - z for z in w)
            return sum(a * (P // (t - z)) for z, a in zip(w, W))

        vals = [val(i) for i in range(n + 1)]
        y, j = max((abs(v), j) for j, v in enumerate(vals))
        if y == L:
            break
        # Pivot at the largest violation. Replace the neighbor with matching sign.
        k = bisect(w, j)
        if (vals[j] > 0) != (vals[w[k]] > 0):
            k -= 1
        w[k] = j
        steps += 1
    groups = [
        tuple(q)
        for _, q in groupby((i for i, v in enumerate(vals) if abs(v) == L), key=lambda i: vals[i])
    ]
    assert len(groups) == d + 1
    return F(sum(W), L), groups, steps


def scan(N, D):
    last = {}
    record = (F(-1), 0, 0)
    peak = {}
    for n in range(1, N + 1):
        for d in range(1, min(D, n) + 1):
            m, g, _ = extremal(n, d)
            if d in last:
                assert all(max(x) <= min(y) and max(y) <= min(x) + 1 for x, y in zip(last[d], g))
            last[d] = g
            count = prod(map(len, g))
            peak[d] = max(peak.get(d, 0), count)
            if d >= 6:
                assert count < 2 ** (d - 1)
            if n >= d * d:
                penalty = (m * n**d / 2 ** (2 * d - 1) - 1) * n * n / d**3
                record = max(record, (penalty, n, d))
                assert 6 * penalty <= 1
    print("largest scaled penalty and grid", record, "most ties by degree", peak)


def slides(n, d):
    m, g, _ = extremal(n, d)
    fac = factorial(n)

    def distance(v):
        return sum(min(abs(x - y) for y in block) for x, block in zip(v, g))

    scores = {
        (0,) + t + (n,): sum(fac // x for x in den((0,) + t + (n,)))
        for t in combinations(range(1, n), d - 1)
    }
    assert min(scores.values()) == m * fac
    assert sum(v == m * fac for v in scores.values()) == prod(map(len, g))
    for w, cost in scores.items():
        dist = distance(w)
        if not dist:
            continue
        moves = [
            w[:i] + (w[i] + a,) + w[i + 1 :]
            for i in range(1, d)
            for a in (-1, 1)
            if w[i] + a != w[i + a]
        ]
        assert any(scores[v] < cost and distance(v) < dist for v in moves)
        if w == (0, 5, 7, 8, 10):
            print("slides", [(v, scores[v], distance(v)) for v in [w] + moves])


def marker(n, group):
    return "".join("X" if i in group else "." for i in range(n + 1))


def poly(x):
    u = x - 34
    return u**5 - 1445 * u**3 + 417244 * u


def examples():
    return {
        353: [
            (
                "Grid extension",
                [
                    "ribbon",
                    [
                        marker(16, [0, 2, 8, 14, 16]) + "  ",
                        marker(17, [0, 3, 8, 15, 17]) + " ",
                        marker(18, [0, 3, 9, 15, 18]),
                    ],
                ],
                "Three optimal choices on consecutive grids. Follow each X down the rows.",
            ),
            (
                "Scaled costs",
                ["bars", [10000 / 504, 10000 / 630, 10000 / 810], ["16", "17", "18"]],
                "Costs multiplied by 10000 as the grid grows.",
            ),
        ],
        354: [
            (
                "An alternating certificate",
                ["plot", [[poly(x) / 2827440 for x in range(69)]], ["P / M"]],
                "Each of the four interior turns touches a bound at two adjacent integers.",
            ),
            (
                "Tied positions",
                ["ribbon", [" 0  6 23 44 61 68", "    7 24 45 62   "]],
                "Choose one number in each column, giving sixteen possibilities.",
            ),
        ],
        355: [
            (
                "No loss at degree three",
                ["ribbon", [marker(12, [0, 3, 9, 12])]],
                "The four continuous extrema already fall on the grid.",
            ),
            (
                "Scaled excess",
                [
                    "bars",
                    [4 / 63, 832609 / 5160960, 208658 / 1299375, 1 / 6],
                    ["16", "17", "68", "cap"],
                    [3],
                ],
                "Degree four for grids 16 and 17, degree five at 68. Compare the proposed 1/6.",
            ),
        ],
        356: [
            (
                "Two moves",
                ["ribbon", [marker(10, [0, a, 7, b, 10]) for a, b in ((5, 8), (5, 9), (4, 8))]],
                "Initial, steepest drop, then a move from the start toward an optimum.",
            ),
            (
                "Distances",
                ["bars", [5, 5, 4], ["start", "drop", "left"], [2]],
                "Sliding 5 to 4 saves a move compared with sliding 8 to 9.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    big = parser.parse_args().large
    for n, d in [(16, 4), (17, 4), (18, 4), (68, 5), (12, 3), (10, 4)]:
        print(n, d, extremal(n, d))
    scan(180 if big else 35, 24 if big else 10)
    if big:
        for d in (6, 7, 8):
            for n in range(181, 950):
                assert prod(map(len, extremal(n, d)[1])) < 2 ** (d - 1)
    for n in range(2, 19 if big else 12):
        for d in range(1, n + 1):
            slides(n, d)
    print("slides checked through", n)
