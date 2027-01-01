"""EE-389 to EE-392. Exact two-row Schur products. Use --large for all sizes through 44."""
import argparse
from itertools import product
from collections import Counter, defaultdict


def shapes(n):
    for d in range(n // 2 + 1):
        for c in range(d, (2 * n - d) // 3 + 1):
            for b in range(c, (2 * n - d - c) // 2 + 1):
                yield (2 * n - d - c - b, b, c, d)


def coeff(n, a, b, L):
    x, y, z, t = L
    v = n - a
    lo = max(v, y) + max(a, z) + t
    i = x - max(v, y)
    j = min(v, y) - max(a, z)
    k = min(a, z) - t
    # Number of triples at total n+b minus those at n+b-1.
    h = n + b - lo + 1
    if min(i, j, k) < 0 or h <= 0:
        return 0
    return max(
        0,
        h
        - max(0, h - i - 1)
        - max(0, h - j - 1)
        - max(0, h - k - 1)
        + max(0, h - i - j - 2)
        + max(0, h - j - k - 2)
        + max(0, h - i - k - 2)
        - max(0, h - i - j - k - 3),
    )


def twins(n):
    k, r = divmod(n, 3)
    if r == 0:
        if k >= 2:
            yield ((k - 1, k - 1), (k - 1, k))
        if k >= 3:
            yield ((k - 2, k - 1), (k - 1, k + 1))
    if r == 2 and k >= 1:
        yield ((k, k), (k + 1, k + 1))


def cap(n):
    k, r = divmod(n, 3)
    return (k + 1) * (2 * k * k + 3 * k + 2) // 2 + r * (k + 1) ** 2


def incoming(n):
    return (2 * n * n + (5 if n % 2 else 7) * n + 10) // 10


def pieri(n, a, b, v):
    x, y, z, t = v
    triples = product(
        range(max(n - a, y), x + 1), range(max(a, z), min(n - a, y) + 1), range(t, min(a, z) + 1)
    )
    levels = Counter(map(sum, triples))
    return levels[n + b] - levels[n + b - 1]


def steps(n, a, b, v, k):
    x, y, z, t = v
    for d in range(min(a, n - 2 * b) + 2):
        smaller = (
            min(a, n - 2 * b, x - y, y - z, z - t) >= d
            and coeff(n - 3 * d, a - d, b - d, (x - 3 * d, y - 2 * d, z - d, t)) > 0
        )
        assert (k > d) == smaller, (n, a, b, v, d, k)


def test(n):
    vs = list(shapes(n))
    H = defaultdict(list)
    hits = Counter()
    q = n // 3
    for a in range(n // 2 + 1):
        for b in range(a, n // 2 + 1):
            c = Counter()
            for v in vs:
                k = coeff(n, a, b, v)
                if n <= 8:
                    assert k == pieri(n, a, b, v)
                if n <= 28:
                    steps(n, a, b, v, k)
                if k:
                    c[k] += 1
                    hits[v] += 1 + (a != b)
            if max(c) > 1:
                H[tuple(sorted(c.items()))].append((a, b))
            assert max(c) <= q + 1
            for d in range(q + 1):
                actual = sum(t for k, t in c.items() if k > d)
                assert actual <= cap(n - 3 * d)
                if a == b == q:
                    assert actual == cap(n - 3 * d)
    C = [tuple(v) for v in H.values() if len(v) > 1]
    assert sorted(C) == sorted(twins(n)), (n, C)
    top = max(hits.values())
    assert top == incoming(n), (n, top)
    if n % 10 == 0:
        assert [v for v, c in hits.items() if c == top] == [
            (12 * (n // 10), 6 * (n // 10), 2 * (n // 10), 0)
        ]
    print(
        n,
        "largest layers",
        [cap(n - 3 * d) for d in range(n // 3 + 1)],
        "twins",
        C,
        "peak coverage",
        top,
    )


def examples():
    grid = [[coeff(10, a, b, (12, 6, 2, 0)) for b in range(6)] for a in range(6)]
    return {
        389: [
            (
                "Peel the staircase",
                ["pair", ["###+++", "##++..", "#+...."], ["###", "##.", "#.."]],
                "Removing the gold boxes takes (6,4,2) down to (3,2,1).",
            ),
            (
                "Translate the intervals",
                ["bars", [1, 3, 6, 7, 6, 3, 1], list("0123456"), [1, 2]],
                "Triple counts for three copies of {0,1,2}. The difference 6 − 3 gives multiplicity three.",
            ),
        ],
        390: [
            (
                "Exact multiplicities",
                ["bars", [34, 17, 6, 1], list("1234")],
                "Number of shapes occurring exactly 1, 2, 3 or 4 times in the square of (6,3).",
            ),
            (
                "Tail counts",
                ["bars", [58, 24, 7, 1], list("0123")],
                "Number above each threshold, read from the same product.",
            ),
        ],
        391: [
            (
                "Unequal shapes",
                [
                    "pair",
                    ["#######", "##.....", "#......"],
                    ["####...", "###....", "##.....", "#......"],
                ],
                "The first shape repeats only in the square of (4,1), the second only in the square of (3,2).",
            ),
            (
                "Equal frequencies",
                ["bars", [12, 3, 12, 3], ["A ×1", "A ×2", "B ×1", "B ×2"], [2, 3]],
                "Both squares have twelve single and three double copies.",
            ),
        ],
        392: [
            (
                "A fixed output",
                ["ribbon", ["".join(map(str, line)) for line in grid]],
                "Coefficients of (12,6,2) as the two input row lengths vary from 0 to 5.",
            ),
            (
                "Occupied cells",
                ["bars", [sum(x > 0 for x in line) for line in grid], list("012345")],
                "Counting each positive entry just once gives 28 ordered pairs.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    for n in range(1, 45 if parser.parse_args().large else 10):
        test(n)
