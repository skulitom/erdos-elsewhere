"""EE-317–320. Use --large for all directions through dimension ten,
crossings and minimum gaps through nine, and the restricted search to 44.
"""
import argparse
from itertools import combinations
from fractions import Fraction as F
from math import prod, factorial, sqrt, gcd


def coeffs(a):
    c = [1]
    for x in a:
        c = [u - v for u, v in zip(c + [0] * x, [0] * x + c)]
    return c


def H(a, t=0):
    n = len(a)
    k = sum(a) - t
    c = coeffs(a)
    z = sum(c[i] * (k - 2 * i) ** (n - 1) for i in range((k + 1) // 2))
    return F(z, 2 ** (n - 1) * prod(a) * factorial(n - 1)) ** 2 * sum(x * x for x in a)


def ends(n, t):
    return tuple(range(1, n - t + 1)) + tuple(range(2 * n - t + 1, 2 * n + 1))


def profiles(a):
    c = coeffs(a)
    k = sum(a)
    d = prod(a)
    return d, [
        sum(c[i] * (s - 2 * i) ** (len(a) - 1) for i in range((s + 1) // 2))
        for s in range(k, 0, -1)
    ]


def flips(x, y):
    u, s = x
    v, t = y
    sign = 0
    result = []
    for i, (p, q) in enumerate(zip(s, t)):
        d = p * v - q * u
        if d and sign * d <= 0:
            result.append(i)
            sign = 1 if d > 0 else -1
    return result


def examine(n, full=True):
    high = low = None
    values = {}
    groups = {}
    for a in combinations(range(1, 2 * n + 1), n):
        h = H(a)
        if not high or h > high[0]:
            high = h, a
        if not low or h < low[0]:
            low = h, a
        if not full:
            continue
        groups.setdefault((sum(a), sum(x * x for x in a)), []).append(a)
        if gcd(*a) == 1:
            assert h not in values, (a, values[h])
            values[h] = a
    print("317/318", n, high[1], sqrt(high[0]), low[1], sqrt(low[0]))
    assert low[0] == H(ends(n, 1))
    if n >= 5:
        assert high[0] == H(ends(n, n))
    if n in (3, 4, 5):
        print("paired vs block", sqrt(H(ends(n, 2))), sqrt(H(ends(n, n))))
    if not full or n < 3:
        return
    v = sorted(values)
    gap, b, c = min((y - x, values[x], values[y]) for x, y in zip(v, v[1:]))
    print("320", n, len(values), gap, float(gap), b, c)
    best = []
    for l in groups.values():
        if len(l) < 2:
            continue
        table = {a: profiles(a) for a in l}
        for a, b in combinations(l, 2):
            t = flips(table[a], table[b])
            if len(t) > len(best):
                best = t
                pair = a, b
    if best:
        print("319", n, len(best) - 1, pair, best)


def examples():
    a, b = (1, 5, 6, 8), (2, 3, 7, 8)
    diff = [float(H(a, i) - H(b, i)) for i in range(20)]
    return {
        317: [
            (
                "Dimension " + str(n),
                [
                    "bars",
                    [sqrt(H(ends(n, 2))), sqrt(H(ends(n, n)))],
                    ["pair", "block"],
                    [0 if n == 4 else 1],
                ],
                "Two large coefficients win at four, but the upper block wins at five.",
            )
            for n in (4, 5)
        ],
        318: [
            (
                "One large coefficient",
                ["bars", list(ends(5, 1)), list("12345"), [4]],
                "The last coordinate just matches the sum of the others.",
            ),
            (
                "Choose a split",
                ["bars", [1, 2, 3], ["27", "28", "38"]],
                "Best number of large coefficients within the two-block family, by dimension.",
            ),
        ],
        319: [
            (
                "Matched lengths",
                ["ribbon", ["1568", "2378"]],
                "Both coordinate sums are 20. Both squared lengths are 126.",
            ),
            (
                "Squared volume difference",
                ["plot", [diff, [0] * 20], ["first minus second", "tie"]],
                "At integer levels 0 through 19 the sign changes three times.",
            ),
        ],
        320: [
            (
                "Almost equal",
                ["ribbon", ["1456", "1567"]],
                "The two squared volumes differ by 11 divided by 2,116,800.",
            ),
            (
                "Closest gap",
                ["bars", [7, 9, 10, 11], list("6789")],
                "Exponent in scientific notation, with the minus sign removed, by dimension.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    large = parser.parse_args().large
    for n in range(2, 11 if large else 8):
        examine(n, n <= 9)
    a, b = (1, 5, 6, 8), (2, 3, 7, 8)
    print("319 exact differences", [H(a, t) - H(b, t) for t in range(20)])
    prev = None
    for n in range(2, 45 if large else 13):
        k = min(range(1, n + 1), key=lambda j: H(ends(n, j)))
        if k != prev:
            print("318 restricted switch", n, k)
            prev = k
