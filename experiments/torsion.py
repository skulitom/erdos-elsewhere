"""Exact square-lattice torsion, surviving walks and two absorbing sites."""
import argparse
from fractions import Fraction as F
from itertools import product

D = ((1, 0), (0, 1), (-1, 0), (0, -1))


def neigh(p):
    x, y = p
    return ((x + dx, y + dy) for dx, dy in D)


def lifetimes(S):
    n = len(S)
    B = {p: i for i, p in enumerate(S)}
    A = []
    for p, i in B.items():
        row = [0] * n + [4]
        row[i] = 4
        for q in neigh(p):
            if q in B:
                row[B[q]] = -1
        A.append(row)
    # fraction-free elimination
    prev = 1
    for i, r in enumerate(A):
        for s in A[i + 1 :]:
            a = s[i]
            for j in range(i + 1, n + 1):
                s[j] = (r[i] * s[j] - a * r[j]) // prev
        prev = r[i]
    # scaled by determinant
    u = [0] * n
    for i in range(n - 1, -1, -1):
        r = A[i]
        u[i] = (prev * r[n] - sum(r[j] * u[j] for j in range(i + 1, n))) // r[i]
    assert all(4 * u[B[p]] == 4 * prev + sum(u[B[q]] for q in neigh(p) if q in B) for p in S)
    return F(sum(u), prev), F(max(u), prev)


