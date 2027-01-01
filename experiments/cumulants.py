"""EE-305–308. Use --large for the full grids and 16 sign orders."""
import argparse
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import pi, cos, comb


def fast(a, N):
    # Squared radii a_i/D with equal weights. We scale the j-th moment
    # and cumulant by (k D)^j to keep every coefficient integral.
    k = len(a)
    m = [1] + [sum(t**j for t in a) * k ** (j - 1) for j in range(1, N + 1)]

    def times(s, t):
        return [sum(s[i - j] * t[j] for j in range(i + 1)) for i in range(len(s))]

    c = m[:]
    b = times(m, m)
    v = b
    for j in range(1, N):
        for i in range(j + 1, N + 1):
            c[i] -= c[j] * v[i - j]
        v = times(v, b)
    return c[1:]


def cat(j):
    return comb(2 * j, j) // (j + 1)


def bounds(N):
    count = 0
    for a in combinations_with_replacement(range(7), 6):
        if sum(a) < 12 or len(set(a)) == 1:
            continue
        count += 1
        for j, v in enumerate(fast(a, N), 1):
            assert abs(v) <= cat(j - 1) * sum(a) ** j
    print("305 tested", count, "through order", N)
    edge = fast([0, 0, 1], 6)
    print("threshold ratios", [str(F(abs(v), cat(i))) for i, v in enumerate(edge)])
    assert count == 776


def coefficients(j):
    return [
        (-1) ** (k - 1) * comb(2 * j + k - 2, k) * comb(j - 1, k - 1) // (2 * j - 1)
        for k in range(1, j + 1)
    ]


def at(c, x, d):
    v = 0
    t = 1
    for z in c[::-1]:
        v = v * x + t * z
        t *= d
    return v


def check(n, d):
    c = [coefficients(i) for i in range(2, n + 1)]
    first = {}
    for x in range(1, d):
        signs = [at(a, x, d) for a in c]
        if all(signs):
            first.setdefault("".join("+" if a > 0 else "-" for a in signs), x)
    return first


def patterns(n, d):
    f = check(n, d)
    assert len(f) == 1 + n * (n - 1) // 2
    print("306", n, len(f), "words with denominator", d)
    if n == 4:
        print(f)


def small(D, K, N):
    best = [(F(-1), ()) for _ in range(N + 1)]
    first = [(K + 1, ()) for _ in range(N + 1)]
    for k in range(1, K + 1):
        for a in combinations_with_replacement(range(D + 1), k):
            if not sum(a):
                continue
            q = F(sum(a), k * D)
            v = fast(a, N)
            for i in range(1, N):
                if v[i] < 0:
                    break
                best[i + 1] = max(best[i + 1], (q + F(v[1], (k * D) ** 2), a))
                if q >= F(1, 4):
                    first[i + 1] = min(first[i + 1], (k, a))
    for j in range(2, N + 1):
        print(
            "307–308",
            j,
            "limit",
            1 / (4 * cos(pi / (j + 2)) ** 2),
            "best",
            best[j] if best[j][1] else None,
            "first",
            first[j] if first[j][1] else None,
        )


def examples():
    q = 0.3
    words = check(4, 64)
    nums = list(map(str, words.values()))
    return {
        305: [
            (
                "The fixed radius",
                ["bars", [1] * 6, list("123456")],
                "At a fixed radius the normalized absolute cumulants are all one.",
            ),
            (
                "Mass at zero",
                [
                    "bars",
                    [abs(v) / cat(i) for i, v in enumerate(fast([0, 0, 1], 6))],
                    list("123456"),
                    [1, 2, 4],
                ],
                "At variance one third the diluted law still ties at orders j = 2, 3 and 5.",
            ),
        ],
        306: [
            (
                "Seven parameters",
                ["bars", list(words.values()), nums],
                "Numerators on a grid with denominator 64. Each gives a new word.",
            ),
            (
                "Read down each column",
                ["ribbon", ["".join(col) for col in zip(*words)]],
                "Signs at orders 2, 3 and 4 for the seven numerators in increasing order.",
            ),
        ],
        307: [
            (
                "Squared radii",
                ["bars", [0.1, 0.1, 0.1, 0.4, 1], list("12345")],
                "A five-face distribution on the grid of tenths.",
            ),
            (
                "First cumulants",
                ["bars", [0.34, 0.0068, 0.003008], ["1", "2", "3"]],
                "All three are positive. The first two add to 0.3468.",
            ),
        ],
        308: [
            (
                "Six equally likely faces",
                ["bars", [0, 0, q, q, q, 0.9], list("123456")],
                "Each bar is the radius squared, including two zeros.",
            ),
            (
                "Catalan moments",
                ["bars", [cat(i) * q**i for i in range(1, 5)], list("1234")],
                "The first four moments match the Catalan sequence scaled by powers of 0.3.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    large = parser.parse_args().large
    bounds(11 if large else 6)
    patterns(4, 64)
    if large:
        patterns(16, 8192)
    else:
        patterns(8, 256)
    small(10, 6 if large else 4, 5 if large else 4)
