"""King-move variance. Run --large for the longer transfers and matrix certificates."""
import argparse
from fractions import Fraction as F
from itertools import product
from functools import lru_cache


def rows(n, w):
    @lru_cache(None)
    def nextRows(A):
        def rec(y):
            j = len(y)
            if j == n:
                yield y
                return
            a = A[j]
            z = max(a, y[-1] if y else 0)
            # each position is at most one step higher than the earlier row w (or fewer) up and w to the left
            for b in range(z, A[max(j - w, 0)] + 2):
                yield from rec(y + (b,))

        return [(p, sum(p), sum(t * t for t in p)) for p in rec(())]

    R = []
    for B in product([0, 1], repeat=n - 1):
        t = [0]
        for x in B:
            t.append(t[-1] + x)
        if all(t[i] - t[max(i - w, 0)] <= 1 for i in range(n)):
            R.append(tuple(t))
    D = {((x,), sum(x)): (sum(t * t for t in x),) for x in R}
    for k in range(1, n):
        E = {}
        for (U, a), scores in D.items():
            for y, c, e in nextRows(U[0]):
                if w > 1 and any(q > p for q, p in zip(U[-1], y)):
                    continue
                key = ((U + (y,))[-w:], a + c)
                old = E.get(key, ())
                if len(old) == 2 and scores[0] + e <= old[1]:
                    continue
                E[key] = tuple(sorted(set(old).union(z + e for z in scores), reverse=True)[:2])
        D = E
    V = sorted({n * n * b - a * a for (U, a), scores in D.items() for b in scores}, reverse=True)
    return V[:2]


def cube(n):
    # A slice of a sorted height function, written a row at a time.
    @lru_cache(None)
    def slices(A):
        R = []

        def add(L):
            j = len(L)
            if j == n * n:
                R.append((tuple(L), sum(L), sum(t * t for t in L)))
                return
            y, x = divmod(j, n)
            lo = max(A[j] if A else 0, L[j - 1] if x else 0, L[j - n] if y else 0)
            h = max(0, y - 1) * n + max(0, x - 1)
            top = A[h] + 1 if A else L[h] + 1 if j else 0
            for z in range(lo, top + 1):
                add(L + [z])

        add([])
        return R

    S = {(L, a): b for L, a, b in slices(())}
    for j in range(n - 1):
        T = {}
        for (A, a), b in S.items():
            for L, x, y in slices(A):
                t = (L, a + x)
                if T.get(t, -1) < b + y:
                    T[t] = b + y
        S = T
    return len(S), max(n**3 * b - a * a for (L, a), b in S.items())


def axial(n, i, j):
    """Rightward edge from column i in row j. Units are 1/(8 n^2)."""
    if i < 0 or i >= n - 1:
        return 0
    if n % 2 == 0:
        return 0 if i % 2 else 2 * n * n
    return 2 * (n - 1 if j % 2 else n + 1) * (n - 1 - i if i % 2 == 0 else i + 1)


def diag(n, i, j):
    t = 0
    for a in range(min(i, j) + 1):
        x = i - a
        y = j - a
        z = axial(n, x - 1, y) - axial(n, x, y) + axial(n, y - 1, x) - axial(n, y, x)
        t += 4 * n * n * (n - 1 - x - y) + z // 2
    return t


def certify(n):
    N = n * n
    D = 8 * N
    A = [[8 - D * (i == j) for i in range(N)] for j in range(N)]
    total = 0

    def add(i, j, w):
        nonlocal total
        assert w >= 0
        A[i][i] += w
        A[j][j] += w
        A[i][j] -= w
        A[j][i] -= w
        total += w

    for y in range(n):
        for x in range(n):
            i = x + n * y
            if x < n - 1:
                add(i, i + 1, axial(n, x, y))
            if y < n - 1:
                add(i, i + n, axial(n, y, x))
            if x < n - 1 and y < n - 1:
                add(i, i + 1 + n, diag(n, x, y))
                add(i + n, i + 1, diag(n, x, n - 2 - y))
    assert F(total, D * N) == F(N - 1, 12) + F(N * N - n % 2, 8 * N * N)
    d = 1
    r = 0
    for k in range(N):
        p = A[k][k]
        assert p >= 0, (n, k, p)
        if not p:
            assert not any(A[k][k + 1 :])
            continue
        for i in range(k + 1, N):
            for j in range(i, N):
                A[i][j] = A[j][i] = (p * A[i][j] - A[i][k] * A[k][j]) // d
        d = p
        r += 1
    return N - r


def run(full):
    for n in range(2, 10 if full else 7):
        a, b = rows(n, 1)
        assert 12 * a == n**4 * (n * n - 1) and a - b == n**2 * (n - 2) + 1
        x, y = rows(n, 2)
        V = [min(i, n - i) for i in range(n)]
        t = n * n * (n * sum(z * z for z in V) - sum(V) ** 2)
        assert x == (20 if n == 3 else t)
        print("EE-593/594/595", n, "square", a, b, "torus", x, "tent", t)
    for n in range(2, 5 if full else 4):
        count, z = cube(n)
        assert 12 * z == n**6 * (n**2 - 1)
        print("EE-593", n, "3D", z, "states", count)
    for n in range(2, 16 if full else 8):
        nullity = certify(n)
        assert nullity == 4
        print("EE-596", n, "dual nullity", nullity)


def examples():
    return {
        593: [
            (
                "One coordinate",
                ["grid", ["01234"] * 5],
                "The horizontal ramp has variance two. Every king move changes the label by at most one.",
            ),
            (
                "Distance to the corner",
                ["grid", ["".join(str(max(x, y)) for x in range(5)) for y in range(5)]],
                "The same range can have less variance when large values occur more often.",
            ),
        ],
        594: [
            (
                "Largest score",
                ["grid", ["0123"] * 4],
                "For side four, multiply the variance by 256. The ramp scores 320.",
            ),
            (
                "One lower corner",
                ["grid", ["0122"] + ["0123"] * 3],
                "The score falls to 287, the second distinct score.",
            ),
        ],
        595: [
            (
                "The wrapped tent",
                ["grid", ["0123321"] * 7],
                "The two side edges are neighbors. The distance to column zero works across the seam.",
            ),
            (
                "Three by three",
                ["grid", ["110", "110", "000"]],
                "At side three every two cells are neighbors. Four ones beat a tent.",
            ),
        ],
        596: [
            (
                "Two heights",
                [
                    "grid",
                    ["".join("+" if (i + j) % 2 else "-" for i in range(6)) for j in range(6)],
                ],
                "The two colors are lifted apart by a distance of one over the square root of two.",
            ),
            (
                "A gain in space",
                [
                    "plot",
                    [
                        [round((n * n - 1) / 12, 4) for n in range(2, 8)],
                        [
                            round((n * n - 1) / 12 + (1 - (n % 2) / n**4) / 8, 4)
                            for n in range(2, 8)
                        ],
                    ],
                    ["ramp", "lifted grid"],
                ],
                "Total variance at sides two through seven. The extra height contributes exactly one eighth for even sizes.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    run(parser.parse_args().large)
