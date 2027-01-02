"""Trapped Coulomb chains. Use --large for full matrix tests and --edge for extra NumPy proposals."""
import argparse
from decimal import localcontext
from decimal import Decimal as D, getcontext
from math import sin, asin, log


def solve(A, b):
    n = len(b)
    for k in range(n):
        row = A[k]
        for i in range(k + 1, n):
            m = A[i][k] / row[k]
            for j in range(k + 1, n):
                A[i][j] -= m * row[j]
            b[i] -= m * b[k]
    for i in range(n - 1, -1, -1):
        b[i] = (b[i] - sum(A[i][j] * b[j] for j in range(i + 1, n))) / A[i][i]
    return b


def data(x):
    n = len(x)
    f = x[:]
    A = [[D(i == j) for j in range(n)] for i in range(n)]
    for j in range(n):
        for i in range(j):
            d = x[j] - x[i]
            u = 1 / (d * d)
            w = 2 * u / d
            f[i] += u
            f[j] -= u
            A[i][i] += w
            A[j][j] += w
            A[i][j] = A[j][i] = -w
    return f, A


def cert(Z, Q):
    B = Z[:]
    n = len(Z)
    assert all(a < b for a, b in zip(Z, Z[1:]))
    for j in range(n):
        for i in range(j):
            g = Q**3 // (Z[j] - Z[i]) ** 2
            B[i] += g
            B[j] -= g
    return max(map(abs, B)) + n


def chain(n, digits=70):
    with localcontext():
        return propose(n, digits)


def propose(n, digits):
    getcontext().prec = digits + 14
    Q = 10**digits
    x = [
        D(str((3 * n * log(n)) ** (1 / 3) * 2 * sin(asin((2 * i + 1) / n - 1) / 3)))
        for i in range(n)
    ]
    for _ in range(20):
        f, H = data(x)
        u = solve(H, f)
        x = [z - v for z, v in zip(x, u)]
        if max(map(abs, u)) * Q < 1:
            break
    Z = [round(z * Q) for z in x]
    R = cert(Z, Q)
    assert R < Q // 10 ** (digits - 10)
    return Z, Q, R


def dif(X):
    return [b - a for a, b in zip(X, X[1:])]


from math import hypot, isqrt

S = 10**14


def positive(A):
    # Fraction-free elimination for the leading principal minors.
    d = 1
    for k in range(len(A)):
        a = A[k][k]
        assert a > 0
        for i in range(k + 1, len(A)):
            for j in range(k + 1, len(A)):
                A[i][j] = (A[i][j] * a - A[i][k] * A[k][j]) // d
        d = a


def jacobi(A):
    # Float proposals only. Eigenvectors are stored as rows.
    n = len(A)
    U = [[float(i == j) for j in range(n)] for i in range(n)]
    for _ in range(25):
        changed = False
        for q in range(n):
            for p in range(q):
                if abs(A[p][q]) < 1e-13:
                    continue
                changed = True
                t = (A[q][q] - A[p][p]) / (2 * A[p][q])
                u = (1 if t >= 0 else -1) / (abs(t) + hypot(1, t))
                c = 1 / hypot(1, u)
                s = c * u
                A[p][p] -= u * A[p][q]
                A[q][q] += u * A[p][q]
                A[p][q] = A[q][p] = 0.0
                for i in range(n):
                    U[p][i], U[q][i] = c * U[p][i] - s * U[q][i], s * U[p][i] + c * U[q][i]
                    if i in (p, q):
                        continue
                    a = A[p][i]
                    b = A[q][i]
                    A[p][i] = A[i][p] = c * a - s * b
                    A[q][i] = A[i][q] = s * a + c * b
        if not changed:
            break
    return sorted((round(A[i][i] * S), [round(v * S) for v in U[i]]) for i in range(n))


