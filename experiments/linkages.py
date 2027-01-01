"""EE-381 to EE-384. Short subsets of labeled linkage bars. Use --large for lengths through 8 and 12 bars."""
import argparse
from itertools import combinations_with_replacement
from math import comb
from fractions import Fraction as F
from math import pi


def vector(w):
    n = len(w)
    budget = (sum(w) - 1) // 2 - w[-1]
    # Pack the size generating function in base 2^n.
    v = [1] + [0] * budget
    for x in w[:-1]:
        for t in range(budget, x - 1, -1):
            v[t] += v[t - x] << n
    a = sum(v)
    d = [(a >> (i * n)) & ((1 << n) - 1) for i in range(n - 2)]
    return tuple(d), tuple(x + y for x, y in zip(d, d[::-1]))


def study(n, M):
    seen = {}
    best = None
    for w in combinations_with_replacement(range(1, M + 1), n):
        if sum(w) % 2 == 0 or 2 * w[-1] >= sum(w):
            continue
        a, b = vector(w)
        seen.setdefault(b, set()).add(a)
        if w[-1] <= 2 * w[0]:
            best = min(best or (1 << n,), (sum(b), w))
    standard = [1] * (n - 1) + [2] if n % 2 == 0 else [1] * (n - 2) + [2, 2]
    assert best[0] == sum(vector(standard)[1])
    key = max(seen, key=lambda b: len(seen[b]))
    print(n, "smallest comparable total", best, "largest group", len(seen[key]), key)


def missing(n, t):
    a = n - t
    return F(
        sum(
            comb(t, j) * comb(a, k)
            for j in range(t + 1)
            for i in range(-1, 2)
            for k in [n // 2 + t - 3 * j + i]
            if 0 <= k <= a
        ),
        2**n,
    )


def scaled(n):
    y = [missing(n, t) for t in range(n + 1)]
    m = sum(x * comb(n, t) for t, x in enumerate(y)) / 2**n
    return n * n * sum((x - m) ** 2 * comb(n, t) for t, x in enumerate(y)) / 2**n


def bars(q):
    return ["bars", list(q), list(map(str, range(len(q))))]


def examples():
    v = (2, 2, 2, 2, 5, 5, 6, 15, 26)
    a, b = vector(v)
    return {
        381: [
            (
                "Five short bars and a 2",
                ["ribbon", ["111112"]],
                "The marked 2 can join any single bar but no pair.",
            ),
            (
                "Betti numbers",
                bars([1, 5, 5, 1]),
                "Adding the reversed profile gives total rank 12.",
            ),
        ],
        382: [
            ("Short sets", bars(a), "Counts by number of unmarked bars in the set."),
            (
                "Three peaks",
                bars(b),
                "The middle entry is doubled. Local peaks occur at indices 1, 3 and 5.",
            ),
        ],
        383: [
            (
                "Three length choices",
                ["ribbon", ["111112", "112234", "122446"]],
                "The marked longest bar is at the right of each row.",
            ),
            (
                "The hidden differences",
                ["plot", [[1, 5, 0, 0], [1, 4, 1, 0], [1, 3, 2, 0]], ["first", "second", "third"]],
                "All three profiles give 1, 5, 5, 1 after adding their reversals.",
            ),
        ],
        384: [
            (
                "Small deficits",
                ["bars", [float(missing(4, k)) for k in range(5)], list("01234")],
                "Fraction missing at N = 4 by the number of unmarked 3s.",
            ),
            (
                "Scaled variance",
                [
                    "bars",
                    [float(scaled(n)) for n in (16, 64, 256)] + [72 / (125 * pi)],
                    ["16", "64", "256", "limit"],
                    [3],
                ],
                "Compare exact finite values with the predicted limit.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    big = parser.parse_args().large
    for n in range(5, 13 if big else 10):
        study(n, 8 if big else 5)
    for w in [
        (2, 2, 2, 2, 5, 5, 6, 15, 26),
        (2, 2, 2, 3, 8, 8, 8, 9, 9, 14, 30),
        (1, 1, 1, 1, 1, 2),
        (1, 1, 2, 2, 3, 4),
        (1, 2, 2, 4, 4, 6),
    ]:
        print(w, vector(w))
    for n in [4, 6, 8, 16, 32, 64, 128, 256]:
        if n <= 16:
            for k in range(n + 1):
                assert missing(n, k) == 1 - F(sum(vector([1] * (n - k) + [3] * (k + 1))[1]), 2**n)
        print(n, float(scaled(n)))
    print("proposed limit", 72 / (125 * pi))
