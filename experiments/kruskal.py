"""Kruskal trees on complete bipartite graphs. Exact calculations and a seeded rare-event experiment."""
import argparse
from fractions import Fraction as F
from functools import lru_cache
from math import comb, isqrt, factorial


def prob(m, n, T):
    @lru_cache(None)
    def advance(mask):
        if mask.bit_count() == len(T):
            return F(1)
        p = list(range(m + n))

        def root(x):
            while p[x] != x:
                x = p[x]
            return x

        for i, (a, b) in enumerate(T):
            if mask >> i & 1:
                p[root(a)] = root(b + m)
        q = m * n - sum(root(i) == root(j + m) for i in range(m) for j in range(n))
        return sum(advance(mask | 1 << i) for i in range(len(T)) if not mask >> i & 1) / q

    return advance(0)


def hubs(kind, v):
    S = [(0, 0), (1, 0), (2, 0)] if kind == "A" else [(0, 0), (1, 0), (1, 1), (2, 1)]
    j = 1 if kind == "A" else 2
    for i, c in enumerate(v):
        for _ in range(c):
            S.append((i, j))
            j += 1
    return tuple(S)


def triples(n):
    return [(i, j, n - i - j) for i in range(n + 1) for j in range(n + 1 - i)]


from collections import defaultdict

# Integer coefficients of 6p, 6q and the two connector densities, by powers of s,t.
P = {(0, 0): 2, (0, 2): -3, (2, 0): -3, (2, 1): 3, (0, 3): 1}
Q = {(0, 0): 2, (0, 2): -6, (0, 3): 4}
D1 = {(1, 0): 2}
D2 = {(1, 1): 4, (1, 2): -7, (3, 0): -1, (1, 3): 3, (3, 1): 1}


def mult(A, B):
    W = defaultdict(int)
    for (i, j), a in A.items():
        for (k, l), b in B.items():
            W[i + k, j + l] += a * b
    return {z: v for z, v in W.items() if v}


@lru_cache(None)
def integral(kind, p, q):
    Z = D1 if kind == "A" else D2
    for _ in range(p):
        Z = mult(Z, P)
    for _ in range(q):
        Z = mult(Z, Q)
    return sum(F(v, (i + 1) * (i + j + 2)) for (i, j), v in Z.items()) / 6 ** (p + q)


def catalog(n, kind, test):
    ell = n - (1 if kind == "A" else 2)
    I = [integral(kind, ell - j, j) for j in range(ell + 1)]
    D = {}
    for v in triples(ell):
        a, b, c = v
        z = I[a] + I[c] + (I[b] if kind == "A" else 0)
        D[v] = z
        if test and ((a <= b <= c) if kind == "A" else a <= c):
            assert z == prob(3, n, hubs(kind, v)), (v, z)
    return D


def census(n, test):
    V = catalog(n, "A", test)
    W = catalog(n, "B", test)

    def total(V):
        return sum(comb(i + j + k, i) * comb(j + k, j) * z for (i, j, k), z in V.items())

    x = n * total(V)
    y = 3 * n * (n - 1) * total(W)
    assert x + y == 1, (n, x, y)
    u = min(V.values())
    v = max(W.values())
    assert u > v if n >= 4 else u == v
    return x, u, v


from math import sqrt, pi


def seq(N):
    v = [1]
    u = [1]
    for i in range(1, N + 1):
        v = mul(v, [1, 0, -2, 1])
        u = mul(u, [1, 0, -3, 2])
        s = 0
        t = 0
        for j, (x, y) in enumerate(zip(v, u)):
            t += x - y
            s += F(3 * t, j + 1)
        yield i, s


def mul(v, w):
    Z = [0] * (len(v) + len(w) - 1)
    for i, a in enumerate(v):
        for j, b in enumerate(w):
            Z[i + j] += a * b
    return Z


from collections import Counter


def star4(n):
    @lru_cache(None)
    def step(left, S):
        if len(S) == 1:
            return F(1), F(int(any(d == 3 for d, h in S[0])))
        Z = Counter()
        total = 4 * left
        for i, c in enumerate(S):
            R = S[:i] + S[i + 1 :]
            total += (len(c) - 1 + sum(x for d, x in c)) * (4 - len(c))
            for j, (d, h) in enumerate(c):
                D = c[:j] + c[j + 1 :]
                if left:
                    Z[left - 1, tuple(sorted(R + (tuple(sorted(D + ((d, h + 1),))),)))] += left
                if h:
                    for y, b in enumerate(R):
                        T = R[:y] + R[y + 1 :]
                        for u, (a, z) in enumerate(b):
                            L = D + ((d + 1, h - 1),) + b[:u] + b[u + 1 :] + ((a + 1, z),)
                            Z[left, tuple(sorted(T + (tuple(sorted(L)),)))] += h
        r = s = 0
        for Q, k in Z.items():
            a, b = step(*Q)
            r += k * a
            s += k * b
        return F(r, total), F(s, total)

    r, s = step(n, (((0, 0),),) * 4)
    t = step.cache_info().currsize
    step.cache_clear()
    return r, s / r, t


from random import Random
from math import exp


