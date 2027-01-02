"""Binary voter chains, mean residual times, variance and observation laws."""
import argparse
from collections import Counter
from functools import lru_cache
from itertools import product
from fractions import Fraction as F

COMP = str.maketrans("01", "10")


def balanced(n, k):
    return "".join(str((i + 1) * k // n - i * k // n) for i in range(n))


@lru_cache(None)
def canon(w, both=True):
    if not both:
        return min(w[i:] + w[:i] for i in range(len(w)))
    return min(
        v[i:] + v[:i]
        for v in (w, w[::-1], w.translate(COMP), w[::-1].translate(COMP))
        for i in range(len(w))
    )


def flip(w, i):
    return w[:i] + str(1 - int(w[i])) + w[i + 1 :]


def graph(n, both=True):
    X = {}
    for w in product("01", repeat=n):
        w = "".join(w)
        if w != canon(w, both):
            continue
        R = Counter()
        for i in range(n):
            for j in (i - 1, (i + 1) % n) if both else (i - 1,):
                R[canon(flip(w, i), both) if w[i] != w[j] else w] += 1
        X[w] = R
    return X


from math import lcm


def walls(w):
    return sum(x != w[i - 1] for i, x in enumerate(w))


def moments(n, X):
    a = 2 * n
    E = {}
    S = {}
    for count in sorted(set(map(walls, X))):
        W = [w for w in X if walls(w) == count]
        if not count:
            for w in W:
                E[w] = S[w] = F(0)
            continue
        B = {w: i for i, w in enumerate(W)}
        b = len(W)
        A = [[a * (i == j) - X[w][u] for j, u in enumerate(W)] for i, w in enumerate(W)]
        for z, P in enumerate([E, S]):
            y = [
                a * (2 * E[w] - 1 if z else 1)
                + sum(m * P[v] for v, m in X[w].items() if v not in B)
                for w in W
            ]
            d = lcm(*(v.denominator for v in y))
            L = [r + [int(d * t)] for r, t in zip(A, y)]
            prev = 1
            for i, row in enumerate(L):
                for s in L[i + 1 :]:
                    for j in range(i + 1, b + 1):
                        s[j] = (row[i] * s[j] - s[i] * row[j]) // prev
                prev = row[i]
            for i in reversed(range(b)):
                r = L[i]
                P[W[i]] = (F(r[-1], d) - sum(r[j] * P[W[j]] for j in range(i + 1, b) if r[j])) / r[
                    i
                ]
            for w, t in zip(W, y):
                assert sum(m * P[v] for m, v in zip(A[B[w]], W) if m) == t
    return E, S


def check(n, L):
    X = graph(n)
    M, S = moments(n, X)
    if n == 10:
        for w in ("0010100101", "0010010101"):
            print(w, M[canon(w)], float(M[canon(w)]))
    V = {w: S[w] - M[w] ** 2 for w in M}
    D = lcm(*(r.denominator for r in M.values()))
    A = {w: int(v * D) for w, v in M.items()}
    B = {w: canon(balanced(n, w.count("1"))) for w in X}
    for t in range(L + 1):
        assert all(A[w] >= A[B[w]] for w in X), (n, t, [(w, B[w]) for w in X if A[w] < A[B[w]]][:3])
        A = {w: sum(m * A[v] for v, m in R.items()) for w, R in X.items()}
    if n % 4 == 0:
        q = n // 4
        w = canon(("0" * q + "1" * q) * 2)
        assert V[w] == min(V[v] for v in V if v.count("1") == 2 * q)
        print(n, "variance", float(V[w]), float(V["01" * (n // 2)]))
    print(n, len(X), "mean agrees", L)

    canon.cache_clear()


from random import Random


def learn(n):
    # Distinct integer weighted history sums certify distinct full laws.
    # A collision only suggests a candidate. Check the pair by exact recursion.
    R = Random(n)
    X = graph(n, False)
    V = {w: 1 for w in X}

    def g(w):
        return w.count("1")

    for t in range(1, 2 * n // 3):
        Z = [R.randrange(100, 1000000) for k in range(n + 1)]
        V = {w: sum(c * V[x] * Z[g(x)] for x, c in row.items()) for w, row in X.items()}
        P = {}
        for w in X:
            P.setdefault((g(w), V[w]), []).append(w)
        if len(P) == len(X):
            break
        Q = min((v for v in P.values() if len(v) > 1), key=lambda v: v[0].count("1"))
    assert len(P) == len(X) and t == 2 * n // 3 - 1

    @lru_cache(None)
    def equal(S, k):
        if sum(c for _, c in S):
            return False
        if not k:
            return True
        U = {}
        for w, c in S:
            for v, m in X[w].items():
                C = U.setdefault(g(v), Counter())
                C[v] += m * c
        return all(
            equal(tuple(sorted((v, c) for v, c in C.items() if c)), k - 1) for C in U.values()
        )

    assert equal(((Q[0], 1), (Q[1], -1)), t - 1)
    print(n, t, Q[:2], equal.cache_info().currsize)
    equal.cache_clear()
    canon.cache_clear()


def blind(n, T):
    X = graph(n, False)
    reflected = {v: canon(v[::-1], False) for v in X}

    def visit(V, k):
        if not k:
            return
        for j in {walls(w) for w in V}:
            Z = {w: V[w] for w in V if walls(w) == j}

            def step(a):
                return sum(c * Z.get(x, 0) for x, c in X[a].items())

            A = {w: step(w) for w in X}
            for w in X:
                right = sum(c * Z.get(reflected[x], 0) for x, c in X[reflected[w]].items())
                assert A[w] == right
            visit({x: v for x, v in A.items() if v}, k - 1)

    visit({w: 1 for w in X}, T)
    print("EE-559 n, depth", n, T)
    canon.cache_clear()


def counts(w, history, observe):
    if not history:
        return 1
    s = 0
    for i in range(len(w)):
        z = w if w[i] == w[i - 1] else flip(w, i)
        if observe(z) == history[0]:
            s += counts(z, history[1:], observe)
    return s


def exceptions():
    X = graph(10)
    A = {w: int(w.count("1") != 0) for w in X}
    u, v = "0010100101", "0010010101"
    diff = []
    for t in range(17):
        diff.append(A[canon(u)] - A[canon(v)])
        A = {w: sum(m * A[z] for z, m in r.items()) for w, r in X.items()}
    assert diff[:8] == [0] * 8 and diff[8] == 28672 and diff[15] > 0 > diff[16]
    for h, obs in [
        ([4, 3, 3], lambda w: w.count("1")),
        ([(4, 4), (2, 3)], lambda w: (walls(w), w.count("1"))),
    ]:
        a = counts("001011", h, obs)
        b = counts("001101", h, obs)
        print("history", h, a, b)
        assert a != b


def examples():
    def ring(w):
        return [
            "circle",
            list(w),
            [[i, (i + 1) % len(w), 3] for i in range(len(w))],
            [int(c) for c in w],
        ]

    def tape(v):
        return ["ribbon", v]

    return {
        557: [
            (
                "Even spacing",
                ring("0010100101"),
                "Four ones at distances two and three. Mean time to agreement is about 100.85 steps.",
            ),
            (
                "A temporary lead",
                ring("0010010101"),
                "This arrangement agrees more often by step eight. Its mean of 101.28 is higher.",
            ),
        ],
        558: [
            (
                "Alternation",
                ring("01010101"),
                "At size eight the variance of the agreement time is about 2640.56.",
            ),
            (
                "Four equal runs",
                ring("00110011"),
                "Grouping the colors in pairs lowers the variance to about 2636.68.",
            ),
        ],
        559: [
            (
                "Start with four borders",
                ring("0101"),
                "All four neighbor pairs disagree. The first copy must remove two borders.",
            ),
            (
                "A single dissenter",
                ring("0001"),
                "Only a copy by the last one can remove both remaining borders at the next step.",
            ),
        ],
        560: [
            (
                "Two updates tell too little",
                tape(["001011", "001101"]),
                "These are distinct up to rotation. All two-step population histories have the same probabilities.",
            ),
            (
                "Twelve sites",
                tape(["000010001001", "000010010001"]),
                "Six updates leave these two laws identical. Seven distinguish every starting necklace.",
            ),
        ],
    }


def run(full):
    exceptions()
    for n in range(3, 17 if full else 11):
        check(n, 250 if full else 30)
    for n in range(3, 13 if full else 9):
        blind(n, 6 if full else 4)
    for n in range(6, 20 if full else 12):
        learn(n)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    run(p.parse_args().large)
