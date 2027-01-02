"""Two ordered allocations, exact occupancy counts and partition tests."""
import argparse
from fractions import Fraction as F
from math import comb, factorial as f, prod, perm


def K(m, a):
    v = [1]
    for _ in range(m):
        v = [
            i * (v[i] if i < len(v) else 0) + (a - i + 1) * (v[i - 1] if i else 0)
            for i in range(min(a, len(v)) + 1)
        ]
    return v


def C(m, a, b):
    r = [0] * (min(m, a, b) + 1)
    for i, x in enumerate(K(m, a)):
        for j, y in enumerate(K(i, b)):
            r[j] += x * y * b ** (a - i)
    return [F(x, a**m * b**a) for x in r]


def delta(m, a, b):
    return [x - y for x, y in zip(C(m, a, b), C(m, b, a))]


def sizes(m, a, b):
    return [
        sum(
            F(
                b * comb(a, i) * (b - 1) ** (a - i) * comb(m, k) * i**k * (a - i) ** (m - k),
                a**m * b**a,
            )
            for i in range(a + 1)
        )
        for k in range(m + 1)
    ]


def skew(m, a, b):
    d = [x - y for x, y in zip(sizes(m, a, b), sizes(m, b, a))]
    return [sum(comb(j - i, 3) * x for j, x in enumerate(d) if j >= i + 3) for i in range(m - 2)]


from collections import Counter
from functools import lru_cache


@lru_cache(None)
def st(n, j):
    if n == 0:
        return int(j == 0)
    return j * st(n - 1, j) + st(n - 1, j - 1) if j else 0


def partitions(n, k):
    if not n:
        yield ()
        return
    for i in range(1, min(n, k) + 1):
        for p in partitions(n - i, i):
            yield (i,) + p


def styles(m, n):
    tv = 0
    Q = Counter()
    K = Counter()
    for p in partitions(m, m):
        if len(p) > n:
            continue
        r = [1]
        for h in p:
            a = [0] * (len(r) + h)
            for k, x in enumerate(r):
                for i in range(1, h + 1):
                    a[k + i] += x * st(h, i)
            r = a
        w = f(m) // (prod(f(i) for i in p) * prod(f(j) for j in Counter(p).values()))

        def mass(a, b):
            return F(
                perm(b, len(p))
                * w
                * sum(y * perm(a, k) * b ** (a - k) for k, y in enumerate(r[: a + 1])),
                a**m * b**a,
            )

        d = mass(n, 2 * n) - mass(2 * n, n)
        tv += abs(d)
        Q[p.count(4)] += d
        K[len(p)] += d
    assert not sum(K.values())
    return tv / 2, sum(map(abs, Q.values())) / 2, sum(map(abs, K.values())) / 2


def examples():
    def dist(a, b):
        return ["bars", [float(x) for x in C(6, a, b)[1:]], list("1234"), []]

    def info(m):
        return ["bars", [float(x) for x in styles(m, 2)], ["all", "fours", "count"], [0]]

    return {
        477: [
            ("Four then six", dist(4, 6), "Distribution of the final group count from six labels."),
            (
                "Six then four",
                dist(6, 4),
                "Reversing the order shifts mass from one and two toward three and four.",
            ),
        ],
        478: [
            (
                "Before trimming",
                ["ribbon", ["AAAA BBB"]],
                "Four labels in A and three in B make five triples.",
            ),
            (
                "One removed per bin",
                ["ribbon", ["AAA  BB "]],
                "One triple remains. Removing another label per bin would destroy it.",
            ),
        ],
        479: [
            (
                f"{m} starting labels",
                info(m),
                "Total variation distances for the full partition, the number of quartets and the total group count. Stage sizes are two and four.",
            )
            for m in [4, 5]
        ],
        480: [
            (
                "One quartet",
                ["ribbon", ["AAAABC"]],
                "Six labels form three groups. One has size four.",
            ),
            (
                "Three pairs",
                ["ribbon", ["AABBCC"]],
                "Six labels again form three groups. The observer hearing only three cannot tell these apart.",
            ),
        ],
    }


def main(large):
    for m in range(1, 27 if large else 13):
        for a in range(2, 13 if large else 7):
            for b in range(a + 1, 15 if large else 9):
                d = delta(m, a, b)
                assert sum(d) == 0
                assert not any(x > 0 and min(d[:i]) < 0 for i, x in enumerate(d))
                if m < 4:
                    assert not any(d)
                if m == 4:
                    assert d[1] == F((a - 1) * (b - 1) * (b - a), a**3 * b**3)
                if m <= (20 if large else 10):
                    h = skew(m, a, b)
                    assert not h or (h[0] == 0 and min(h) >= 0)
    print("signed mass differences", delta(5, 4, 6))
    print("trimmed triple gaps", skew(4, 2, 3))
    for n, m in [(2, 4), (2, 5), (3, 6), (4, 8), (8, 12)] + (
        [(12, 16), (16, 20), (16, 24)] if large else []
    ):
        v = styles(m, n)
        print(n, m, "TV for partition, quartets, count", v if n < 4 else tuple(map(float, v)))
        assert v[0] >= max(v[1:]) and v[-1] == sum(map(abs, delta(m, n, 2 * n))) / 2
        if n == 2 and m == 4:
            assert v == (F(3, 64), F(3, 256), F(3, 256))
        if n == 2 and m == 5:
            assert v == (F(45, 512), F(45, 512), F(15, 512))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    main(parser.parse_args().large)
