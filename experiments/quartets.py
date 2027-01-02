"""Teams in binary trees. Use --large for the full searches."""
import argparse
from random import Random
from math import gcd, comb


def scores(N):
    # A is an upper bound for the bottom k. B optimizes the top k.
    A = [None, [0, 0]]
    B = [None, [0, 0]]
    L = [None, [0]]
    for n in range(2, N + 1):
        E = [0] * (n + 1)
        F = E[:]
        G = E[:]
        for x in range(1, n // 2 + 1):
            y = n - x
            a = (x - 1) * comb(y, 2)
            b = (y - 1) * comb(x, 2)
            for r in range(n + 1):
                for j in range(max(0, r - y), min(x, r) + 1):
                    z = j * a + (r - j) * b
                    u = A[x][j] + A[y][r - j] + z
                    h = B[x][j] + B[y][r - j] + z
                    if j == max(0, r - y):
                        U = u
                    else:
                        U = min(U, u)
                    F[r] = max(F[r], h)
                    if j == min(x, r):
                        G[r] = max(G[r], h)
                E[r] = max(E[r], U)
        # The final split is the even one.
        L.append(sorted([a + h for h in L[x]] + [b + h for h in L[y]]))
        A.append(E)
        B.append(F)
        assert all(sum(L[-1][:k]) == E[k] for k in range(n + 1))
        assert G == F
    assert B[10][5] == 220
    print("EE-513, EE-514 through", N, "leaves")


def match(a, b, L, R):
    V = [0] * ((a + b) // 4 + 1)
    for i, u in enumerate(L):
        for j, v in enumerate(R):
            A = a - 4 * i
            B = b - 4 * j
            t = u * v
            for k in range(min(A, B) // 2 + 1):
                V[i + j + k] += t
                t = t * comb(A - 2 * k, 2) * comb(B - 2 * k, 2) // (k + 1)
    while not V[-1]:
        V.pop()
    return tuple(V)


def check(P, Q):
    # Keep decreasing powers. The leading coefficient of b is positive,
    # so clearing a denominator does not affect signs.
    a, b = list(P[::-1]), list(Q[::-1])
    while len(b) > 1:
        if len(a) != len(b) + 1:
            return False
        while a and len(a) >= len(b):
            c = a[0]
            a = [x * b[0] - (b[i] * c if i < len(b) else 0) for i, x in enumerate(a)][1:]
        if not a:
            return False
        if a[0] >= 0:
            return False
        d = gcd(*a)
        a, b = b, [-x // d for x in a]
    return len(a) <= 2


def real(V):
    return len(V) <= 2 or check(V, tuple(i * x for i, x in enumerate(V) if i))


def packings(limit):
    ans = [(), (1,)]
    for n in range(2, limit + 1):
        W = [match(x, n - x, ans[x], ans[n - x]) for x in range(1, n // 2 + 1)]
        H = tuple(map(max, zip(*[w + (0,) * (n // 4 + 1 - len(w)) for w in W])))
        assert W[-1] == H
        ans.append(H)
    print("EE-515 through", limit, "leaves")


def roots(full):
    S = [set(), {(1,)}]
    for n in range(2, 21 if full else 15):
        U = {
            match(a, n - a, l, r)
            for a in range(1, n // 2 + 1)
            for l in S[a]
            for r in S[n - a]
            if a * 2 != n or l <= r
        }
        S.append(U)
        assert all(real(v) for v in U)
    print("EE-516", n, "leaves,", len(U), "profiles at final size")
    rng = Random(753)

    def build(n):
        if n == 1:
            return (1,)
        a = rng.randint(1, n - 1)
        return match(a, n - a, build(a), build(n - a))

    count = 0
    for n in range(5, 85 if full else 28):
        for _ in range(152 if full else 12):
            assert real(build(n))
            count += 1
    print("EE-516", count, "sampled trees")


def tree(a, b, colors, labels=None):
    pts = []
    edges = []
    names = []
    tones = []

    def add(i, k, y, first=False):
        j = len(pts)
        pts.append((i + (k - 1) / 2, y))
        tones.append(colors[i] if k == 1 else 3)
        names.append(labels[i] if k == 1 and labels else "")
        if k > 1:
            l = a if first else k // 2
            for ii, size in ((i, l), (i + l, k - l)):
                edges.append((j, add(ii, size, y - 1)))
        return j

    add(0, a + b, 0, True)
    return ["graph", pts, edges, names, tones]


def examples():
    return {
        513: [
            (
                "Four against four",
                tree(4, 4, [0] * 8, [19] * 8),
                "Each leaf belongs to nineteen teams. The numbers count teams through the leaf.",
            ),
            (
                "Three against five",
                tree(3, 5, [0] * 5 + [1] * 3, [20] * 3 + [15] * 2 + [14] * 3),
                "Three leaves improve, but the bottom three fall from 57 incidences to 42.",
            ),
        ],
        514: [
            (
                "Mark the first three",
                tree(3, 5, [2] * 3 + [0] * 5),
                "Each red leaf has ten ways to choose the opposite pair and two choices for its partner.",
            ),
            (
                "One mark spills over",
                tree(4, 6, [2] * 5 + [0] * 5),
                "With five red marks, four score 46 apiece and one scores 36.",
            ),
        ],
        515: [
            (
                "Two internal teams",
                tree(4, 4, [1] * 4 + [0] * 4),
                "Each color gives one team. There is only one such packing inside the two halves.",
            ),
            (
                "Two crossing teams",
                tree(4, 4, [1, 1, 0, 0, 1, 0, 0, 1]),
                "Each color uses two leaves on each side. There are eighteen such packings.",
            ),
        ],
        516: [
            (
                "A quadratic",
                ["bars", [1, 38, 19], ["0", "1", "2"]],
                "The columns count packings of each size for the even eight-leaf tree.",
            ),
            (
                "A linear polynomial",
                ["bars", [1, 33, 0], ["0", "1", "2"]],
                "With a three against five split no two teams cover all the leaves.",
            ),
        ],
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    big = p.parse_args().large
    scores(160 if big else 38)
    packings(116 if big else 38)
    roots(big)
