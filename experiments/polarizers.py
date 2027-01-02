"""Polarizers. Numerical lower bounds, local search and independent checks on small stacks."""
import argparse
from itertools import combinations, combinations_with_replacement
from math import pi, cos, sin, prod, comb, inf
from itertools import accumulate

D = pi / 2


def C(x):
    return cos(D * x) ** 2


def burst(g, k):
    return min(
        prod(map(C, g[:i] + [sum(g[i : i + k])] + g[i + k :])) for i in range(len(g) - k + 1)
    )


def periodic(n, k):
    s = n % k
    if not s:
        return [1 / n] * n
    h = s * (n // k + 1)

    def design(a):
        b = (1 - h * a) / (n - h)
        return [a if i % k < s else b for i in range(n)]

    lo, hi = 1 / n, 1 / h
    for _ in range(70):
        l = (2 * lo + hi) / 3
        r = (lo + 2 * hi) / 3
        if burst(design(l), k) < burst(design(r), k):
            lo = l
        else:
            hi = r
    return design((lo + hi) / 2)


def mesh(n, k, steps):
    def words():
        for v in combinations_with_replacement(range(steps + 1), n - 1):
            yield [(b - a) / steps for a, b in zip((0,) + v, v + (steps,))]

    return max(burst(g, k) for g in words())


def zone_mass():
    a, b = 0.2, 1 / 3
    for _ in range(60):
        x = (a + b) / 2
        if C(x) ** 2 > C((1 - x) / 2):
            a = x
        else:
            b = x
    return a


def worst(g, r):
    """Min product on a prefix, indexed by boundaries lost so far."""
    n = len(g)
    G = list(accumulate(g, initial=0))
    factor = [[C(G[j] - G[i]) for i in range(j)] for j in range(n + 1)]
    t = [[inf] * (r + 1) for _ in range(n + 1)]
    t[0][0] = 1
    for j in range(1, n + 1):
        for loss in range(min(j - 1, r) + 1):
            t[j][loss] = min(t[j - k - 1][loss - k] * factor[j][j - k - 1] for k in range(loss + 1))
    return t[n][r]


def zones(m):
    a = zone_mass()
    b = (1 - 3 * a) / 2
    return [t / m for t in [a, b, a, b, a] for _ in range(m)]


def pair_value(x, y):
    return C(x) * C(y - x) * C(1 - y)


def average(g):
    return sum(pair_value(x, y) for x, y in combinations(g, 2)) / comb(len(g), 2)


def pair_angles(m):
    """Local gradient iteration from a symmetric starting configuration."""
    x = [0.25 + 0.5 * (i + 0.5) / m for i in range(m)]
    for _ in range(400):
        grad = [0.0] * m
        for i, j in combinations(range(m), 2):
            a, b, c = x[i], x[j] - x[i], 1 - x[j]
            grad[i] += D * C(c) * (C(a) * sin(pi * b) - C(b) * sin(pi * a))
            grad[j] += D * C(a) * (C(b) * sin(pi * c) - C(c) * sin(pi * b))
        if max(map(abs, grad)) < 1e-11 * m:
            break
        x = [a + 0.2 * b / m for a, b in zip(x, grad)]
        assert sorted(x) == x and 0 <= x[0] <= x[-1] <= 1
    assert max(map(abs, grad)) < 1e-9 * m
    return x


def coin(g):
    """End the first block at j, with the last boundary compulsory."""
    n = len(g)
    a = [0.0] * n + [1.0]
    for i in range(n - 1, -1, -1):
        angle = 0.0
        for j in range(i + 1, n + 1):
            angle += g[j - 1]
            a[i] += C(angle) * a[j] * 2.0 ** (-(j - i - (j == n)))
    return a[0]


def test_all(g):
    n = len(g)
    total = 0.0
    for r in range(n):

        def light(keep):
            return prod(C(sum(g[i:j])) for i, j in zip((0,) + keep, keep + (n,)))

        vals = [light(k) for k in combinations(range(1, n), n - 1 - r)]
        total += sum(vals)
        assert abs(min(vals) - worst(g, r)) < 1e-12
    assert abs(total / 2 ** (n - 1) - coin(g)) < 1e-12


def correction(n, end=True):
    g = [t / (n + 2) for t in [2] + [1] * (n - 2) + [2]] if end else [1 / n] * n
    return n * n * (coin(g) - 1 + 3 * D**2 / n)


def examples():
    def bars(vals, labels, mark=()):
        return ["bars", [round(v, 4) for v in vals], list(labels), list(mark)]

    p = periodic(7, 3)
    a = zone_mass()
    ns = [10, 20, 40, 80]
    return {
        409: [
            (
                "Seven equal gaps",
                bars([1 / 7] * 7, "1234567", [0, 1, 2]),
                "Merging the first three leaves about 0.499 of the light.",
            ),
            (
                "Move the window",
                bars(p, "1234567", [2, 3, 4]),
                "Every triple contains one long turn. The guarantee rises to 0.510.",
            ),
        ],
        410: [
            (
                "Attack two neighbors",
                bars([a, (1 - 3 * a) / 2] * 2 + [a], "ABCDE", [0, 1]),
                "Each bar represents m gaps. One burst can consume A and B.",
            ),
            (
                "Split the losses",
                bars([a, (1 - 3 * a) / 2] * 2 + [a], "ABCDE", [0, 4]),
                "Two shorter bursts can consume A and E with one loss left over.",
            ),
            (
                "Worst light",
                bars(
                    [worst(zones(m), 2 * m - 1) for m in [2, 4, 8, 16]] + [C(a) ** 2],
                    ["2", "4", "8", "16", "lim"],
                    [4],
                ),
                "Trial guarantees by zone length m and the proposed limit.",
            ),
        ],
        411: [
            (
                f"{m} sheets",
                bars(pair_angles(m), [str(i + 1) for i in range(m)], range(0, m, 2)),
                "Heights are candidate orientations in quarter turns. Compare adjacent frames.",
            )
            for m in [3, 4, 5]
        ],
        412: [
            (
                "Double the ends",
                bars([0.2] + [0.1] * 6 + [0.2], "12345678", [0, 7]),
                "Eight gaps with total turn one. Each internal boundary survives with probability one half.",
            ),
            (
                "Scaled correction",
                [
                    "plot",
                    [[round(correction(n, f), 3) for n in ns] for f in [True, False]],
                    ["ends", "equal"],
                ],
                "Four samples at 10, 20, 40 and 80 gaps. The target for the upper trial is 42.201.",
            ),
        ],
    }


def main(large):
    for n, k in [(5, 2), (6, 3), (7, 3), (8, 3), (11, 4)]:
        p = periodic(n, k)
        print("burst", n, k, [round(z, 6) for z in p], burst([1 / n] * n, k), burst(p, k))
        if n <= 7:
            grid = mesh(n, k, 14 if large else 9)
            print("mesh", grid)
            assert grid <= burst(p, k) + 1e-12
        if n <= 8:
            test_all(p)
    a = zone_mass()
    print("zone mass", a, "target", C(a) ** 2)
    for m in [1, 2, 4, 8, 16, 32, 64] if large else [1, 2, 4, 8, 16]:
        print("zones", m, worst(zones(m), 2 * m - 1))
    old = []
    for m in range(2, 33 if large else 13):
        x = pair_angles(m)
        assert all(x[i] < t < x[i + 1] for i, t in enumerate(old))
        print("pair", m, average(x), [round(y, 6) for y in x])
        old = x
    print("correction target", 6 * D**2 + 9 * D**4 / 2)
    for n in [10, 20, 40, 80, 160, 320, 640, 1280] if large else [10, 20, 40, 80, 160]:
        print("coin", n, correction(n, False), correction(n))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    main(parser.parse_args().large)
