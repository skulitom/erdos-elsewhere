"""Exact counts over labeled voter orders and quota lotteries."""
from itertools import combinations_with_replacement, combinations
from fractions import Fraction as F
from functools import cache
from math import factorial


@cache
def player(x, others):
    m = len(others)
    a = [0] * (x + sum(others) + 1)
    for k in range(m + 1):
        coeff = factorial(k) * factorial(m - k)
        for B in combinations(others, k):
            s = sum(B)
            a[s] += coeff
            a[s + x] -= coeff
    for j in range(1, len(a)):
        a[j] += a[j - 1]
    return tuple(a[:-1])


def prof(w):
    return [player(x, w[:i] + w[i + 1 :]) for i, x in enumerate(w)]


def cum(w):
    n = len(w)
    T = sum(w)
    M = max(w)
    d = factorial(n)
    rows = prof(w)
    cs = [0] * n
    peak = 0
    best = T * 2 * d * M
    for j in range(T):
        for i in range(n):
            cs[i] += rows[i][j]
        e = sum(abs(T * cs[i] - (j + 1) * d * w[i]) for i in range(n))
        peak = max(peak, e)
        best = min(best, sum(abs(T * rows[i][j] - d * w[i]) for i in range(n)))
    return F(peak, T * d * M), F(best, d * M)


def merger(a, b, others):
    n = len(others)
    P = player(a, tuple(sorted((b,) + others)))
    Q = player(b, tuple(sorted((a,) + others)))
    R = player(a + b, others)
    vals = [x + y - (n + 2) * z for x, y, z in zip(P, Q, R)]
    return F(sum(abs(x) for x in vals), factorial(n + 2) * min(a, b)), vals


def weights(rows, desired):
    d = len(desired)
    a = [list(map(F, x)) for x in zip(*rows, desired)]
    k = len(rows)
    for j in range(k):
        r = next((r for r in range(j, d) if a[r][j]), None)
        if r == None:
            return None
        a[r], a[j] = a[j], a[r]
        a[j] = [x / a[j][j] for x in a[j]]
        for i in range(d):
            if i != j:
                a[i] = [x - a[i][j] * y for x, y in zip(a[i], a[j])]
    if any(row[-1] for row in a[k:]):
        return
    if all(row[-1] > 0 for row in a[:k]):
        return tuple(row[-1] for row in a[:k])


def support(n):
    w = tuple(range(1, n + 1))
    d = factorial(n)
    rows = list(zip(*prof(w)))[: (sum(w) + 1) // 2]
    t = [F(d * x, sum(w)) for x in w]
    for k in range(1, n + 1):
        for z in combinations(range(len(rows)), k):
            r = weights([rows[i] for i in z], t)
            if r:
                return k, tuple(i + 1 for i in z), r


def examples():
    return {
        221: [
            (
                "Four voters",
                ["bars", [1, 1, 1, 5], ["A", "B", "C", "D"], [3]],
                "The last voter has weight 5, the other three have weight 1. There are eight possible quotas.",
            ),
            (
                "Two quotas",
                ["bars", [1 / 6, 1 / 6, 1 / 6, -1 / 2], ["A", "B", "C", "D"]],
                "Total signed errors at quotas 1 and 2. The errors cancel, but their absolute values add up to one.",
            ),
        ],
        222: [
            (
                "Odd and even",
                ["bars", [1 / 3, 0, 1 / 3, 0, 1 / 3], list(range(1, 6))],
                "Voters have weights 1, 2, 2. The first voter can only be pivotal at odd quotas.",
            ),
            (
                "Absolute errors",
                ["bars", [8 / 30, 12 / 30, 8 / 30, 12 / 30, 8 / 30], list(range(1, 6)), [1, 3]],
                "Sum of absolute errors from proportional power. The three odd quotas do equally well.",
            ),
        ],
        223: [
            (
                "Separate",
                ["bars", [1, 1, 2, 2, 2, 2], list("ABCDEF"), [0, 1]],
                "Merge the two unit voters. After merging, each of the five equal voters has power one fifth at every quota.",
            ),
            (
                "Before minus after",
                ["bars", [v / 720 for v in merger(1, 1, (2, 2, 2, 2))[1]], list(range(1, 11))],
                "The merged voter gains at some quotas and loses at others. Absolute changes sum to 4/5.",
            ),
        ],
        224: [
            (
                "Two columns",
                ["plot", [[24] * 5, [4, 14, 24, 34, 44]], ["Quota 1", "Quota 7"]],
                "Pivotal orders out of 120, from voter 1 to voter 5. The mixture uses four parts of the rising line to one part of the flat line.",
            ),
            (
                "Smallest support",
                ["bars", [2, 3, 3, 2, 5, 6], list(range(2, 8)), [3]],
                "The minimum number of quotas can actually drop when another voter is added.",
            ),
        ],
    }


if __name__ == "__main__":
    for n in range(1, 9):
        a, b = F(0), F(0)
        for w in combinations_with_replacement(range(1, 8), n):
            first, second = cum(w)
            a = max(a, first)
            b = max(b, second)
        print("EE-221 and EE-222", n, a, b)
        assert a <= F(1, 4) and b <= 1
    player.cache_clear()
    for m in range(5):
        z = max(
            merger(a, b, w)[0]
            for a, b in combinations_with_replacement(range(1, 7), 2)
            for w in combinations_with_replacement(range(1, 7), m)
        )
        print("EE-223", m, z)
        assert z <= 1
    assert merger(1, 1, (2, 2, 2, 2))[0] == F(4, 5)
    for n, k in enumerate([2, 3, 3, 2, 5, 6], 2):
        out = support(n)
        print("EE-224", n, out)
        assert out[0] == k