def trial(m, g):
    n = m**3
    p = list(range(m))

    def root(i):
        while p[i] != i:
            i = p[i]
        return i

    D = {}
    c = m
    z = 0
    while c > 1:
        x, y = divmod(g.randrange(m * n), n)
        if y not in D:
            D[y] = (x, 1)
            continue
        i, d = D[y]
        u = root(i)
        v = root(x)
        if u == v:
            continue
        p[u] = v
        c -= 1
        if d == 2:
            z += 1
        D[y] = (i, d + 1)
    return z


def model(N):
    # Midpoint quadrature up to t=7 in the heuristic model
    L = 0
    R = 0
    for k in range(7 * N):
        t = (k + 0.5) / N
        if t <= 1:
            p = 0
        else:
            a, b = 0.0, 1.0
            for _ in range(60):
                p = (a + b) / 2
                if 1 - exp(-t * t * p) > p:
                    a = p
                else:
                    b = p
        u = t * p * p / N
        # integral s ds on (0,t) = t*t/2
        L += ((t * t / 2) * (1 - 2 * p * p + p**3) - (1 - p) * (R + u / 2)) / N
        R += u
    return L


def sim(full):
    g = Random(142)
    print("EE-568 heuristic mean", model(250), model(1000))
    for m, k in (
        [(3, 4000), (6, 4000), (12, 4000), (24, 2500), (48, 1800), (96, 800), (192, 250)]
        if full
        else [(6, 300), (12, 300), (24, 200)]
    ):
        Z = Counter(trial(m, g) for _ in range(k))
        print(m, k, sum(i * c for i, c in Z.items()) / k, Z)


L = 3 * sqrt(pi) / 2 * (1 / sqrt(2) - 1 / sqrt(3))


def run(full):
    assert L > 0.3449
    u = 0
    for n, a in seq(160 if full else 20):
        if n >= 2 and n <= (21 if full else 6):
            z, r, s = census(n, n <= (8 if full else 5))
            assert z == a
            print("EE-565", n, float(r / s))
        if n >= 2:
            R = lambda i: F(isqrt(10**12 * i) + 1, 10**6)
            assert (n * a - u) * (R(n) + R(n - 1)) < F(3449, 10000)
        u = n * a
        if n in (1, 2, 3, 10, 20, 40, 80, 160):
            print("EE-566", n, float(u) - L * sqrt(n))
    # With three connectors the right side has no extra leaves.
    A = prob(4, 3, ((0, 0), (1, 0), (0, 1), (2, 1), (0, 2), (3, 2)))
    B = prob(4, 3, ((0, 0), (1, 0), (1, 1), (2, 1), (2, 2), (3, 2)))
    last = 1
    for n in range(3, 18 if full else 8):
        r, y, count = star4(n)
        if n == 3:
            assert y == A / (A + 3 * B) and r == 6 * (4 * A + 12 * B)
        assert F(4, 15) < y < last
        last = y
        print("EE-567", n, float(y), count)
    sim(full)


def examples():
    def tree(m, n, T):
        P = [[90, 45 + 230 * i / (m - 1)] for i in range(m)] + [
            [390, 35 + 250 * j / (n - 1)] for j in range(n)
        ]
        return [
            "graph",
            P,
            [[i, m + j, 1] for i, j in T],
            list("ABCD"[:m]) + list(map(str, range(n))),
            [0] * m + [3] * n,
        ]

    A = [float(n * q) - sqrt(n) * L for n, q in seq(30)]
    return {
        565: [
            (
                "A three-way junction",
                tree(3, 4, hubs("A", (1, 1, 1))),
                "Each of the three left sites has one extra leaf. Probability for this labeled tree is 47/18480.",
            ),
            (
                "Two two-way links",
                tree(3, 4, hubs("B", (0, 2, 0))),
                "All extra leaves join B. This labeled tree has probability 551/221760.",
            ),
        ],
        566: [
            (
                "First six sizes",
                ["bars", [round(float(q), 4) for n, q in seq(6)], list("123456")],
                "The chance of a single three-way junction falls as more right vertices are added.",
            ),
            (
                "After the leading term",
                ["plot", [A, [7 / 24] * len(A)], ["correction", "7/24"]],
                "Subtract the proposed square-root term from n times the probability.",
            ),
        ],
        567: [
            (
                "A star after contraction",
                tree(4, 3, [(0, 0), (1, 0), (0, 1), (2, 1), (0, 2), (3, 2)]),
                "Replace each right vertex with an edge between its neighbors. A meets the other three vertices.",
            ),
            (
                "A path after contraction",
                tree(4, 3, [(0, 0), (1, 0), (1, 1), (2, 1), (2, 2), (3, 2)]),
                "The three links instead lead along A, B, C, D.",
            ),
        ],
        568: [
            (
                "Observed counts",
                ["bars", [547, 213, 32, 5, 2, 1], list("012345")],
                "Counts of right-side junctions in 800 seeded trials at m = 96.",
            ),
            (
                "Comparison law",
                [
                    "bars",
                    [round(800 * exp(-0.3784) * 0.3784**k / factorial(k), 2) for k in range(6)],
                    list("012345"),
                ],
                "Expected frequencies under a Poisson model with mean 0.3784. The rare upper counts are noisy.",
            ),
        ],
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    run(p.parse_args().large)
