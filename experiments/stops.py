"""Growing road stops. Exact integer minimax and a logarithmic gap schedule."""
import argparse
from fractions import Fraction as Q
from math import fsum, log, log1p
from functools import lru_cache

C = 1 / (2 * log(2) ** 2)


def labels(n):
    # In geometric order the unsplit old labels follow the new children.
    m = 2 ** (n.bit_length() - 1)
    return list(range(2 * m, 2 * n)) + list(range(n, 2 * m))


def gap(i):
    return log1p(1 / i) / log(2)


def layout(n):
    return [gap(i) for i in labels(n)]


def data(n):
    g = layout(n)
    assert abs(fsum(g) - 1) < 1e-12
    a = n * fsum(x * x for x in g)
    p = max(x * y for x, y in zip(g, g[1:]))
    b = (n - 1) * (a / n + 2 * p)
    if n % 2 == 0:
        assert abs(p - gap(n) * gap(n + 1)) < 1e-14
    return a, n * n * (C - a), sum(n * x >= 1 for x in g) / n, n * (b - C)


def opt(N):
    def rate(n, s):
        a, b = divmod(N, n)
        return Q(s, (n - b) * a * a + b * (a + 1) ** 2)

    @lru_cache(None)
    def rec(p):
        n = len(p)
        h = rate(n, sum(v * v for v in p))
        if n == N:
            return h, ()
        best = N + 1
        for i, a in enumerate(p):
            if a == 1 or i and p[i - 1] == a:
                continue
            for u in range(a // 2, 0, -1):
                t = tuple(sorted(p[:i] + p[i + 1 :] + (u, a - u)))
                y = rate(n + 1, sum(v * v for v in t))
                if y >= best:
                    continue
                x, _ = rec(t)
                if x < best:
                    best = x
                    w = t
                if best <= h:
                    return h, w
        return max(best, h), w

    p = (N,)
    best, _ = rec(p)
    stages = []
    while p:
        if rate(len(p), sum(a * a for a in p)) == best:
            stages.append(len(p))
        p = rec(p)[1]
    rec.cache_clear()
    return best, stages


def segments(rows, names):
    steps = []
    for row in rows:
        y = 0
        bars = []
        for i, x in enumerate(row):
            bars.append([y, y + x, i % 2])
            y += x
        steps.append(bars)
    return ["segments", steps, names]


def examples():
    ns = [4, 8, 16, 32, 64]

    def bars(Y):
        return ["bars", [round(y, 6) for y in Y], list(map(str, ns)), []]

    return {
        433: [
            (
                "One stop at a time",
                segments([layout(i) for i in range(2, 6)], list("2345")),
                "Lengths are logarithms. A new boundary splits the longest segment.",
            ),
            (
                "Second-order slack",
                bars([data(i)[1] for i in ns]),
                "Scaled slack approaches about 0.05059 as the number of gaps doubles.",
            ),
        ],
        434: [
            (
                "The same average cost",
                segments([[1, 4, 4], [2, 2, 5]], ["A", "B"]),
                "Divide all lengths by nine. The two rows have different numbers of above-average gaps.",
            ),
            (
                "Threshold one",
                bars([data(i)[2] for i in ns]),
                "Share of logarithmic gaps at least as long as the mean. The target is 0.443.",
            ),
        ],
        435: [
            (
                "Order matters",
                segments([[3, 3, 1, 1], [3, 1, 3, 1]], ["A", "B"]),
                "In A the two largest gaps can merge. In B a short gap separates them.",
            ),
            (
                "The worst closure",
                segments([[6, 1, 1], [4, 3, 1]], ["A", "B"]),
                "Merging the first two gaps increases the sum of squares by 18 in A and 6 in B.",
            ),
        ],
        436: [
            (
                "Ten gaps",
                segments([[2] * 3 + [3] * 4 + [4] * 3, [3] * 10], ["now", "ideal"]),
                "On a 30-mile road the squared sums are 96 and 90. The cost ratio is 16/15.",
            ),
            (
                "Fifteen gaps",
                segments([[2] * 3 + [1, 2, 1, 2, 3, 3] + [2] * 6, [2] * 15], ["now", "ideal"]),
                "The same ratio appears again. Each odd gap leaves an odd descendant.",
            ),
        ],
    }


def main(large):
    print("C, slack, tail, closure", C, 7 / (288 * log(2) ** 2), 1 / log(2) - 1, 3 * C)
    for i in [2, 4, 5, 8, 16, 64, 256, 1024, 4096]:
        s = labels(i)
        j = s.index(i)
        assert labels(i + 1) == s[:j] + [2 * i, 2 * i + 1] + s[j + 1 :]
        print(i, *data(i))
    cases = range(3, 37) if large else [6, 8, 9, 12, 15, 20, 24, 30]
    for N in cases:
        ratio, tight = opt(N)
        if N % 6 == 0:
            assert ratio >= Q(16, 15)
        if N == 30:
            assert ratio == Q(16, 15)
        print("grid", N, ratio, tight)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    main(p.parse_args().large)
