"""Exact counts for EE-101 to EE-104. The subset recursion branches on the last arrival."""
from functools import cache
from itertools import combinations_with_replacement
from math import factorial, comb
from fractions import Fraction as F


@cache
def taken(w):
    occ = 0
    for a in w:
        while occ >> a & 1:
            a += 1
        occ |= 1 << a
    return occ


@cache
def report(w):
    if not w:
        return ((0,), (1,), (1,))
    n = len(w)
    z = [0] * (n + 1)
    u = [0] * (n + 1)
    v = [0] * (n + 1)
    for i, a in enumerate(w):
        b = w[:i] + w[i + 1 :]
        free = a
        while (taken(b) >> free) & 1:
            free += 1
        d = free - a
        t, x, y = report(b)
        for j, x0 in enumerate(t):
            z[j] += x0
        z[d] += factorial(n - 1)
        for j, r in enumerate(x):
            u[j + (d == 0)] += r
        for j, r in enumerate(y):
            v[max(j, d)] += r
    return z, tuple(u), tuple(v)


def valid(n):
    return (
        w
        for w in combinations_with_replacement(range(n), n)
        if all(a <= i for i, a in enumerate(w))
    )


def direct(w):
    v = []
    occ = 0
    for a in w:
        i = a
        while occ >> i & 1:
            i += 1
        occ |= 1 << i
        v.append(i - a)
    return v


@cache
def chain(n, t):
    if n <= t + 1:
        return F(1)
    return sum((chain(j, t) for j in range(max(2, n - t), n)), F(0)) / n


@cache
def thresholds(D, t):
    excess = sum((F(i + 1 - t, i + 1) for i in range(t + 1, D + 1)), F(0))
    peak = sum((1 - chain(D + 1, i) for i in range(t, D)), F(0))
    return excess, peak


def tail(v, j):
    return sum((i - j) * x for i, x in enumerate(v) if i > j)


def determinant(rows):
    if not rows:
        return 1
    return sum(
        (-1) ** j * a * determinant([r[:j] + r[j + 1 :] for r in rows[1:]])
        for j, a in enumerate(rows[0])
        if a
    )


def discriminant(p):
    derivative = [(len(p) - 1 - i) * x for i, x in enumerate(p[:-1])]
    matrix = []
    for row, copies in [(p, 3), (derivative, 4)]:
        for j in range(copies):
            matrix.append([0] * j + row + [0] * (copies - 1 - j))
    return F(determinant(matrix), p[0])


def examples():
    def queue(w):
        return ["ribbon", ["".join(map(str, s)) for s in (w, direct(w))]]

    return {
        101: [
            (
                "The short drives",
                queue([0, 0, 1, 2]),
                "The top row gives preferences in arrival order. The bottom row gives extra distances. An allowance of one covers every driver.",
            ),
            (
                "The long drive",
                queue([0, 1, 2, 0]),
                "With the same preferences, the last arrival now covers all three units of distance. Two of them are above the allowance.",
            ),
        ],
        102: [
            (
                "Four drivers",
                ["bars", [2, 10, 12], ["1", "2", "3"]],
                "For preferences 0, 0, 1, 2 the bars count the orders giving each possible number of lucky drivers.",
            ),
            (
                "Eight drivers",
                ["bars", [972, 6312, 14508, 13920, 4608], list("12345")],
                "Counts for 0, 0, 0, 1, 1, 2, 3, 4. These give a polynomial with two nonreal zeros.",
            ),
            (
                "Average per lucky set",
                [
                    "bars",
                    [
                        round(a / comb(8, i), 1)
                        for i, a in enumerate([972, 6312, 14508, 13920, 4608], 1)
                    ],
                    list("12345"),
                ],
                "After dividing by the number of possible lucky sets of each size, the peak stays at three. Values rounded to one decimal.",
            ),
        ],
        103: [
            (
                "A sure peak",
                ["bars", [0, 6, 0], ["1", "2", "3"]],
                "With three drivers all wanting zero, all six arrival orders have peak two.",
            ),
            (
                "A higher average",
                ["bars", [2, 10, 12], ["1", "2", "3"]],
                "With preferences 0, 0, 1, 2 the peak averages 29/12. Two arrival orders keep the peak at one.",
            ),
        ],
        104: [
            (
                "Forward",
                queue([3, 1, 0, 0, 2]),
                "Read the preferences from left to right. The lower row shows the delays, whose squares sum to eight.",
            ),
            (
                "Reverse",
                queue([2, 0, 0, 1, 3]),
                "Reverse the drivers, then park again on the empty street. The squares now sum to six. Sorted order costs four.",
            ),
        ],
    }


if __name__ == "__main__":
    counts = report((0, 0, 0, 1, 1, 2, 3, 4))[1][1:6]
    assert counts == (972, 6312, 14508, 13920, 4608)
    assert discriminant([i // 12 for i in counts[::-1]]) == -19911741440
    for n in range(1, 12):
        num = 0
        for w in valid(n):
            num += 1
            row = w[::2][::-1] + w[1::2]
            D = sum(i - a for i, a in enumerate(w))
            base = sum((i - a) ** 2 for i, a in enumerate(w))
            for q in [row, row[::-1]]:
                assert sum(d * d for d in direct(q)) <= 2 * base, (w, q)
            if n > 10:
                continue
            z, u, v = report(w)
            assert sum(z) == n * factorial(n) and sum(u) == sum(v) == factorial(n)
            assert sum(i * c for i, c in enumerate(z)) == factorial(n) * D
            for j in range(1, n):
                assert j * (n - j) * u[j] ** 2 >= (j + 1) * (n - j + 1) * u[j - 1] * u[j + 1], w
            for t in range(n):
                a, b = thresholds(D, t)
                assert tail(z, t) <= a * factorial(n) and tail(v, t) <= b * factorial(n), (w, t)
                if w == (0,) + tuple(range(n - 1)):
                    assert tail(z, t) == a * factorial(n) and tail(v, t) == b * factorial(n)
        assert num == comb(2 * n, n) // (n + 1)
        print(n, num, "lists", "reversal only" if n == 11 else "all four tests")