def modes(Z, Q, R):
    n = len(Z)
    W = [[None] * n for _ in Z]
    A = [[float(i == j) for j in range(n)] for i in range(n)]
    for j in range(n):
        for i in range(j):
            z = Z[j] - Z[i]
            assert z > 2 * R
            l = 2 * S * Q**3 // (z + 2 * R) ** 3
            h = 2 * S * Q**3 // (z - 2 * R) ** 3 + 1
            W[i][j] = W[j][i] = (l, h)
            a = (l + h) / (2 * S)
            A[i][j] = A[j][i] = -a
            A[i][i] += a
            A[j][j] += a
    bounds = []
    for L, u in jacobi(A):
        e = 0
        for i in range(n):
            lo = hi = (S - L) * u[i]
            for j in range(n):
                if i == j:
                    continue
                l, h = W[i][j]
                t = u[i] - u[j]
                lo += min(t * l, t * h)
                hi += max(t * l, t * h)
            e += max(lo * lo, hi * hi)
        size = sum(t * t for t in u)
        B = isqrt(e // size) + 1
        assert size > 0 and e <= B * B * size
        bounds.append((L - B, L + B))
    assert all(x[1] < y[0] for x, y in zip(bounds, bounds[1:]))
    return bounds


def run(full):
    last = None
    for n in range(2, 61 if full else 15):
        Z, Q, R = chain(n, 85)
        G = dif(Z)
        assert min(G) > 2 * R
        for r in [0, 1]:
            k = (n - r) // 2
            positive(
                [[G[r + i + j] - (2 * R * k if i == j else 0) for j in range(k)] for i in range(k)]
            )
        if last:
            O, E = last
            assert G[0] + 2 * R < O[0] - 2 * E
            for i in range(len(O) - 1):
                assert (G[i] - 2 * R) * (O[i + 1] - 2 * E) > (G[i + 1] + 2 * R) * (O[i] + 2 * E)
        last = G, R
        if n <= (35 if full else 12):
            B = modes(Z, Q, R)
            for k in range(3, n + 1):
                assert B[k - 1][1] < S * k * (k + 1) // 2
                if k < n:
                    assert previous[k - 1][1] < B[k - 1][0]
            previous = B
            if n in (3, 4, 6, 10, 20, 35):
                print("EE-588", n, B[2][0] / S, B[2][1] / S)
        if n in (4, 5, 6, 8, 10, 12, 20, 30, 40, 50, 60):
            print(
                "EE-585/586/587",
                n,
                "edge",
                n * (G[0] / Q) ** 6,
                "gaps",
                [round(t / Q, 7) for t in G[:4]],
            )


def long_edge(n):
    """Optional NumPy proposals. Residual and final interval arithmetic use Python integers."""
    import numpy as np

    x = (3 * n * log(n)) ** (1 / 3) * 2 * np.sin(np.arcsin((2 * np.arange(n) + 1) / n - 1) / 3)
    for _ in range(16):
        d = x[:, None] - x
        np.fill_diagonal(d, np.inf)
        w = 1 / np.abs(d) ** 3
        A = np.diag(1 + 2 * w.sum(axis=1)) - 2 * w
        f = x - (np.sign(d) / d**2).sum(axis=1)
        u = np.linalg.solve(A, f)
        x -= u
        x = (x - x[::-1]) / 2
        if max(abs(u)) < 2e-14:
            break
    Q = 10**18
    Z = [round(float(z) * Q) for z in x]
    R = cert(Z, Q)
    g = Z[1] - Z[0]
    assert g > 2 * R
    L = n * (g - 2 * R) ** 6 * 10**6 // Q**6
    H = n * (g + 2 * R) ** 6 * 10**6 // Q**6 + 1
    assert H - L < 10
    print("EE-587", n, L, H, "in millionths")


def examples():
    chains = []
    for n in range(2, 13):
        Z, Q, R = chain(n, 28)
        chains.append([g / Q for g in dif(Z)])
    X, Y = chains[6:8]
    G = [round(n * g[0] ** 6, 4) for n, g in enumerate(chains, 2)]
    ratios = [round(y / x, 6) for x, y in zip(X, Y)]
    return {
        585: [
            (
                "Seven gaps",
                ["plot", [[round(x, 5) for x in X]], ["length"]],
                "Gaps between eight trapped particles are shortest in the middle.",
            ),
            (
                "Two by two",
                [
                    "bars",
                    [round(X[i] * X[i + 2] - X[i + 1] ** 2, 6) for i in range(5)],
                    list("01234"),
                ],
                "Five determinants from consecutive triples of gaps, labeled by starting index.",
            ),
        ],
        586: [
            (
                "Matching from the left",
                ["plot", [[round(t, 6) for t in G0] for G0 in (X, Y)], ["eight", "nine"]],
                "Compare corresponding gaps after adding a particle. The ninth particle creates one unmatched gap.",
            ),
            (
                "Relative shrinkage",
                ["plot", [ratios], ["new / old"]],
                "Ratios decrease from the left edge to the last matched gap.",
            ),
        ],
        587: [
            (
                "Outer gap",
                ["plot", [[round(g[0], 5) for g in chains]], ["length"]],
                "The distance between the first two particles from size two to twelve.",
            ),
            (
                "Sixth power times size",
                ["plot", [G], ["rescaled gap"]],
                "The initial value is eight. The proposed limit concerns much longer chains.",
            ),
        ],
        588: [
            (
                "Three particles",
                ["bars", [1, 3, 5.8], ["1", "2", "3"], [2]],
                "Frequency squares for translation, dilation and the remaining mode.",
            ),
            (
                "One mode across sizes",
                [
                    "plot",
                    [
                        [5.8, 5.809937, 5.817696, 5.824, 5.82927, 5.833772, 5.837683, 5.841127],
                        [6] * 8,
                    ],
                    ["third mode", "six"],
                ],
                "The third frequency square from three to ten particles.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    parser.add_argument(
        "--edge", action="store_true", help="extra endpoint tests through 1600, needs NumPy"
    )
    args = parser.parse_args()
    run(args.large)
    if args.edge:
        import os

        os.environ["OPENBLAS_NUM_THREADS"] = "1"
        for n in (100, 200, 400, 800, 1600):
            long_edge(n)
