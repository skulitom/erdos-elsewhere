"""Sylvester's problem on rectangular grids. Exact ratios, Pick counts and divisor sums."""
import argparse
from fractions import Fraction as F
from math import comb, gcd, log, pi
from itertools import combinations, product


def box(w, h):
    d = gcd(w, h)
    if not w or not h:
        return 0, d - 1, comb(d - 1, 2)
    R = (h * h * (w - 1) * (2 * w - 1) - 3 * w * h * (w - 1) + w * w - d * d) // 6
    A = w * h * (4 * w + 4 * h - 4 + 3 * (w - 1) * (h - 1)) + 2 * R
    return A, 2 * (d - 1), 2 * comb(d - 1, 2)


def solve(m, n, A, T, Q):
    N = m * n
    D = comb(N, 4)
    good = D - (N - 3) * T + 3 * Q
    C = D + (comb(N, 3) - A - (N - 2) * T) // 2 + Q
    return C, good, D


def scan(H, W):
    # Two running sums in each coordinate.
    U = [[0] * 3 for _ in range(W)]
    V = [[0] * 3 for _ in range(W)]
    for i in range(H):
        a = [0] * 3
        b = [0] * 3
        for j in range(W):
            z = box(i, j) if i or j else (0, 0, 0)
            for k in range(3):
                a[k] += z[k]
                b[k] += a[k]
                U[j][k] += b[k]
                V[j][k] += U[j][k]
            if min(i, j) > 0:
                yield i + 1, j + 1, solve(i + 1, j + 1, *V[j])


def area(p, q, r):
    return (q[0] - p[0]) * (r[1] - p[1]) - (q[1] - p[1]) * (r[0] - p[0])


def direct(m, n):
    c = g = d = 0
    for t in combinations(product(range(m), range(n)), 4):
        d += 1
        A = [(-1) ** i * area(*(t[:i] + t[i + 1 :])) for i in range(4)]
        if 0 in A:
            continue
        g += 1
        c += sum(x < 0 for x in A) == 2
    return c, g, d


def totients(N):
    a = list(range(N + 1))
    b = [k * k for k in a]
    for p in range(2, N + 1):
        if a[p] != p:
            continue
        for i in range(p, N + 1, p):
            a[i] -= a[i] // p
            b[i] -= b[i] // (p * p)
    return a, b


def L(n, d):
    q = (n - 1) // d
    return n + q * (2 * n - d * (q + 1))


def divisors(m, n, a, b):
    N = m * n
    g = h = 0
    for d in range(1, max(m, n)):
        pairs = (L(m, d) * L(n, d) - N) // 2
        g += a[d] * pairs
        h += b[d] * pairs
    x = m * m * (m * m - 1) // 12
    y = n * n * (n * n - 1) // 12
    A = (22 * x * y + n * n * x + m * m * y - h) // 6
    return solve(m, n, A, g - comb(N, 2), (h - 3 * g + 2 * comb(N, 2)) // 2)


def diff(n, M, U):
    c, g, d = M
    C, G, D = U
    return n**4 * (F(C, D) - F(c, d)), n**4 * (
        F(2 * C + D - G, 2 * D) - F(2 * c + d - g, 2 * d)
    )


def residual(n, raw, a):
    s = sum(F(a[i], i) for i in range(1, n + 1) if n % i == 0)
    return float(raw + 12 * s) - 36 / pi**2 * log(n)


def check(H, W, a, b):
    prev = {}
    diag = {}
    for m, n, R in scan(H, W):
        c, g, d = R
        assert 0 < c <= g <= d
        if m <= 6 and n <= 6:
            assert direct(m, n) == R
        if m <= 28 and n <= 28:
            assert divisors(m, n, a, b) == R
        if n > 2:
            x, y, z = prev[m]
            if m >= 4:
                assert c * z > x * d, (m, n)
            if m >= 3:
                assert c * y < x * g, (m, n)
        if m == n:
            diag[m] = R
        if n == m + 2 and m + 1 <= H:
            diag[-(m + 1)] = R
        prev[m] = R
    print("EE-561/562 tested through", H, W)
    first = []
    for n in range(3, min(H, W - 1) + 1):
        raw, half = diff(n, diag[n], diag[-n])
        assert 0 < half < 1
        if raw > 0 and len(first) < 32:
            first.append(n)
    print("EE-563 first reversals", first)
    return diag


def run(full):
    N = 100001 if full else 351
    a, b = totients(N)
    H = 800 if full else 32
    T = check(H, H + 1, a, b)
    if full:
        check(6, 100000, a, b)
    print("EE-563/564 n, scaled change, corrected value, half-credit change")
    for n in (
        [3, 7, 23, 121, 200, 701, 720, 2000, 2310, 10000, 65536, 99991, 100000]
        if full
        else [3, 7, 23, 121, 200]
    ):
        R = divisors(n, n, a, b)
        U = divisors(n - 1, n + 1, a, b)
        if n <= H:
            assert (R, U) == (T[n], T[-n])
        raw, half = diff(n, R, U)
        assert 0 < half < 1
        print(n, round(float(raw), 5), round(residual(n, raw, a), 6), round(float(half), 7))


def examples():
    a, b = totients(180)

    def probs(m):
        A = [divisors(m, n, a, b) for n in range(2, 16)]
        return [x / z for x, y, z in A], [x / y for x, y, z in A]

    def pair(n):
        return diff(n, divisors(n, n, a, b), divisors(n - 1, n + 1, a, b))

    D = [pair(n) for n in range(3, 161)]

    def region(n, P):
        return ["grid", ["".join("O" if (x, y) in P else "o" for x in range(n)) for y in range(3)]]

    return {
        561: [
            (
                "Three rows",
                ["plot", [[*probs(3)[0]]], ["strict convexity"]],
                "Widths 2 through 15. The small rise from three to four columns reverses on the next step.",
            ),
            (
                "Four rows",
                ["plot", [[*probs(4)[0]]], ["strict convexity"]],
                "Widths 2 through 15 with a fourth row. Here every additional column raises the probability.",
            ),
        ],
        562: [
            (
                "An excluded sample",
                region(4, {(0, 0), (1, 1), (2, 2), (3, 0)}),
                "Three of the four gold pegs lie on a diagonal. Redraw the sample.",
            ),
            (
                "Four corners",
                region(4, {(0, 0), (1, 2), (2, 2), (3, 0)}),
                "This draw survives the condition and its four points form a convex quadrilateral.",
            ),
        ],
        563: [
            (
                "Nearest rectangle",
                ["plot", [[float(x) for x, y in D], [0] * len(D)], ["scaled change", "zero"]],
                "Sides 3 through 160. The rectangle sometimes beats the square.",
            ),
            (
                "Divisor correction",
                ["plot", [[residual(n, x, a) for n, (x, y) in enumerate(D, 3)]], ["corrected"]],
                "The same sides after correcting for the logarithmic and divisor terms.",
            ),
        ],
        564: [
            (
                "Half credit",
                ["plot", [[float(y) for x, y in D[:18]], [1] * 18], ["scaled gain", "one"]],
                "Compare the rectangle to the square at sides 3 to 20.",
            ),
            (
                "Farther out",
                [
                    "plot",
                    [[float(y) for x, y in D[18:]], [1] * (len(D) - 18)],
                    ["scaled gain", "one"],
                ],
                "At sides 21 to 160 the gains still fluctuate just below one.",
            ),
        ],
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    run(p.parse_args().large)
