"""Exact price grids, flat demand and two independent items."""
import argparse
from fractions import Fraction as F
from itertools import combinations, permutations
from math import sqrt, prod, lcm


def determinant(A):
    n = len(A)
    return sum(sign * prod(A[i][p[i]] for i in range(n)) for sign, p in SIGNS[n])


SIGNS = {
    n: [
        ((-1) ** sum(x > y for i, x in enumerate(p) for y in p[i + 1 :]), p)
        for p in permutations(range(n))
    ]
    for n in (2, 3, 4)
}


def prices(n, d, pre=()):
    if len(pre) == n:
        yield pre
        return
    if not pre:
        yield from prices(n, d, (d,))
        return
    j = len(pre)
    for x in range(pre[-1], pre[-1] * (j + 1) // j + 1):
        yield from prices(n, d, pre + (x,))


def opt(P):
    n = len(P)
    H = []
    # Scale prices by d, weights by its reciprocal.
    for i, p in enumerate(P, 1):
        H.append(([p * int(j >= i) for j in range(1, n + 1)], 1))
        H.append(([p * j * int(j <= i) for j in range(1, n + 1)], i))
        H.append(([-int(j == i) for j in range(1, n + 1)], 0))
    best = F(0)
    for I in combinations(H, n):
        A, C = zip(*I)
        d = determinant(A)
        if not d:
            continue
        W = [determinant([a[:i] + [x] + a[i + 1 :] for a, x in I]) for i in range(n)]
        if d < 0:
            d = -d
            W = [-a for a in W]
        if min(W) >= 0 and all(sum(x * w for x, w in zip(a, W)) <= c * d for a, c in H):
            best = max(best, F(sum(x * y for x, y in zip(P, W)), d))
    return best


def grid(n, d):
    allP = {P: opt(P) for P in prices(n, d)}
    good = {
        P: v for P, v in allP.items() if all(a + c <= 2 * b for a, b, c in zip((0,) + P, P, P[1:]))
    }
    print("sizes, scale, unrestricted, concave", n, d, max(allP.values()), max(good.values()))
    if n == 3 and d == 6:
        assert allP[(6, 10, 10)] == max(allP.values()) == F(7, 5)


def twins(m):
    # Integer masses for the positive conditional distribution.
    d = 2 * lcm(*range(m // 2, m + 1))
    tail = [d if j <= m // 2 else m * d // (2 * j) for j in range(m + 1)] + [0]
    w = [a - b for a, b in zip(tail, tail[1:])]
    hit = sum(x * tail[3 * m // 2 - i] for i, x in enumerate(w) if x)
    a = F(2 * d * d, 3 * hit)
    assert 0 < a <= 1
    v = [x * a.numerator for x in w]
    v[0] = d * (a.denominator - a.numerator)
    S = sum(v)
    sep = max(2 * t * sum(v[t:]) * S for t in range(m + 1))
    B = [0] * (2 * m + 1)
    revenue = 0
    for i, x in enumerate(v):
        for j, y in enumerate(v):
            B[i + j] += x * y
            revenue += x * y * menu(i, j, m, m // 2)
    bundle = max(t * sum(B[t:]) for t in range(2 * m + 1))
    return a, F(revenue, max(bundle, sep))


def menu(a, b, p, q):
    return p + q if min(a, b) >= q and a + b >= p + q else p if max(a, b) >= p else 0


def examples():
    def bands(x):
        return ["bars", x, ["1", "2", "3"], []]

    def g(n):
        return sum(1 - sqrt(i / (i + 1)) for i in range(1, n + 1))

    return {
        465: [
            ("Total price", bands([1, 5 / 3, 5 / 3]), "The second and third offers cost the same."),
            (
                "Income by type",
                bands([2 / 5, 2 / 3, 1 / 3]),
                "Contributions sum to seven fifths. Either simple format can earn one.",
            ),
        ],
        466: [
            ("Average price", bands([1, 1 / 2, 1 / 2]), "Unit rates for total prices 1, 1, 1.5."),
            (
                "Marginal price",
                bands([1, 0, 1 / 2]),
                "The third increment exceeds the second. This offer violates the extra restriction.",
            ),
        ],
        467: [
            (
                "From below",
                ["plot", [[g(i) for i in range(1, 41)]], ["income"]],
                "Revenue from the square-root price list for up to forty goods.",
            ),
            (
                "Both bounds",
                [
                    "plot",
                    [[g(i) for i in range(1, 41)], [1 + g(i - 1) for i in range(1, 41)]],
                    ["lower", "upper"],
                ],
                "A band less than one unit wide at every size.",
            ),
        ],
        468: [
            (
                "Seven equally likely tickets",
                ["ribbon", ["0223444"]],
                "Draw twice, independently and with replacement.",
            ),
            (
                "Revenue over 49 pairs",
                ["bars", [168, 168, 192], ["unit", "bundle", "menu"], [2]],
                "The menu charges four for either item and six for the pair.",
            ),
        ],
    }


def main(large):
    for n, d in [(2, 12), (3, 3), (3, 6)] + ([(3, 18), (4, 3)] if large else []):
        grid(n, d)
    for n in (2, 3, 10, 100, 1000):
        pref = 0
        g = 0
        for i in range(1, n + 1):
            w = 1 / sqrt(i) - 1 / sqrt(i + 1)
            pref += i * w
            g += sqrt(i) * w
            assert pref <= sqrt(i) + 1e-10 and sqrt(i) * (1 / sqrt(i) - 1 / sqrt(n + 1)) <= 1
        print("sizes, bounds", n, g, g + sqrt(n / (n + 1)))
    for m in [4, 6, 8, 10, 20, 40, 100] + ([200, 500] if large else []):
        a, r = twins(m)
        assert r == 2 - a
        if m == 4:
            assert r == F(8, 7)
        print("iid scale, positive mass, ratio", m, float(a), float(r))


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    main(p.parse_args().large)
