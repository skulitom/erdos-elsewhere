"""EE-309–312. Add --large for complete permutation searches through side
eight, marginals through side fourteen and edge covariances through side 24.
"""
import argparse
from functools import lru_cache


@lru_cache(None)
def layers(n):
    w = [i for i in range(1 << n) if i & (i << 1) == 0]
    return w, [[j for j, v in enumerate(w) if not (u & v)] for u in w]


def count(n, holes=(), pins=(), z=1):
    w, c = layers(n)
    a = [1] + [0] * (len(w) - 1)
    for i in range(n):
        h = sum(1 << y for x, y in holes if x == i)
        t = sum(1 << y for x, y in pins if x == i)
        a = [
            sum(a[k] for k in j) * z ** u.bit_count() if not h & u and t & u == t else 0
            for u, j in zip(w, c)
        ]
    return sum(a)


def transfer(n, v):
    w, c = layers(n)
    return [sum(v[k] for k in j) for j in c]


def marginal(n, pin=False):
    w, c = layers(n)
    f = [[int(not pin or u & 1) for u in w]]
    b = [[1] * len(w)]
    for i in range(1, n):
        f.append(transfer(n, f[-1]))
        b.append(transfer(n, b[-1]))
    r = []
    for i in range(n):
        s = [a * d for a, d in zip(f[i], b[n - 1 - i])]
        r.append([sum(y for u, y in zip(w, s) if (u >> j) & 1) for j in range(n)])
    return sum(f[-1]), r


def audit(n):
    z, a = marginal(n)
    lo = min(x for r in a for x in r)
    sites = {(i, j) for i in range(n) for j in range(n) if a[i][j] == lo}
    if n >= 5:
        assert sites == {
            (i, j)
            for i in range(n)
            for j in range(n)
            if sorted((min(i, n - 1 - i), min(j, n - 1 - j))) == [1, 2]
        }
    print("309", n, z, len(sites), lo)
    b, c = marginal(n, True)
    return [abs(z * t - b * v) for t, v in zip(c[-1], a[-1])]


@lru_cache(None)
def masks(n):
    if n <= 1:
        return list(range(1 << n))
    return masks(n - 1) + [(1 << (n - 1)) + u for u in masks(n - 2)]


def advance(v, n):
    # Masks have leading bit 0 or leading pair 10. A 10 output requires
    # a 0 input. For 0 outputs combine the two transforms. In the 10
    # input branch strip two bits from each output to get the index in b.
    if n == 0:
        return v
    if n == 1:
        return [v[0] + v[1], v[0]]
    l = len(masks(n - 1))
    r = len(v) - l
    a = advance(v[:l], n - 1)
    b = advance(v[l:], n - 2)
    return [a[i] + b[i if i < r else i - r] for i in range(l)] + a[:r]


def ends(n, pin=False):
    w = masks(n)
    a = [int(not pin or u & 1) for u in w]
    for _ in range(n - 1):
        a = advance(a, n)
    return sum(a), [sum(t for u, t in zip(w, a) if (u >> i) & 1) for i in range(n)]


def edge(n):
    z, a = ends(n)
    b, c = ends(n, True)
    d = [abs(z * x - b * y) for x, y in zip(c, a)]
    return d


def extremes(n, signed):
    w, c = layers(n)
    lo, hi = None, None
    weight = [(-1) ** u.bit_count() if signed else 1 for u in w]

    # Cache one row recursion by prefix. Reflect the columns.
    def go(a, p, S):
        nonlocal lo, hi
        tot = [sum(a[k] for k in j) for j in c]
        if len(S) == 1:
            t = S[0]
            v = abs(sum(x * z for x, u, z in zip(tot, w, weight) if not u & (1 << t)))
            h = (v, p + (t,))
            if not lo or lo > h:
                lo = h
            if not hi or hi < h:
                hi = h
            return
        for j in S:
            if not p and j >= (n + 1) // 2:
                break
            go(
                [x * z if not u & (1 << j) else 0 for x, u, z in zip(tot, w, weight)],
                p + (j,),
                [v for v in S if v != j],
            )

    go([1] + [0] * (len(w) - 1), (), list(range(n)))
    return lo, hi


def blocks(p):
    return ["grid", ["." * j + "-" + "." * (len(p) - j - 1) for j in p]]


def profile(n):
    d = edge(n)
    return ["bars", [t / d[0] for t in d[:6]], list("012345"), [d.index(max(d))]]


def examples():
    return {
        309: [
            (
                "Inclusion counts at side 3",
                ["bars", [21, 13, 16], ["corner", "side", "center"], [1]],
                "A side midpoint belongs to just 13 of the 63 legal subsets.",
            ),
            (
                "Side five",
                ["grid", [".....", "..-..", ".-.-.", "..-..", "....."]],
                "Each marked cell belongs to 11,810 of 55,447 legal subsets, the smallest count.",
            ),
        ],
        310: [
            (
                "Twelve rows",
                profile(12),
                "Divide the first six absolute covariances by that at column zero.",
            ),
            ("Thirteen rows", profile(13), "The strongest response shifts to column two."),
        ],
        311: [
            (
                "Straight diagonal",
                blocks(range(4)),
                "The four red cells are forbidden. The remaining cells admit 441 subsets.",
            ),
            (
                "Adjacent pairs exchanged",
                blocks([1, 0, 3, 2]),
                "One break raises the count to 496.",
            ),
            ("Middle pair exchanged", blocks([0, 2, 1, 3]), "These holes leave just 322 subsets."),
        ],
        312: [
            (
                "A shift",
                blocks([2, 0, 1]),
                "Thirteen sets have even size and thirteen have odd size.",
            ),
            (
                "Maximum difference",
                ["bars", [0, 1, 2, 1, 2, 2, 3], list("2345678")],
                "Maximize absolute imbalance over every permutation of each size.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    large = parser.parse_args().large
    for n in range(2, 25 if large else 14):
        d = edge(n)
        if n <= (14 if large else 8):
            assert d == audit(n)
        print(
            "310",
            n,
            [i for i, x in enumerate(d) if x == max(d)],
            [round(v / d[0], 5) for v in d[:6]],
        )
    for n in range(2, 9 if large else 7):
        print("311", n, extremes(n, False))
        print("312", n, extremes(n, True))
    for n in range(4, 15 if large else 9, 2):
        print(
            "paired vs straight",
            n,
            count(n, tuple((i, i ^ 1) for i in range(n))),
            count(n, tuple((i, i) for i in range(n))),
        )
