"""Crossings of reflected chords. Pass --large for the longer prime and period tests."""
from itertools import combinations
import argparse


def seg(n, r):
    return [(j * r % n, j * (r + 1) % n) for j in range(1, n)]


def cross(x, y):
    a, b = sorted(x)
    c, d = sorted(y)
    return a < c < b < d or c < a < d < b


from bisect import bisect_left
from math import isqrt


def prime(p):
    return p > 1 and all(p % j for j in range(2, isqrt(p) + 1))


def clique(n, r):
    A = seg(n, r)
    best = 1
    # Cut at an anchor. The other chords have to run between its two arcs.
    for a, b in A:
        C = []
        for c, d in A:
            x, y = sorted(((c - a) % n, (d - a) % n))
            if 0 < x < (b - a) % n < y:
                C.append((x, -y))
        L = []
        # Descending ties in the second coordinate forbid shared first endpoints.
        for x, y in sorted(C):
            i = bisect_left(L, -y)
            if i == len(L):
                L.append(-y)
            else:
                L[i] = -y
        best = max(best, 1 + len(L))
    return best


def quick(n, r):
    T = [0] * (n + 2)

    def add(i):
        while i <= n:
            T[i] += 1
            i += i & (-i)

    def pre(i):
        k = 0
        while i > 0:
            k += T[i]
            i -= i & (-i)
        return k

    Y = sorted((min(a, b), -max(a, b)) for a, b in seg(n, r))
    # Earlier chords whose right endpoint lies strictly inside the current chord
    z = 0
    for a, b in Y:
        z += pre(-b - 1) - pre(a)
        add(-b)
    return z


def short(p, r):
    for s in range(2, p):
        b = (-s * r) % p
        if 0 < b < s:
            return s, s - b, b
    return p, 0, 0


def guess(p):
    return (p - 1) * (p + 5) // 72 if p % 12 == 1 else (p - 3) // 4 if p % 12 == 7 else (p - 5) // 6


def gap(p):
    S = [0]
    for r in range(1, p // 2):
        c = quick(p, r)
        if p <= 37:
            assert c == sum(cross(x, y) for x, y in combinations(seg(p, r), 2))
        S.append(S[-1] + c)
    z, i, k = min(
        (S[i] + S[k] - S[i + k], i, k) for i in range(1, len(S)) for k in range(1, len(S) - i)
    )
    assert z == guess(p)
    return z, i, k


def run(full):
    for p in range(7, 402 if full else 72, 2):
        if not prime(p):
            continue
        g = gap(p)
        if p <= 31 or p in [97, 199, 401]:
            print("EE-577", p, g)
    for n in range(4, 14):
        for r in range(1, n // 2):
            B = seg(n, r)
            brute = max(
                k
                for k in range(1, n // 2 + 1)
                if any(all(cross(x, y) for x, y in combinations(C, 2)) for C in combinations(B, k))
            )
            assert brute == clique(n, r)
    failures = []
    for p in range(7, 180 if full else 48, 2):
        if not prime(p):
            continue
        A = [clique(p, r) for r in range(1, p // 2)]
        above = [r for r, w in enumerate(A, 1) if w > 2 * ((p + 8) // 10)]
        if p >= 29:
            assert above == [1, (p - 3) // 2]
        if p in [23, 29, 41, 97, 179]:
            print("EE-578", p, above, A[0], A[-1])
        for r, w in enumerate(A, 1):
            s, a, b = short(p, r)
            assert w <= s and (p <= 2 * s * s or w == s)
            if p > s * s and w < s:
                failures.append((p, r, s, w))
    print("EE-579", "above square", failures)
    assert (17, 4, 4, 3) in failures
    if full:
        assert prime(4621) and short(4621, 1251) == (48, 23, 25)
        w = clique(4621, 1251)
        print("EE-579", 4621, 1251, 48, w)
        assert w == 47
    for r in range(1, 6 if full else 4):
        vals = {n: clique(n, r) for n in range(2 * r + 2, 320 if full else 76)}
        bad = [n for n in vals if n + 4 * r + 2 in vals and vals[n + 4 * r + 2] != vals[n] + 2]
        print("EE-580", r, max(bad, default=None), max(vals) - 4 * r - 2)
        if r == 3:
            assert (vals[41], vals[55]) == (7, 8)


def examples():
    def chords(p, r, J):
        return [
            "circle",
            [""] * p,
            [[(r * j) % p, (r + 1) * j % p, 1] for j in J],
            [2] + [0] * (p - 1),
        ]

    return {
        577: [
            (
                "First block",
                [
                    "bars",
                    [88, 72, 68, 71, 61, 75, 55, 80, 63, 82],
                    list(map(str, range(1, 11))),
                    [0, 1, 2],
                ],
                "For 23 marks the first three frames have 228 crossings.",
            ),
            (
                "A later rival",
                [
                    "bars",
                    [88, 72, 68, 71, 61, 75, 55, 80, 63, 82],
                    list(map(str, range(1, 11))),
                    [7, 8, 9],
                ],
                "The last three have 225. The proposed minimum gap is three.",
            ),
        ],
        578: [
            (
                "Frame one",
                chords(29, 1, range(10, 20)),
                "Ten pairwise crossing chords at 29 marks. The source is marked in rose.",
            ),
            (
                "Frame thirteen",
                chords(29, 13, [7, 19, 17, 15, 14, 11, 9]),
                "These seven chords also beat the cutoff of six.",
            ),
        ],
        579: [
            (
                "Odd sum",
                chords(23, 7, [4, 18, 11]),
                "Weights one and two bound the size by three. Here every pair crosses.",
            ),
            (
                "Even sum",
                chords(17, 4, [3, 6, 12]),
                "Weights three and one give a bound of four. Only three can be attained.",
            ),
        ],
        580: [
            (
                "Size 41",
                chords(41, 3, [11, 29, 12, 30, 13, 14, 21]),
                "A family of seven after three reflections.",
            ),
            (
                "Size 55",
                chords(55, 3, [15, 39, 16, 40, 17, 18, 19, 38]),
                "The next size in this progression has width eight, only one more.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    run(parser.parse_args().large)
