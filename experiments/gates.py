"""Binary switching circuits. Use --large for the full depth and slope tables."""
import sys
from fractions import Fraction
from itertools import combinations
from functools import cache


@cache
def depth(n):
    if n == 1:
        return {1: 0}
    D = {}
    for i in range(1, n // 2 + 1):
        for a, r in depth(i).items():
            for b, s in depth(n - i).items():
                for t in (a * b, 2**n - a * b):
                    D[t] = min(D.get(t, n), max(r, s) + 1)
    return D


@cache
def slopes(n):
    if n == 1:
        return {1: 1}
    D = {}
    for i in range(1, n // 2 + 1):
        for a, r in slopes(i).items():
            for b, s in slopes(n - i).items():
                for t in (a * b, 2**n - a * b):
                    D[t] = max(D.get(t, 0), b * r + a * s)
    return D


def plus(p, q):
    return tuple(a + b for a, b in zip(p + (0,) * len(q), q + (0,) * len(p)))[: max(len(p), len(q))]


def mul(p, q):
    v = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            v[i + j] += a * b
    return tuple(v)


def gate(p, q, k):
    if k == "&":
        return mul(p, q)
    return plus(plus(p, q), tuple(-x for x in mul(p, q)))


def val(p, a=1, b=2):
    s = p[-1]
    m = 1
    for x in reversed(p[:-1]):
        m *= b
        s = s * a + x * m
    return s


@cache
def routes(n):
    if n == 1:
        return {(0, 1): (1, 1)}
    D = {}
    for i in range(1, n // 2 + 1):
        for a, (x, y) in routes(i).items():
            for b, (u, v) in routes(n - i).items():
                for p, l, h in [(gate(a, b, "&"), x * u, y * v), (gate(a, b, "|"), x + u, y + v)]:
                    lo, hi = D.get(p, (l, h))
                    D[p] = min(lo, l), max(hi, h)
    return D


def maxima(n):
    return max(Fraction(hi, lo) for lo, hi in routes(n).values())


def reversals(p, q):
    signs = [a > b for a, b in zip(p, q) if a != b]
    return sum(x != y for x, y in zip(signs, signs[1:]))


def grid_check(n, r=16):
    table = [[val(p, i, r) for i in range(1, r)] for p in routes(n)]
    return max(reversals(p, q) for p, q in combinations(table, 2))


def responses(p):
    return p**4 + p**2 - p**6, p * (1 - (1 - p) ** 3) * (1 - (1 - p) ** 2)


def examples():
    P = [i / 40 for i in range(41)]
    two = [responses(x) for x in P]
    q = depth(5)
    X = range(1, 32, 2)
    return {
        129: [
            (
                "Five switches",
                ["bars", [q[x] for x in X], [str(x) for x in X]],
                "Each bar gives the least depth for the indicated odd numerator over 32.",
            ),
            (
                "Hardest numerator",
                [
                    "bars",
                    [max(depth(i).values()) for i in range(2, 13)],
                    list(map(str, range(2, 13))),
                ],
                "Worst minimum depth as the number of switches increases from two to twelve.",
            ),
        ],
        130: [
            (
                "Four to twelve",
                [
                    "plot",
                    [
                        [
                            round(slopes(n)[2 ** (n - 1) - 1] / 2 ** (n - 1), 3)
                            for n in range(4, 13)
                        ],
                        [round(n**0.25, 3) for n in range(4, 13)],
                    ],
                    ["Best slope", "Fourth root"],
                ],
                "At the output just below one half, the best derivative can move up or down with switch count.",
            ),
            (
                "All targets",
                ["bars", [slopes(5)[a] / 16 for a in X], list(map(str, X)), [7, 8]],
                "Largest derivative at each attainable numerator over 32. The two targets nearest one half are highlighted.",
            ),
        ],
        131: [
            (
                "Two response curves",
                ["plot", list(map(list, zip(*two))), ["Circuit A", "Circuit B"]],
                "The common closing probability runs from zero to one. Both circuits use six switches.",
            ),
            (
                "Magnify the gap",
                [
                    "plot",
                    [[round((a - b) * 100, 2) for a, b in two], [0] * 41],
                    ["A − B in points", "Zero"],
                ],
                "The difference in percentage points changes sign twice inside the interval.",
            ),
        ],
        132: [
            (
                "Six switches",
                ["bars", [4, 6], ["A", "B"]],
                "The reliability curves agree exactly. One circuit has four minimal routes and the other has six.",
            ),
            (
                "Repeat in series",
                [
                    "plot",
                    [[4**n for n in range(1, 5)], [6**n for n in range(1, 5)]],
                    ["A copies", "B copies"],
                ],
                "Using one through four copies multiplies route counts, with equality of reliability preserved.",
            ),
        ],
    }


if __name__ == "__main__":
    large = "--large" in sys.argv
    for n in range(2, 19 if large else 14):
        D = depth(n)
        S = slopes(n)
        m = S[2 ** (n - 1) - 1]
        assert len(D) == len(S) == 2 ** (n - 1)
        assert max(D.values()) <= 2 * (n - 1).bit_length()
        print(
            "EE-129/130, n, depth, slope, fourth-power test",
            n,
            max(D.values()),
            m / 2 ** (n - 1),
            m**4 >= n * 2 ** (4 * (n - 1)),
        )
    assert depth(10)[293] == 6
    A, B = zip(*(responses(Fraction(x, 4)) for x in (1, 2, 3)))
    assert reversals(A, B) == 2
    for n in range(4, 9):
        print("EE-131, grid lower bound", n, grid_check(n))
    for n in range(6, 11):
        print("EE-132, greatest ratio", n, maxima(n))
    assert maxima(6) == Fraction(6, 4) and maxima(10) == Fraction(14, 6)
