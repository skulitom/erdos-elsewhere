"""Alternating pegs. All counts and expectations use integer arithmetic."""
import argparse
from fractions import Fraction as F


def times(t):
    a = [t]
    r = 0
    while a != [1] * t:
        b = [(x + 1) // 2 + (a[i - 1] // 2 if i else 0) for i, x in enumerate(a)]
        if a[-1] > 1:
            b.append(a[-1] // 2)
        a = b
        r += 1
    return r


def counts(n, t, mask=0):
    a = [t]
    for r in range(n):
        a = [((a[j - 1] if j else 0) + x + ((mask >> j) & 1)) // 2 for j, x in enumerate(a)] + [t]
        mask >>= r + 1
    return a[:-1]


def errors(n, m):
    N = 2**n
    B = counts(n, N)
    return [B[j] * t - a * N for t in range(N) for j, a in enumerate(counts(n, t, m))]


def census(n):
    N = 2**n
    L = n * (n + 1) // 2
    j = (n - 1) // 2
    best = (N * n, None)
    second = 0
    # Complementing all bits and changing t to N-t negates the errors.
    for m in range(2 ** (L - 1)):
        E = errors(n, m)
        best = min(best, (max(map(abs, E)), m))
        second += sum(x * x for x in E[j::n])
    return F(best[0], N), best[1], F(second, N**3 * 2 ** (L - 1))


def examples():
    def dist(n, t, m=0):
        row = [0] + counts(n, t, m) + [t]
        return [b - a for a, b in zip(row, row[1:])]

    def bins(values):
        return ["bars", values, [str(i) for i in range(len(values))], []]

    return {
        461: [
            (
                f"After {n} rows",
                bins(dist(n, 4)),
                "Left to right in fixed coordinates. Watch the right edge advance.",
            )
            for n in range(1, 5)
        ],
        462: [
            (
                "Right first",
                bins(dist(4, 2)),
                "Both balls miss the first three bins at depth four.",
            ),
            (
                "Fair expectation",
                bins([x / 8 for x in dist(4, 16)]),
                "An independent pair puts 22/16 balls there in expectation.",
            ),
        ],
        463: [
            (
                "One setting",
                ["ribbon", ["  L  ", " L L ", "R R R"]],
                "L sends left first and R sends right first.",
            ),
            (
                "All stopping times",
                [
                    "plot",
                    [[abs(x) / 8 for x in errors(3, 7)[j::3]] for j in range(3)],
                    ["1 bin", "2 bins", "3 bins"],
                ],
                "Absolute errors at the three cuts as the number of balls runs from zero to seven.",
            ),
        ],
        464: [
            (
                "One peg",
                bins([0, 1, 0, 1]),
                "Four equally likely cases. Two have zero squared error and two have squared error 1/4. Heights are in quarter units.",
            ),
            (
                "Average square",
                ["bars", [1 / 8, 5 / 32, 3 / 16, 121 / 512, 65 / 256], list("12345"), []],
                "Mean square at a central cut for depths one to five, averaging over settings and stopping times.",
            ),
        ],
    }


def main(large):
    for t in [4, 10, 50, 100, 500] + ([1000, 2000] if large else []):
        r = times(t)
        print("balls, time, scaled delay", t, r, (2 * t - r) / t**0.5)
        assert counts(4, 4) == [0, 1, 2, 3]
        if t in (4, 100, 500, 2000):
            assert r == {4: 4, 100: 189, 500: 977, 2000: 3955}[t]
    for n in range(1, 16 if large else 10):
        E = errors(n, 0)
        k = max(range(len(E)), key=E.__getitem__)
        assert min(E) == 0
        print("depth, balls, bins, deficit", n, k // n, k % n + 1, F(E[k], 2**n))
        if n == 8:
            assert (k // n, k % n + 1, E[k]) == (114, 5, 662)
        if n <= (5 if large else 4):
            b, m, s = census(n)
            print("best, setting, mean square", b, bin(m), s)
            assert b == ([F(1, 2)] * 3 + [F(5, 8), F(19, 32)])[n - 1]
            assert s == [F(1, 8), F(5, 32), F(3, 16), F(121, 512), F(65, 256)][n - 1]


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    main(p.parse_args().large)
