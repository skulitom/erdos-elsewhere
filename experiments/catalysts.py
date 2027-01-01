"""EE-329–332. Use --large to repeat the searches at budgets 400, 800 and 30."""
import argparse
from itertools import accumulate


def top(u, v):
    return list(accumulate(sorted((a * b for a in u for b in v), reverse=True)))


def good(x, y, v):
    return all(a <= b for a, b in zip(top(x, v), top(y, v)))


from math import isqrt
from fractions import Fraction as F


def cases(n):
    for b in range(3, n):
        for a in range(b + 2, min(2 * b, isqrt(n * b)) + 1):
            c = max(a + 4, (a * a + b - 1) // b)
            d = min(b - 2, (b * b) // a)
            if c <= n and d:
                yield F(a, b), min(F(c, a), F(b, d), F(2)), (a, b, c, d)


def vectors(v):
    a, b, c, d = v
    return (c - 2, a + 2, b - 1, d + 1), (c, a - 1, b + 1, d)


from collections import Counter


def blocks(x, t):
    c = {1: 1}
    for _ in range(t):
        v = Counter()
        for a, w in c.items():
            for b in x:
                v[a * b] += w
        c = v
    return sorted(c.items())


def power(x, y, t):
    a, b = blocks(x, t), blocks(y, t)
    r = s = i = j = 0
    while a or r:
        if not r:
            u, r = a.pop()
        if not s:
            v, s = b.pop()
        k = min(r, s)
        i += u * k
        j += v * k
        if i > j:
            return False
        r -= k
        s -= k
    return True


def tuples(n):
    for l, h, (a, b, x, y) in cases(n):
        for c in range(x, n + 1):
            for d in range(1, y + 1):
                yield a, b, c, d


def greedy(n):
    z = []
    for l, h, u in sorted(cases(n), key=lambda row: row[1]):
        if not z or l > z[-1]:
            z.append(h)
    return z


def small(l, h):
    for q in range(1, l.denominator + 1):
        p = (l.numerator * q + l.denominator - 1) // l.denominator
        if p * h.denominator <= q * h.numerator:
            return p + q, p, q


def records(n):
    # fixed b determines cap a, c. track max at smallest N.
    z = [0] * (n + 1)
    w = [() for _ in z]
    for l, h, v in cases(n):
        a, b, c, d = v
        if a + b <= z[c]:
            continue
        p, q, r = small(l, h)
        if z[c] < p:
            z[c] = p
            w[c] = (q, r, a, b, c, d)

    for i in range(9, n + 1):
        z[i] = max(z[i], z[i - 1])
        assert (2 * i + 1 - z[i]) ** 2 >= 9 * (i - 1)
        if (2 * i + 1 - z[i]) ** 2 == 9 * (i - 1):
            print("329 equality", i, z[i], w[i])


def joint(n):
    cols = Counter()
    for v in tuples(n):
        x, y = vectors(v)
        a, b, c, d = v
        assert not good(x, y, (1,)) and good(x, y, (a, b))
        cols[(power(x, y, 3), power(x, y, 4))] += 1
    assert not cols[False, False]
    print("332", n, cols)
    for v in ((8, 5, 13, 3), (23, 21, 27, 19)):
        x, y = vectors(v)
        print(v, [power(x, y, j) for j in range(1, 6)])


def share():
    pairs = [vectors(v) for v in tuples(12)]
    for z in ((3, 2), (5, 3), (2, 3, 4, 6)):
        print("331", z, sum(good(x, y, z) for x, y in pairs), "out of", len(pairs))
    assert all(good(x, y, (2, 3, 4, 6)) for x, y in pairs)


def examples():
    x, y = vectors((5, 3, 9, 1))
    return {
        329: [
            (
                "One failed prefix",
                ["plot", [top(x, [1]), top(y, [1])], ["X", "Y"]],
                "X leads by one after the first two entries.",
            ),
            (
                "Use 5 and 3",
                ["plot", [top(x, [5, 3]), top(y, [5, 3])], ["X products", "Y products"]],
                "The scaled products repair the comparison at every prefix.",
            ),
        ],
        330: [
            (
                "Intervals at N = 13",
                [
                    "segments",
                    [[[float(l), float(h), i % 5]] for i, (l, h, v) in enumerate(cases(13))],
                    list("12345678"),
                ],
                "The mark at 2 is a single point. Four points suffice to hit all eight intervals.",
            ),
            (
                "Menu size",
                ["bars", [189, 555, 1621, 4714], ["100", "200", "400", "800"]],
                "The number of distinct ratios grows faster than the budget in these tests.",
            ),
        ],
        331: [
            (
                "A common list",
                ["bars", [2, 3, 4, 6], list("1234")],
                "These four entries serve all cases through budget twelve.",
            ),
            (
                "Success counts",
                ["bars", [16, 13, 21], ["3/2", "5/3", "list"]],
                "Out of 21 comparisons, only the longer helper handles every one.",
            ),
        ],
        332: [
            (
                "Third and fourth powers",
                [
                    "ribbon",
                    [
                        "".join("Y" if power(*vectors(v), k) else "N" for k in range(1, 5))
                        for v in ((8, 5, 13, 3), (23, 21, 27, 19))
                    ],
                ],
                "Read from one to four copies. Y means the prefix test passes.",
            ),
            (
                "Exactly one success",
                ["bars", [10, 38], ["third only", "fourth only"]],
                "Out of 5,462 cases, 48 pass exactly one of the two tests.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    large = parser.parse_args().large
    records(400 if large else 50)
    for n in [13, 100, 200, 400, 800] if large else [13, 50, 100]:
        print("330", n, len(greedy(n)))
    share()
    joint(30 if large else 14)
