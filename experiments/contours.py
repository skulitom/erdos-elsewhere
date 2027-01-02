"""Triangular sign boards, finite patches and an exact torus polynomial."""
import argparse
from itertools import product
from math import comb
from fractions import Fraction as Q


def board(n):
    N = n * n
    ALL = (1 << N) - 1
    first = sum(1 << (n * i) for i in range(n))
    last = first << (n - 1)

    def grow(p):
        return (
            ((p & ~last) << 1)
            | ((p & ~first) >> 1)
            | (p << n)
            | (p >> n)
            | ((p & ~first) << (n - 1))
            | ((p & ~last) >> (n - 1))
        )

    def count(u):
        a = 0
        while u:
            a += 1
            p = u & -u
            u ^= p
            while p:
                p = grow(p) & u
                u ^= p
        return a

    masks = [
        sum(1 << (n * x + y) for x in range(n) for y in range(n) if 2 * (x % 2) + y % 2 == j)
        for j in range(4)
    ]

    def loss(S):
        return N + 4 - sum(count(v ^ S) + count(ALL ^ v ^ S) for v in masks)

    return loss


def census(n):
    size = n + 6
    f = board(size)
    bits = [1 << ((i + 3) * size + j + 3) for i in range(n) for j in range(n)]
    best = {}
    for i in range(1 << (n * n)):
        z = f(sum(bits[j] for j in range(n * n) if i >> j & 1))
        k = i.bit_count()
        if k not in best or z < best[k][0]:
            best[k] = [z, i]
    for k, (z, i) in best.items():
        assert z >= 0 and (z + 2) ** 2 >= 32 * k
    print("size and minimum loss", [(k, x[0]) for k, x in sorted(best.items())])


def measure(S):
    n = max(max(x, y) for x, y in S) + 7
    return board(n)(sum(1 << ((i + 3) * n + j + 3) for i, j in S))


def combset(L):
    return [(2 * i, y) for i, (b, h) in enumerate(L) for y in range(b, b + h)]


def comb_loss(L):
    s = sum(2 * h + 2 for a, h in L)
    for (a, h), (b, g) in zip(L, L[1:]):
        s -= 2 * max(0, min(a + h, b + 1 + g) - max(a, b + 1) - 1)
    return s


def hexagon(r):
    return [(i, j) for i in range(2 * r + 1) for j in range(2 * r + 1) if r <= i + j <= 3 * r]


def staggered(m):
    return combset([(m - 1 - i, 2 * m) for i in range(m)])


def test(large):
    count = 0
    for a, b in product(range(1, 7), repeat=2):
        for u, v in product(range(min(a, b) + 1), repeat=2):
            if u + v >= a + b:
                continue
            S = [(i, j) for i in range(a + 1) for j in range(b + 1) if u <= i + j <= a + b - v]
            assert measure(S) == 2 * (2 * a + 2 * b - u - v) + 2
            count += 1
    print("strip intersections", count)
    assert count == 513
    for m in range(1, 9):
        S = staggered(m)
        assert len(S) == 2 * m * m and measure(S) == 8 * m - 2
        assert measure(hexagon(m)) == 12 * m + 2
    for L in product(list(product(range(3), range(1, 5))), repeat=4 if large else 3):
        assert measure(combset(L)) == comb_loss(L)
    census(4 if large else 3)


def counts(n):
    N = n * n
    full = (1 << N) - 1
    g = []
    for x in range(n):
        for y in range(n):
            g.append(
                sum(
                    1 << (((x + i) % n) * n + (y + j) % n)
                    for i, j in [(1, 0), (0, 1), (-1, 1), (-1, 0), (0, -1), (1, -1)]
                )
            )
    arr = [0] * (1 << N)
    for i in range(1, 1 << N):
        a = i & -i
        z = i ^ a
        p = a
        while p:
            t = p & -p
            p -= t
            new = g[t.bit_length() - 1] & z
            p |= new
            z -= new
        arr[i] = 1 + arr[z]
    mask = sum(1 << (x * n + y) for x in range(0, n, 2) for y in range(0, n, 2))
    B = [0] * (N + 1)
    for i in range(1 << N):
        B[i.bit_count()] += arr[i ^ mask] + arr[full ^ mask ^ i]

    return B


def torus():
    B = counts(4)
    assert B == B[::-1]
    print("exact conditional means", [Q(v, comb(16, i)) for i, v in enumerate(B[:9])])
    assert B[7] * comb(16, 8) < B[8] * comb(16, 7)
    # Remove powers of u=p(1-p) times (p+(1-p))^(16-2k).
    C = []
    for k in range(9):
        C.append(B[k])
        for i in range(17 - 2 * k):
            B[k + i] -= C[-1] * comb(16 - 2 * k, i)
    assert not any(B)
    print("coefficients in u", C)
    # Bernstein coefficients of the derivative on 0 <= u <= 1/4.
    z = [
        sum(Q((i + 1) * C[i + 1] * comb(j, i), 4**i * comb(7, i)) for i in range(j + 1))
        for j in range(8)
    ]
    print("derivative", z)
    assert max(z) < 0


def picture(S, c=0):
    flips = {(i + 3, j + 3) for i, j in S}
    return [
        "contours",
        [
            "".join(str(int(((2 * (i % 2) + j % 2) == c) ^ ((i, j) in flips))) for i in range(10))
            for j in range(12)
        ],
        sorted(flips),
    ]


def examples():
    B = [5, 64, 390, 1536, 4471, 10128, 18282, 26096, 29442]
    C = [5, -16, 14, 24, 31, -104, 220, -240, 90]

    def average(p):
        return sum(a * (p * (1 - p)) ** i for i, a in enumerate(C))

    return {
        485: [
            (
                "One parity class",
                picture([]),
                "Coral dots are negative. Gold segments separate the two signs in each small triangle.",
            ),
            (
                "A hexagon of seven",
                picture(hexagon(1)),
                "White rings mark the seven reversals. Across all four backgrounds, fourteen regions disappear.",
            ),
        ],
        486: [
            (
                "Aligned runs",
                picture(combset([(1, 4), (1, 4)]), 2),
                "Two parallel runs at equal heights. The total loss is sixteen.",
            ),
            (
                "Staggered runs",
                picture(combset([(1, 4), (0, 4)]), 2),
                "Lower the right run by one step. Fourteen regions disappear in total.",
            ),
        ],
        487: [
            (
                f"Parity {k//2},{k%2}",
                picture(staggered(2), k),
                "The same eight reversals on each of the four backgrounds. The combined loss is fourteen.",
            )
            for k in range(4)
        ],
        488: [
            (
                "Fixed number of flips",
                ["plot", [[B[i] / comb(16, i) for i in range(5, 9)]], ["regions"]],
                "From five to eight changes the final step increases the average region count.",
            ),
            (
                "Independent flips",
                ["plot", [[average(i / 40) for i in range(21)]], ["regions"]],
                "The exact polynomial decreases from probability zero through one half.",
            ),
        ],
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    test(p.parse_args().large)
    torus()
