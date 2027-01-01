"""Sticky clusters. Add --large for nine-particle movies and twelve-particle polynomials."""
import argparse
from collections import Counter
from fractions import Fraction as F
from functools import cache
from itertools import product, permutations
from math import factorial


# Simulate directly. The last entry records the label of the gap on the right.
def events(w):
    a = [(1, x, j + 1) for j, x in enumerate(w)]
    out = []
    while len(a) > 1:
        lo, hi, i = 1, 0, -1
        for j, ((m, u, _), (n, v, _)) in enumerate(zip(a, a[1:])):
            d = n * u - m * v
            if d <= 0:
                continue
            r = m * n * (m + n)
            if hi * r < lo * 2 * d:
                lo, hi, i = r, 2 * d, j
        if i < 0:
            break
        m, u, b = a[i]
        n, v, c = a[i + 1]
        out.append((F(lo, hi), b))
        a[i : i + 2] = [(m + n, u + v, c)]
    return out


def order(w):
    e = events(w)
    return tuple(i for t, i in e) if separated(w, e) else None


def separated(w, e):
    return len(e) == len(w) - 1 and len({t for t, i in e}) == len(e)


def span(n):
    seen = {}
    for cap in range(1, 20):
        last = []
        for w in product(range(cap + 1), repeat=n):
            if 0 not in w or cap not in w:
                continue
            r = order(w)
            if r and r not in seen:
                seen[r] = w
                last.append((r, w))
        if len(seen) == factorial(n - 1):
            return cap, last


def subsets(A):
    i = 0
    while i < A:
        i = (i - A) & A
        yield i


def law(n, t):
    @cache
    def size(A):
        return A.bit_count()

    @cache
    def vel(A):
        return sum(i for i in range(n) if A >> i & 1)

    @cache
    def center(A):
        return F(size(A) - 1, 2) + t * F(vel(A), size(A))

    @cache
    def parts(A):
        # Histogram indexed by leftmost block and total number of blocks.
        data = {}
        mass = factorial(size(A))
        for B in subsets(A):
            if B == A:
                continue
            C = A ^ B
            one = parts(B)[B][1]
            if one == 0:
                continue
            x = center(B) - size(B)
            q = [0] * (size(A) + 1)
            for D, row in parts(C).items():
                if center(D) > x:
                    for k in range(1, len(row)):
                        q[k + 1] += one * row[k]
            if any(q):
                mass -= sum(q)
                data[B] = q
        assert mass >= 0
        data[A] = [0, mass]
        return data

    d = [0] * n
    for row in parts((1 << n) - 1).values():
        for k in range(1, len(row)):
            d[k - 1] += row[k]
    return d


def signChanges(cs):
    # Increase the absolute value in steps of 9/8. Ignore grid zeros.
    last = 1
    changes = 0
    for j in range(-200, 201):
        x = -F(9, 8) ** j
        y = F(0)
        for c in cs[::-1]:
            y = y * x + c
        if y:
            changes += int(last * y < 0)
            last = y
    return changes


def long_run(k):
    b = [0, 4 * k + 1]
    for j in range(3, k + 2):
        b.extend((j, 4 * k + 2 - j))
    a = [i for i in range(4 * k + 1, 0, -1) if i != 2 and i not in b]
    return [2] + a + sorted(b, reverse=True)


def examples():
    w = (8, 7, 4, 5, 6, 2, 3, 1, 0)
    e = events(w)
    a = law(6, 1)
    return {
        201: [
            (
                "Velocities",
                ["bars", list(w), list(range(9)), [1, 2, 4, 5]],
                "Nine speeds in site order. The first pair to meet has speeds 6 and 2.",
            ),
            (
                "Successive mergers",
                ["bars", [float(t) for t, i in e], [i for t, i in e], [7]],
                "Height gives time, with the initial gap number below. The eighth merger happens at 9/7.",
            ),
        ],
        202: [
            (
                "Choose the gaps",
                ["ribbon", ["35412"]],
                "Close the third gap, then the fifth. Join the two pairs across gap four. The first two gaps disappear last.",
            ),
            (
                "Read the speeds",
                ["bars", [3, 2, 5, 2, 2, 0], [1, 2, 3, 4, 5, 6], [2, 3]],
                "Start particles 3 and 4 at speeds 5 and 2. Their gap closes in a third of a second.",
            ),
        ],
        203: [
            (
                "Descents",
                ["bars", [1, 57, 302, 302, 57, 1], list(range(6))],
                "Number of permutations of six speeds by descent count. Complementation makes this symmetric.",
            ),
            (
                "Surviving gaps",
                ["bars", a, list(range(6)), [2, 3]],
                "Number of orders by gaps left at time one. The two middle columns no longer tie.",
            ),
        ],
        204: [
            (
                "An escaping particle",
                ["bars", [2, 3, 4, 1, 5, 0], list(range(6)), [0]],
                "Speed 2 escapes. The other five particles eventually form a single cluster.",
            ),
            (
                "The last gap",
                [
                    "bars",
                    [float(t) for t, i in events([2, 3, 4, 1, 5, 0])],
                    [i for t, i in events([2, 3, 4, 1, 5, 0])],
                    [3],
                ],
                "Merger times with gap numbers below. The last two moving groups approach at speed 1/6, meeting at time 15.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    big = parser.parse_args().large
    for n in range(2, 10 if big else 8):
        best = None
        lasts = Counter()
        for v in permutations(range(n)):
            e = events(v)
            t = e[-1][0] if e else F(0)
            lasts[t] += 1
            if separated(v, e) and (best is None or t < best):
                best = t
        assert best == [1, None, 3, 2, F(5, 3), F(3, 2), F(15, 11), F(9, 7)][n - 2]
        mean = sum(t * c for t, c in lasts.items()) / factorial(n)
        if n == 6:
            assert mean == F(51232633, 21621600) and max(lasts) == 15
        print("EE-201 and EE-204", n, "fastest distinct", best, "mean last", mean)
    assert order([3, 2, 5, 2, 2, 0]) == (3, 5, 4, 1, 2)
    for n in range(2, 7):
        cap, worst = span(n)
        assert cap == [1, 1, 2, 3, 5][n - 2]
        print("EE-202", n, cap, worst[0])
    assert law(4, 4) == [5, 10, 8, 1] and law(6, 1) == [1, 73, 336, 264, 45, 1]
    for n in range(2, 13 if big else 9):
        a = law(n, 1)
        assert sum(a) == factorial(n) and signChanges(a) == n - 1
        if n <= 7:
            brute = Counter(sum(t <= 1 for t, g in events(v)) for v in permutations(range(n)))
            assert [brute[n - 1 - i] for i in range(n)] == a
        print("EE-203", n, a)
    for k in range(1, 31):
        w = long_run(k)
        assert sorted(w) == list(range(4 * k + 2))
        assert events(w)[-1][0] == k * (2 * k + 1) * (4 * k + 1)
    print("EE-204 cubic construction through", k)
