"""Trace counts, convex comparisons and exact thresholds. Use --large for all ranges."""
import argparse
from functools import lru_cache

from collections import Counter


def tiles(n, r):
    @lru_cache(None)
    def rows(s, d):
        if not s:
            return [()] if not d else []
        return [(s[0] - j,) + w for j in range(min(d, s[0]) + 1) for w in rows(s[1:], d - j)]

    @lru_cache(None)
    def get(B, A):
        if not B:
            return (1,)
        m = len(B)
        if m == 1:
            return tuple(int(i == B[0]) for i in range(r + 1))
        Z = [0] * (r * m + 1)
        for v in rows(B + A, r):
            R = get(tuple(sorted(v[1:m])), tuple(sorted(v[m:] + v[:1])))
            j = B[0] - v[0]
            for h, x in enumerate(R):
                Z[h + j] += x
        return tuple(Z)

    out = get((r,) * n, ())
    rows.cache_clear()
    get.cache_clear()
    return out


def conv(a, b):
    z = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            z[i + j] += x * y
    return z


def test(n, R):
    S = {}
    for r in range(1, R + 1):
        z = tiles(n, r)
        S[r] = z
        assert sum(i * x for i, x in enumerate(z)) == r * sum(z)
        if n >= 5 and 2 <= r <= n:
            assert [i for i, x in enumerate(z) if x == max(z)] == [r - 1]
        bad = [n * r - k for k in reversed(range(1, n * r)) if z[k] ** 2 < z[k - 1] * z[k + 1]]
        assert bad == list(range(1, 2 * len(bad), 2))
        for u in range(1, r // 2 + 1):
            w = conv(S[u], S[r - u])
            x = y = 0
            Z = sum(z)
            W = sum(w)
            # Two cumulative sums give put payoffs. The means agree, so the
            # difference is identical to the difference of call payoffs.
            for a, b in zip(z, w):
                x += a * W - b * Z
                y += x
                assert y >= 0
            assert x == y == 0
    print("EE-529/530/532 size", n, "through margin", R)


from math import comb, factorial, prod


def parts(k, x=1):
    if not k:
        yield ()
        return
    for i in range(x, k + 1):
        for w in parts(k - i, i):
            yield (i,) + w


@lru_cache(None)
def tab(L, H):
    if not L:
        return int(not H)
    t = L[0]

    def choices(i, r, out):
        if i == len(H):
            if r == 0:
                yield tuple(sorted(out))
            return
        for x in range(min(H[i], r) + 1):
            yield from choices(i + 1, r - x, out + ([H[i] - x] if x < H[i] else []))

    return sum(tab(L[1:], rem) for rem in choices(0, t, []))


def boundary(K):
    ans = []
    for k in range(K + 1):
        a = [0] * (k + 1)
        for w in parts(k):
            a[len(w)] += (
                tab(w, w) * factorial(len(w)) // prod(factorial(y) for y in Counter(w).values())
            )
        # Remove arbitrary loops: multiply by (1-x)^n.
        ans.append(a)
    return ans


def B(C, n, k):
    return sum(
        (-1) ** i * comb(n, i) * sum(z * comb(n, j) for j, z in enumerate(C[k - i]))
        for i in range(k + 1)
    )


def trough(C, n, k):
    return B(C, n, k) ** 2 < B(C, n, k - 1) * B(C, n, k + 1)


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


def assess(k, C, lo=6):
    def P(n):
        return B(C, n, k - 1) * B(C, n, k + 1) - B(C, n, k) ** 2

    T = coeff([P(n + lo) for n in range(2 * k + 1)])
    S = [1 if a > 0 else -1 for a in T if a]
    d = sum((-1) ** i * factorial(k) // factorial(i) for i in range(k + 1))
    l = lo
    r = d
    while l + 1 < r:
        m = (l + r) // 2
        if P(m) > 0:
            r = m
        else:
            l = m
    assert S == sorted(S) and set(S) == {1, -1} and P(l) <= 0 < P(r)
    print("EE-531", k, r, ((k + 1) * d - (2 * k + 4) * r) / (k * k * (2 * k + 4)), flush=True)


def examples():
    def histogram(n, r):
        z = tiles(n, r)
        return [
            "bars",
            z,
            list(map(str, range(len(z)))),
            [i for i, x in enumerate(z) if x == max(z)],
        ]

    return {
        529: [
            ("Four by four", histogram(4, 2), "At margin two, trace two wins with 78 tables."),
            (
                "Five by five",
                histogram(5, 2),
                "One step up in size shifts the peak to trace one, by just 30 tables.",
            ),
        ],
        530: [
            (
                "Almost all on the diagonal",
                ["grid", ["##..", ".##.", "#.#.", "...#"]],
                "A directed triangle takes three units off the diagonal. The last diagonal mark stands for two units.",
            ),
            (
                "Read from the full diagonal",
                ["bars", tiles(4, 2)[::-1], list("012345678"), [1, 3]],
                "Bar labels are deficits. At three, eight squared is below six times twenty-seven.",
            ),
        ],
        531: [
            (
                "Deficit seven",
                ["bars", [815, 824], ["threshold", "estimate"], [0]],
                "The first dip comes nine sizes before the estimate.",
            ),
            (
                "Scaled correction",
                [
                    "plot",
                    [
                        [
                            0.183673,
                            0.197531,
                            0.205340,
                            0.210651,
                            0.219346,
                            0.222182,
                            0.225168,
                            0.227743,
                            0.230170,
                        ],
                        [0.25] * 9,
                    ],
                    ["computed", "one quarter"],
                ],
                "Odd deficits seven through twenty-three. Each discrepancy is divided by the square of its deficit.",
            ),
        ],
        532: [
            (
                "One uniform table",
                ["bars", [1 / 3] * 3, ["0", "2", "4"]],
                "Size two and margin two give three equally likely trace values.",
            ),
            (
                "Two separate draws",
                ["bars", [0.25, 0.5, 0.25], ["0", "2", "4"]],
                "Sum two independent permutation matrices. The middle probability rises to one half.",
            ),
        ],
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    big = p.parse_args().large
    ranges = (
        [
            (2, 50),
            (3, 27),
            (4, 17),
            (5, 11),
            (6, 8),
            (7, 6),
            (8, 5),
            (9, 4),
            (10, 4),
            (12, 3),
            (16, 2),
        ]
        if big
        else [(2, 10), (3, 8), (4, 6), (5, 4), (6, 3), (7, 2)]
    )
    for n, R in ranges:
        test(n, R)
    K = 24 if big else 12
    C = boundary(K)
    for n in range(3, 6):
        for k in range(1, 7):
            r = (k + 1) // 2
            assert B(C, n, k) == tiles(n, r)[n * r - k]
    for k in range(7, K, 2):
        assess(k, C, k)
