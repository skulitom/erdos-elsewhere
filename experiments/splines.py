"""Natural cubic splines. Integer checks except for the optional root display and EE-528 iteration."""
import argparse
from random import Random
from fractions import Fraction as F
from itertools import product
from math import prod, factorial


def rows(h, real=False):
    # D and E are the leading and trailing tridiagonal determinants.
    # The cofactor row at an endpoint is zero by the natural conditions.
    n = len(h)
    D = [1]
    E = [0] * (n + 1)
    E[n] = 1
    for i in range(1, n):
        D.append(2 * (h[i - 1] + h[i]) * D[-1] - (h[i - 1] ** 2 * D[i - 2] if i >= 2 else 0))
    for i in range(n - 1, 0, -1):
        E[i] = 2 * (h[i - 1] + h[i]) * E[i + 1] - (h[i] ** 2 * E[i + 2] if i + 2 <= n else 0)
    Q = prod(h)
    det = D[-1]

    def without(a):
        return Q / a if real else Q // a

    def co(i):
        w = [0] * (n + 1)
        if i == 0 or i == n:
            return w
        a = 1
        for j in range(i, n):
            w[j] = D[i - 1] * a * E[j + 1]
            a *= -h[j]
        a = 1
        for j in range(i, 0, -1):
            w[j] = D[j - 1] * a * E[i + 1]
            a *= -h[j - 1]
        return w

    def row(i, kind="mid"):
        y = [0] * (n + 1)
        j = min(i, n - 1)
        H = h[j]
        a = co(j)
        b = co(j + 1)
        if kind == "mid":
            y[j] = y[j + 1] = 4 * det * Q
            w = [-3 * H**2 * (x + z) for x, z in zip(a, b)]
        else:
            y[j] = -det * (without(H))
            y[j + 1] = -y[j]
            w = [-H * (2 * x + z) if i < n else H * (x + 2 * z) for x, z in zip(a, b)]
        for k in range(1, n):
            u = w[k] * (without(h[k - 1]))
            v = w[k] * (without(h[k]))
            y[k - 1] += u
            y[k] -= u + v
            y[k + 1] += v
        return y, (8 if kind == "mid" else 1) * Q * det

    return row


