"""EE-333–336. Floating point relaxation, not certified bounds.
Use --large for the larger squares and exhaustive two-mark runs.
"""
import argparse
import math, itertools


def solve(n, bound, tol=1e-10):
    m = 2 * n
    a = [[1.0] * (m + 1) for _ in range(m + 1)]
    for (i, j), v in bound.items():
        a[i][j] = v
    for t in range(20000):
        e = 0
        for i in range(1, m):
            for j in range(1, m):
                x, y, z, w = a[i - 1][j], a[i + 1][j], a[i][j - 1], a[i][j + 1]
                d = math.sqrt((x * y * (z + w) + z * w * (x + y)) / (x + y + z + w))
                e = max(e, abs(d / a[i][j] - 1))
                a[i][j] = d
        if e < tol:
            return a, t
    raise RuntimeError("radius iteration did not converge")


def sites(n):
    m = 2 * n
    return (
        [(0, i) for i in range(1, m)]
        + [(m, i) for i in range(1, m)]
        + [(i, 0) for i in range(1, m)]
        + [(i, m) for i in range(1, m)]
    )


def linear(n, mark):
    m = 2 * n
    a = [[float((i, j) == mark) for j in range(m + 1)] for i in range(m + 1)]
    for t in range(10000):
        e = 0
        for i in range(1, m):
            for j in range(1, m):
                d = (a[i - 1][j] + a[i + 1][j] + a[i][j - 1] + a[i][j + 1]) / 4
                e = max(e, abs(d - a[i][j]))
                a[i][j] = d
        if e < 1e-13:
            return a

    raise RuntimeError("averaging did not converge")


def pair(n, T):
    def at(p):
        a, _ = solve(n, dict.fromkeys(p, T), 1e-11)
        return a[n][n]

    u = at(((0, n), (n, 0)))
    v = at(((0, n), (0, n + 1)))
    best = max(at(p) for p in itertools.combinations(sites(n), 2))
    print("333", n, T, u, v, best, "difference", best - max(u, v))
    assert abs(best - max(u, v)) < 1e-7


def wall(n):
    a, _ = solve(n, {(0, j): 1e24 for j in range(1, 2 * n)}, 1e-12)
    return a[n][n]


def ratio(n):
    a, _ = solve(n, {(0, n): 1e30}, 1e-12)
    h = linear(n, (0, n))

    def test(i, j):
        return math.log(a[i][j]) / h[i][j]

    bulk = [
        test(i, j) for i in range(n // 2, 3 * n // 2 + 1) for j in range(n // 2, 3 * n // 2 + 1)
    ]
    print("335", n, test(n, n), test(n // 2, n), test(n, n // 2), "min, max", min(bulk), max(bulk))


def exponent(n, i, j):
    return 0 if j == 2 * n - 1 else 4 * n - 2 - i - j


def notch(n, e):
    T = 10.0**e
    m = 2 * n
    missing = (0, m - 1)
    hot = {p: T for p in sites(n) if (p[0] == 0 or p[1] == 0) and p != missing}
    a, _ = solve(n, hot, 1e-11)
    errors = []

    def label(i, j):
        if min(i, j) == 0 or max(i, j) == m:
            return (4 * n - 3) if (i, j) in hot else 0
        return exponent(n, i, j)

    for i in range(1, m):
        for j in range(1, m):
            v = sorted(label(x, y) for x, y in ((i - 1, j), (i + 1, j), (i, j - 1), (i, j + 1)))
            assert v[1] + v[2] == 2 * label(i, j)
            errors.append(abs(math.log(a[i][j]) / math.log(T) - label(i, j) / (4 * n - 3)))
    print("336", n, e, "center", math.log(a[n][n]) / math.log(T), "max error", max(errors))


def diagram(n, hot):
    m = 2 * n
    return [
        "grid",
        [
            "".join(
                "-"
                if (i, j) in hot
                else "+"
                if i == j == n
                else "*"
                if i in (0, m) or j in (0, m)
                else "."
                for j in range(m + 1)
            )
            for i in range(m + 1)
        ],
    ]


def examples():
    return {
        333: [
            (
                "Two sides",
                diagram(3, [(0, 3), (3, 0)]),
                "With T = 16 at the red marks, the central radius is about 1.38245.",
            ),
            (
                "One side",
                diagram(3, [(0, 3), (0, 4)]),
                "At very high contrast the neighboring marks give the larger center.",
            ),
        ],
        334: [
            (
                "Top side",
                diagram(3, [(0, j) for j in range(7)]),
                "Enlarge all radii above the square, leaving the other sides at one.",
            ),
            (
                "Center radius",
                [
                    "bars",
                    [1.7321, 2.2947, 4.2383, 14.9279, 28.1197, 38.6076, 53.0156],
                    ["1", "2", "4", "8", "10", "11", "12"],
                ],
                "Numerical values at a contrast of ten to the power 24, by n.",
            ),
        ],
        335: [
            (
                "One point source",
                diagram(4, [(0, 4)]),
                "The reference averages use one at the marked site and zero elsewhere on the rim.",
            ),
            (
                "Ratio at the center",
                ["plot", [[2.45710, 2.48431, 2.48960, 2.49234]], ["n = 4, 8, 12, 20"]],
                "Divide the logarithm of the radius by the discrete harmonic response.",
            ),
        ],
        336: [
            (
                "One notch",
                diagram(3, [p for p in sites(3) if 0 in p and p != (0, 5)]),
                "The rightmost noncorner top radius stays at one. Corner values do not enter the equations.",
            ),
            (
                "Proposed powers",
                [
                    "ribbon",
                    ["".join(str(exponent(3, i, j)) for j in range(1, 6)) for i in range(1, 6)],
                ],
                "Divide these entries by nine for the predicted exponents of growth.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    large = parser.parse_args().large
    for n in range(2, 5 if large else 3):
        for T in (2, 16, 1e12):
            pair(n, T)
    prev = 1
    for n in range(1, 13 if large else 6):
        r = wall(n)
        print("334", n, r, r / prev)
        prev = r
    for n in [4, 8, 12, 16, 20] if large else [4, 6]:
        ratio(n)
    for n in range(2, 7 if large else 4):
        for e in (8, 16, 32, 64):
            notch(n, e)