def shape(v):
    def c(i):
        return -(i // 2) if i % 2 == 0 else (i + 1) // 2

    return tuple((c(x), c(y)) for y, h in enumerate(v) for x in range(h))


def parts(n, m):
    if n == 0:
        yield ()
        return
    for i in range(min(n, m), 0, -1):
        for t in parts(n - i, i):
            yield (i,) + t


def conj(t):
    return tuple(sum(y >= x for y in t) for x in range(1, t[0] + 1))


def unique(n):
    for p in parts(n, n):
        if p >= conj(p):
            yield p


def walk(S, N):
    v = {p: 1 for p in S}
    A = []
    for _ in range(N):
        v = {p: sum(v.get(q, 0) for q in neigh(p)) for p in S}
        A.append(sum(v.values()))
    return A


def squares(m):
    a = lifetimes(shape((m,) * m))[0]
    c = 0
    for v in unique(m * m):
        b = lifetimes(shape(v))[0]
        assert b < a or (v == (m,) * m and a == b), (v, b, a)
        c += 1
    print("EE-541", m, a, c)


def square(m):
    return set(product(range(m), repeat=2))


def flap(m):
    d = (m - 1) // 2
    return square(m) - set(product((0, m - 1), repeat=2)) | {(d + j, m) for j in (-1, 0, 1, 2)}


def difference(m, L):
    A = walk(flap(m), L)
    B = walk(square(m), L)
    return [x - y for x, y in zip(A, B)]


from math import gcd, log


def kernel(n):
    """Integer multiple of (4I-A)^(-1) on a square, using row recurrence."""
    O = [[0] * n for _ in range(n)]
    I = [[int(i == j) for j in range(n)] for i in range(n)]

    def step(B, C):
        E = [[0] * n] + B + [[0] * n]
        return [
            [4 * x - a - b - c for x, a, b, c in zip(E[i + 1], E[i], E[i + 2], C[i])]
            for i in range(n)
        ]

    C, B = O, I
    for i in range(n):
        C, B = B, step(B, C)
    # The first-to-last block is the inverse of B.
    A = [u + v for u, v in zip(B, I)]
    t = 1
    for i, r in enumerate(A):
        for j, s in enumerate(A):
            if i != j:
                a = s[i]
                A[j] = [(r[i] * x - a * y) // t for x, y in zip(s, r)]
        t = r[i]
    d = gcd(t, *(x for s in A for x in s[n:]))
    t //= d
    H = [O, [[x // d for x in s[n:]] for s in A]]
    for i in range(1, n):
        H.append(step(H[-1], H[-2]))
    # G between source row i and target row j is a sum of every second block.
    for k in range(2, n + 1):
        H[k] = [[x + y for x, y in zip(a, b)] for a, b in zip(H[k], H[k - 2])]

    def G(p, q):
        i, a = divmod(p, n)
        j, b = divmod(q, n)
        return H[n - abs(i - j)][a][b] - H[max(0, abs(n - 1 - i - j) - 1)][a][b]

    return t, G


def traps(n):
    t, G = kernel(n)
    W = range(n * n)
    D = [G(i, i) for i in W]
    U = [4 * sum(G(i, j) for j in W) for i in W]

    def nb(p):
        return [n * i + j for i, j in neigh(divmod(p, n)) if 0 <= i < n and 0 <= j < n]

    for p in W:
        N = nb(p)
        assert 4 * U[p] - sum(U[q] for q in N) == 4 * t
        assert all(4 * G(p, r) - sum(G(q, r) for q in N) == t * (p == r) for r in W)
    best = 0
    den = 1
    res = []
    for i in W:
        a, b = divmod(i, n)
        if a > b or 2 * b >= n:
            continue
        for j in W:
            if i == j:
                continue
            z = G(i, j)
            x = D[i] * U[j] ** 2 + D[j] * U[i] ** 2 - 2 * z * U[i] * U[j]
            y = D[i] * D[j] - z * z
            assert y > 0
            d = x * den - y * best
            if d > 0:
                best = x
                den = y
                res = []
            if d >= 0:
                res.append((i, j))
    i, j = res[0]
    a, b = divmod(i, n)
    c, d = divmod(j, n)
    ds = (a - c) ** 2 + (b - d) ** 2
    load = F(sum(U), t) - F(best, 4 * t * den)
    center = all(i + j == n * n - 1 for i, j in res)
    if n <= 7:
        assert load == lifetimes(square(n) - {(a, b), (c, d)})[0]
    return (a, b), (c, d), center, ds, load, F(max(U), t)


def run(full):
    for m in range(1, 7 if full else 5):
        squares(m)
    for m in range(7, 12 if full else 9):
        a = lifetimes(flap(m))[0]
        b = lifetimes(square(m))[0]
        assert a > b
        print("EE-541 side and improvement", m, float(a - b))
    L = 100 if full else 25
    for m in range(7, 41 if full else 15):
        A = difference(m, L)
        assert all((v > 0) == (k >= (7 if m == 7 else 4)) for k, v in enumerate(A, 1))
    print("EE-542 sides 7 to", m, "steps 1 to", L)
    print("EE-543/544 n, traps, central symmetry, squared distance, scaled ratio, residual")
    for n in range(2, 36 if full else 10):
        p, q, op, d, _, M = traps(n)
        assert op == (n not in (3, 8, 13))
        print(
            n,
            p,
            q,
            op,
            d,
            round(d * log(n) / float(M), 5),
            round(float(M) / d - log(n) - log(log(n)) / 2, 5),
        )


def examples():
    def grid(n, A, P=()):
        return [
            "grid",
            [
                "".join(
                    "-" if (x, y) in P else "+" if y == n else "*" if (x, y) in A else "."
                    for x in range(n)
                )
                for y in reversed(range(n + 1))
            ],
        ]

    def gaps(m):
        A = difference(m, 12)
        return [
            "bars",
            [round(v / 4**k, 3) for k, v in enumerate(A, 1)],
            list(map(str, range(1, 13))),
            [6 if m == 7 else 3],
        ]

    R = [traps(n) for n in range(4, 16)]
    return {
        541: [
            (
                "Forty-nine starts",
                grid(7, square(7)),
                "Add the expected exit times from all sites. The square scores 37237/68.",
            ),
            (
                "The same area",
                grid(7, flap(7)),
                "All four corners move onto the top edge. Total lifetime rises by about 1.66.",
            ),
        ],
        542: [
            (
                "Side seven",
                gaps(7),
                "Change in total survival probability after each step. The first positive difference is at seven.",
            ),
            ("Side eight", gaps(8), "The new row starts winning on the fourth step."),
        ],
        543: [
            (
                "Size thirteen",
                grid(13, square(13), R[9][:2]),
                "An optimal pair in red. Its midpoint misses the center.",
            ),
            (
                "Size fifteen",
                grid(15, square(15), R[11][:2]),
                "These two traps are opposite one another and lie off both diagonals.",
            ),
        ],
        544: [
            (
                "Distance squared",
                ["bars", [r[3] for r in R], list(map(str, range(4, 16)))],
                "Optimal squared gaps at sides 4 to 15. The gaps can decrease.",
            ),
            (
                "After rescaling",
                [
                    "plot",
                    [
                        [round(r[3] * log(n) / float(r[5]), 4) for n, r in enumerate(R, 4)],
                        [1] * len(R),
                    ],
                    ["scaled ratio", "one"],
                ],
                "Squared gap times log side divided by the uncut peak. The finite values are far from the predicted leading limit.",
            ),
        ],
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    run(p.parse_args().large)
