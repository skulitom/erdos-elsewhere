"""Point placement on a line and circle, EE-141 to EE-144."""
from math import log, log1p, sqrt, isclose
from fractions import Fraction as F
from functools import cache


def best(N):
    @cache
    def solve(w):
        n = len(w)
        b, t = divmod(N, n)
        ideal = b * b * n + t * (2 * b + 1)
        ratio = F(sum(x * x for x in w), ideal)
        if n == N:
            return F(1)
        best = F(N * N)
        for j in sorted(set(w), reverse=True):
            for i in range(j // 2, 0, -1):
                y = list(w)
                y.remove(j)
                y.extend([i, j - i])
                best = min(best, solve(tuple(sorted(y))))
                if best <= ratio:
                    return ratio
        return max(ratio, best)

    r = solve((N,))
    solve.cache_clear()
    return r


def model(n, k=1):
    return [log1p(1 / i) / log1p(1 / k) for i in range(k * n, (k + 1) * n)]


def excess(w):
    return sum(max(0, x - 1 / len(w)) for x in w)


def energy(w):
    return len(w) * sum(x * x for x in w)


def splits(n):
    s = [1]
    for k in range(1, n):
        i = s.index(k)
        s[i : i + 1] = [2 * k, 2 * k + 1]
    return [log1p(1 / i) / log(2) for i in s]


def strips(rows, labels):
    A = []
    for w in rows:
        p = 0
        R = []
        for i, v in enumerate(w):
            R.append([p, p + v, i % 5])
            p += v
        A.append(R)
    return ["segments", A, labels]


def examples():
    u = [energy(model(n)) for n in range(2, 33)]

    def mid(n):
        a = 2 ** (n.bit_length() - 1)
        p = (n - a) / a
        return (1 + p) * (1 - p / 2)

    v = [mid(n) for n in range(2, 33)]
    N = [6, 12, 18, 24, 30, 36]
    return {
        141: [
            (
                "Three splits",
                strips([splits(n) for n in range(1, 5)], list("1234")),
                "Stages one to four of the logarithmic schedule. Mark locations stay fixed as a single gap splits each time.",
            ),
            (
                "Excess length",
                [
                    "plot",
                    [[round(excess(model(n)), 3) for n in range(2, 33)], [0.086] * 31],
                    ["Log schedule", "Limit ≈ 0.086"],
                ],
                "The total length above the equal share settles near 0.086 over the first 32 stages.",
            ),
        ],
        142: [
            (
                "Normalized cost",
                [
                    "plot",
                    [[round(x, 3) for x in a] for a in [u, v]],
                    ["Log schedule", "Halve longest"],
                ],
                "The midpoint strategy returns to one at powers of two but overshoots between them.",
            ),
            (
                "Sorted lengths",
                ["bars", [round(x * 12, 3) for x in model(12)], list(map(str, range(12, 24)))],
                "Lengths at twelve gaps, multiplied by twelve. Indices run from 12 to 23.",
            ),
        ],
        143: [
            (
                "Parity obstacle",
                strips([[3, 3], [1, 2, 3], [2, 2, 2]], ["2", "3", "3*"]),
                "Splitting either three gives two odd pieces in the new list overall. The ideal third row requires moving the earlier cut.",
            ),
            (
                "Grid penalty",
                ["bars", [round(float(best(n) - 1) * 100, 2) for n in N], list(map(str, N)), [4]],
                "Best possible worst percentage above the freely chosen optimum. At 30 the parity bound is attained.",
            ),
        ],
        144: [
            (
                "Replace two",
                strips([model(n, 2) for n in (4, 5, 6)], ["4", "5", "6"]),
                "Open the circle at the first gap in the queue. The first two gaps become the last three in the next row.",
            ),
            (
                "One extra move",
                [
                    "plot",
                    [[round(energy(model(n, k)), 3) for n in range(2, 33)] for k in (1, 2)],
                    ["Split one", "Replace two"],
                ],
                "The logarithmic two-gap schedule has smaller normalized squared cost than the one-gap schedule.",
            ),
        ],
    }


if __name__ == "__main__":
    for k in (1, 2):
        L = log1p(1 / k)
        for n in range(2, 101):
            u = model(n, k)
            v = model(n + 1, k)
            assert (
                isclose(sum(u), 1)
                and u[k:] == v[: -k - 1]
                and isclose(sum(u[:k]), sum(v[-k - 1 :]))
            )
            if k == 1:
                assert sorted(splits(n), reverse=True) == u
        print(
            "EE-142/144, k, observed and predicted",
            k,
            energy(model(8192, k)),
            1 / (k * (k + 1) * L * L),
        )
    L = log(2)
    print(
        "EE-141, lower bound, observed and limit",
        (3 - 2 * sqrt(2)) / 2,
        excess(model(8192)),
        1 - (1 + log(L)) / L,
    )
    for n, r in zip(
        range(6, 43, 6), ("10/9", "13/12", "29/27", "13/12", "16/15", "29/27", "15/14")
    ):
        value = best(n)
        assert value == F(r)
        print("EE-143", n, value)
