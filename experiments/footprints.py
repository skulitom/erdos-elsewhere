"""Area distributions. Add --large to count up to 48 steps."""
import argparse
from functools import cache
from collections import Counter
from math import factorial
from fractions import Fraction as F


@cache
def areas(e, w, n, s):
    if not e + w + n + s:
        return Counter({0: 1})
    out = Counter()
    if e:
        out.update(areas(e - 1, w, n, s))
    if w:
        out.update(areas(e, w - 1, n, s))
    if n:
        out.update({a + e - w: c for a, c in areas(e, w, n - 1, s).items()})
    if s:
        out.update({a + w - e: c for a, c in areas(e, w, n, s - 1).items()})
    return out


def corners(n):
    a = [1] + [0] * n
    for _ in range(4):
        for i in range(1, n + 1):
            for j in range(i, n + 1):
                a[j] += a[j - i]
    return a


# 0 east, 1 west, 2 north, 3 south. Fix first step east.
def smooth(n):
    @cache
    def visit(e, w, u, d, prev):
        if not (e + w + u + d):
            return Counter({0: 1}) if prev != 1 else Counter()
        c = Counter()
        x = w - e
        for j, v in enumerate((e, w, u, d)):
            if not v or j == prev ^ 1:
                continue
            z = [e, w, u, d]
            z[j] -= 1
            inc = [0, 0, x, -x][j]
            c.update({k + inc: t for k, t in visit(*z, j).items()})
        return c

    a = visit(n - 1, n, n, n, 0)
    visit.cache_clear()
    return Counter({k: 4 * t for k, t in a.items()})


def mean(d, f):
    return F(sum(f(a) * b for a, b in d.items()), sum(d.values()))


def prob(h, v):
    a = areas(h, h, v, v)
    return F(a[0], sum(a.values()))


def profile(d, n):
    return ["bars", [d[a] for a in range(-n, n + 1)], list(range(-n, n + 1)), [n]]


def examples():
    c = areas(2, 2, 2, 2)
    return {
        225: [
            (
                "Eight steps",
                profile(c, 4),
                "A clockwise and a counterclockwise circuit can cancel. Zero is the most frequent signed area.",
            ),
            (
                "The first kink",
                ["bars", [180 * 8, 32**2], ["180 × 8", "32²"], [1]],
                "For log-concavity the second bar needs to be at least as tall as the first. Here it falls short.",
            ),
        ],
        226: [
            (
                "Four partitions",
                ["bars", corners(6), list(range(7))],
                "Counts of quadruples of partitions by total size, from 0 through 6.",
            ),
            (
                "Linear corrections",
                [
                    "plot",
                    [
                        [8 * (n - 1) for n in range(5, 9)],
                        [32 * n - 40 for n in range(5, 9)],
                        [112 * n - 152 for n in range(5, 9)],
                    ],
                    ["k = 0", "k = 1", "k = 2"],
                ],
                "Correction after dividing by the length, as n runs from 5 to 8. The slopes are 8, 32 and 112.",
            ),
        ],
        227: [
            (
                "Counts",
                ["bars", [512, 992], ["1 + 3", "2 + 2"]],
                "There are more words of zero area in the second group.",
            ),
            (
                "Probabilities",
                ["bars", [float(prob(1, 3)), float(prob(2, 2))], ["1 + 3", "2 + 2"]],
                "But there are many more words in total. The chance of area zero falls.",
            ),
        ],
        228: [
            ("All words", profile(c, 4), "Two steps in each direction, with reversals allowed."),
            (
                "No reversals",
                profile(smooth(2), 4),
                "Banning immediate reversals leaves 184 of the 2,520 words. Areas 1 and −1 are missing altogether.",
            ),
        ],
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    big = p.parse_args().large
    limit = 12 if big else 7
    P = corners(2 * limit)
    assert P[:5] == [1, 4, 14, 40, 105]
    for n in range(1, limit + 1):
        c = areas(n, n, n, n)
        assert sum(c.values()) == factorial(4 * n) // factorial(n) ** 4
        assert all(c[a] == c[-a] for a in c)
        bad = [x for x in range(n * n) if c[x] ** 2 < c[x - 1] * c[x + 1]]
        assert bool(bad) == (2 <= n <= 6)
        print("EE-225", n, "failures on nonnegative side", bad)
        for k in range(n - 2):
            assert c[n * n - n - k] == 4 * n * (P[n + k] + 8 * (n * P[k] - sum(P[: k + 1])))
        if n >= 3:
            print("EE-226 row", n, "through", n - 3)
    assert areas(4, 4, 4, 4)[10] == 16 * (P[6] + 304)
    for h in range(1, limit):
        for v in range(h + 2, limit + 1):
            assert prob(h + 1, v - 1) < prob(h, v)
    print("EE-227 transfers through", limit)
    areas.cache_clear()
    for n in range(1, 11 if big else 7):
        c = smooth(n)
        q = 3 * mean(c, lambda x: x * x)
        assert (n == 1 and q == 3) or (4 * n * n < q <= 4 * n * n + F(n, 2))
        print(
            "EE-228", n, sum(c.values()), "excess per step in each direction", (q - 4 * n * n) / n
        )