def coeff(y):
    # Coefficients times d! via the forward-difference formula on x=0,1,...,d.
    d = len(y) - 1
    f = factorial(d)
    a = [0] * (d + 1)
    b = [1]
    for k in range(d + 1):
        c = y[0] * (f // factorial(k))
        for i, v in enumerate(b):
            a[i] += c * v
        y = [v - u for u, v in zip(y, y[1:])]
        b = [x - k * z for x, z in zip([0] + b, b + [0])]
    return a


def polys(n, j):
    U = []
    V = []
    for R in range(1, 18):
        h = [1] * n
        h[j] = R
        w, d = rows(h)(j)
        U.append(sum(z * z for z in w))
        V.append(d * d)
    return U, V


def difference(P, Q):
    return coeff([a * d - b * c for a, b, c, d in zip(*P, *Q)])


def switch(n):
    cen = (n - 1) // 2
    P = polys(n, cen)
    Q = polys(n, 0)
    A = difference(P, Q)
    sign = [1 if a > 0 else -1 for a in A if a]
    assert sign == sorted(sign, reverse=True) and set(sign) == {1, -1}, (n, A)
    assert sum(A) > 0 and sum(t * 4**i for i, t in enumerate(A)) < 0
    for j in range(1, cen):
        B = difference(P, polys(n, j))
        assert all(t >= 0 for t in B), (n, j, B)
    return A


def check_mesh(n, alphabet):
    bound = {}
    db = {}

    def absnorm(row):
        c, d = row
        return F(sum(abs(x) for x in c), d)

    for h in product(alphabet, repeat=n):
        if h > h[::-1]:
            continue
        M = max(h)
        u = tuple(sorted(h))
        if M not in bound:
            j = (n - 1) // 2
            H = [1] * n
            H[j] = M
            bound[M] = absnorm(rows(H)(j))
        if u not in db:
            db[u] = absnorm(rows(u)(0, "d"))
        R = rows(h)
        if n >= 4:
            assert max(absnorm(R(i)) for i in range(n)) <= bound[M], (n, h, "Mid")
        assert max(absnorm(R(i, "d")) for i in range(n + 1)) <= db[u], (n, h, "D")
    print(n, alphabet)


def heights(h):
    R = rows(h, True)
    return [sum(map(abs, c)) / d for c, d in [R(i) for i in range(len(h))]]


def equalize(n, trials):
    rng = Random(n)
    h = [1.0] * n
    for k in range(6000):
        y = heights(h)
        if max(y) - min(y) < 1e-11:
            break
        h = [a * (y[0] / b) ** 0.45 for a, b in zip(h, y)]
    assert k < 5999
    for j in range(trials + 2 * n):
        if j < 2 * n:
            u = h[:]
            u[j // 2] *= 1.002 if j % 2 else 0.998
        else:
            u = [a * rng.uniform(0.85, 1.15) for a in h]
        assert max(heights(u)) > max(y) - 2e-10
    if n in (4, 5, 9, 16, 20):
        print(n, k, max(y), h[n // 2])


def crossover(A):
    # Only the display is rounded. Use dyadic bisection in R-1.
    l, r = F(1), F(4)
    for _ in range(30):
        z = (l + r) / 2
        if sum(t * z**i for i, t in enumerate(A)) > 0:
            l = z
        else:
            r = z
    return float(1 + (l + r) / 2)


def examples():
    # Sample the actual piecewise cubics of the EE-525 witness.
    H = [1, 1, 2, 1, 1]
    Y = [1, -1, 1, 1, -1, 1]
    P = [x / 31 for x in [0, 34, -12, -12, 34, 0]]
    out = []
    for j, h in enumerate(H):
        for i in range(12 * h):
            t = i / (12 * h)
            u = 1 - t
            out.append(
                round(
                    u * Y[j]
                    + t * Y[j + 1]
                    + h * h * ((u**3 - u) * P[j] + (t**3 - t) * P[j + 1]),
                    6,
                )
            )
    out.append(Y[-1])

    def noise(n, k):
        V = []
        for r in range(4, 25):
            h = [4] * n
            h[k] = r
            c, d = rows(h)(k)
            V.append(round(sum(t * t for t in c) / d**2, 7))
        return V

    return {
        525: [
            (
                "Six readings",
                [
                    "path",
                    [[0, 1], [1, -1], [2, 1], [4, 1], [5, -1], [6, 1]],
                    ["1", "−1", "1", "1", "−1", "1"],
                ],
                "All readings have magnitude one. The middle gap is twice as long as each other gap.",
            ),
            (
                "Fit the natural cubic",
                ["plot", [out], ["spline"]],
                "The middle value rises above two, reaching 67/31 halfway across the wide gap.",
            ),
        ],
        526: [
            (
                "Five gaps",
                ["plot", [noise(5, 2), noise(5, 0)], ["center", "end"]],
                "Variance as the gap grows from one to six units. The end takes the lead near 2.441.",
            ),
            (
                "Nine gaps",
                ["plot", [noise(9, 4), noise(9, 0)], ["center", "end"]],
                "The same comparison now crosses near 4.751.",
            ),
        ],
        527: [
            (
                "Increasing gaps",
                ["bars", [round(x / 336, 4) for x in [-396, 432, -40, 4]], list("0123")],
                "Weights of the four readings in the first derivative for gaps 1, 2, 3. The absolute sum is about 2.595.",
            ),
            (
                "Permute the last two",
                ["bars", [round(x / 426, 4) for x in [-486, 512, -35, 9]], list("0123")],
                "With gaps 1, 3, 2 the sum falls below 2.45.",
            ),
        ],
        528: [
            (
                "Uniform spacing",
                ["plot", [[299 / 224, 311 / 224, 311 / 224, 299 / 224]], ["worst midpoint"]],
                "Compare the risk in each successive gap. The middle two are the largest.",
            ),
            (
                "Adjust the middle gaps",
                [
                    "plot",
                    [
                        [299 / 224, 311 / 224, 311 / 224, 299 / 224],
                        [24371 / 17784, 32761 / 23940, 32761 / 23940, 24371 / 17784],
                    ],
                    ["uniform", "adjusted"],
                ],
                "Shorten both interior gaps to 13/14. The largest value falls below 1.371.",
            ),
        ],
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    big = p.parse_args().large
    for n in range(2, 9 if big else 6):
        check_mesh(n, [1, 2, 4, 8])
    for n in range(5, 51 if big else 12):
        z = switch(n)
        if n in (5, 9, 50):
            print("EE-526", n, crossover(z))
    for n in range(2, 21 if big else 9):
        equalize(n, 100 if big else 25)
