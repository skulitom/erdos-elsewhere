"""Integer Bernstein coefficients for even powers. Use --large for the longer runs."""
import argparse
from bisect import insort
from math import comb, isqrt, sqrt
from fractions import Fraction as F


def vals(n, k):
    a = comb(n, k)
    b = a * (n - 2 * k) // n
    L = [a, b]
    for i in range(1, n // 2):
        c = ((n - 2 * k) * b - i * a) // (n - i)
        L.append(c)
        a, b = b, c
    return L


def wells(A):
    y = min(A)
    return [i for i, x in enumerate(A) if x == y]


def poly(n, k, i):
    return sum((-1) ** j * comb(i, j) * comb(n - i, k - j) for j in range(k + 1))


def p(n):
    a = isqrt(3 * n - 4)
    if (a + n) % 2:
        a -= 1
    return min([(abs(x * x - 3 * n + 4), -x) for x in [a, a + 2]])


def exact(n):
    u, x = p(n)
    # T = (18 - (n^3 B - 6n))/12
    a = 6 * n * n - 18 * n + 16 - u * u
    b = n * (n - 1) * (n - 2) * (n - 3)
    return (6 * n + 18) * b - n**3 * a, 12 * b


def quartic(N):
    A = []
    P = 0
    for n in range(4, N + 1):
        a, b = exact(n)
        t = F(max(0, min(b, a)), b)
        insort(A, t)
        if a <= 0:
            P += 1
        # Both sides of each sorted jump, without floating-point square roots.
        L = n - 3
        for i, t in enumerate(A, 1):
            x = t.numerator * L**2
            assert i <= P or (i - P) ** 2 * t.denominator <= x
            assert x <= (i - 1 + P) ** 2 * t.denominator
    print("EE-573", N, "count at zero", P)


def sext(n):
    a = 15 * n - 40
    b = 45 * n * n - 210 * n + 184
    t = isqrt((a + isqrt(a * a - 3 * b)) // 3)
    if (t + n) % 2:
        t -= 1

    def value(x):
        z = x * x
        return (z * z - a * z + b) * z

    return min((value(x), -x) for x in [n % 2, t, t + 2] if x <= n)


def directions(N):
    u, v = -p(6)[1], -sext(6)[1]
    y = 0
    mx = (0, 0)
    for n in range(6, N + 1):
        a, b = -p(n + 1)[1], -sext(n + 1)[1]
        y += 1 if (a - u) * (b - v) > 0 else -1
        assert y * y <= 9 * n
        if y * y * max(1, mx[1]) > mx[0] ** 2 * n:
            mx = (y, n)
        u, v = a, b
    print("EE-574", N, "score", y, "record", mx)


def run(full):
    for n in range(6, 251 if full else 45):
        for k, f in [(4, p), (6, sext)]:
            A = vals(n, k)
            if n <= 35:
                assert all(y == poly(n, k, i) for i, y in enumerate(A))
            assert n - 2 * wells(A)[0] == -f(n)[1]
        a, b = exact(n)
        L = vals(n, 4)
        assert F(a, b) == (6 * n + 18 + F(n**3 * min(L), L[0])) / 12
    quartic(1500 if full else 240)
    directions(1_000_000 if full else 2000)
    for k in range(8, 43 if full else 17, 2):
        L = vals(3 * k - 1, k)
        z = F(min(L), L[0])
        for n in range(3 * k, (1601 if full else 120) + 1):
            A = vals(n, k)
            y = F(min(A), A[0])
            if n == 3 * k and k == 8:
                assert y == z == F(-3, 253)
            if n > 3 * k:
                assert y > z
            z = y
        print("EE-575", k, n - 1)
    sites = [0]
    for d in range(1, 2501 if full else 181):
        sites.append(wells(vals(6 * d, 2 * d))[0])
    assert sites[38] - sites[33] == 2
    for d in range(34, len(sites) - 6):
        assert sites[d] <= sites[d + 1] and sites[d + 5] <= sites[d] + 1 <= sites[d + 6]
    print("EE-576", len(sites) - 7, [sites[d] for d in (1, 4, 33, 34, 38, 70, 100)])


def examples():
    X = [F(*exact(n)) for n in range(4, 101)]
    Z = [j / 20 for j in range(21)]

    def path(f):
        return [-f(n)[1] for n in range(6, 46)]

    def row(n):
        L = vals(n, 8)
        return ["bars", L[1:8], list("1234567"), [j - 1 for j in wells(L)]]

    sites = [wells(vals(6 * d, 2 * d))[0] for d in range(1, 121)]
    return {
        573: [
            (
                "Threshold counts",
                [
                    "plot",
                    [[sum(t <= F(i * i, 400) for t in X) for i in range(21)], [97 * z for z in Z]],
                    ["count", "uniform"],
                ],
                "At N = 100, thirty terms are already counted at zero.",
            ),
            (
                "Gaps from the line",
                [
                    "plot",
                    [
                        [
                            round(sum(t <= F(i * i, 400) for t in X) - 97 * z, 2)
                            for i, z in enumerate(Z)
                        ],
                        [30] * 21,
                    ],
                    ["excess", "at zero"],
                ],
                "One sample every 0.05 along the horizontal axis. The experiment checks every jump exactly.",
            ),
        ],
        574: [
            (
                "Two offsets",
                ["plot", [path(p), path(sext)], ["quartic", "sextic"]],
                "The two paths start at four, then both climb to five.",
            ),
            (
                "First moves",
                [
                    "ribbon",
                    [
                        "".join("+" if a < b else "-" for a, b in zip(Y, Y[1:]))[:14]
                        for Y in (path(p), path(sext))
                    ],
                ],
                "Plus means increasing offset. Matching signs contribute one point.",
            ),
        ],
        575: [
            (
                "Degree 23",
                row(23),
                "After scaling by binom(23,8), the two lowest coefficients occur at indices three and four.",
            ),
            (
                "Degree 24",
                row(24),
                "Index four alone minimizes the left half. Dividing by binom(24,8) gives the same minimum as before.",
            ),
        ],
        576: [
            (
                "Moving site",
                [
                    "plot",
                    [sites, [round(d * (3 - 2 * sqrt(2)), 3) for d in range(1, 121)]],
                    ["site", "turning point"],
                ],
                "The leftmost minimum and the linear estimate for d up to 120.",
            ),
            (
                "One jump too many",
                ["bars", sites[32:42], list(map(str, range(33, 43))), [1, 5]],
                "The jumps into 34 and 38 are four steps apart.",
            ),
        ],
    }


if __name__ == "__main__":
    p0 = argparse.ArgumentParser(description=__doc__)
    p0.add_argument("--large", action="store_true")
    run(p0.parse_args().large)
