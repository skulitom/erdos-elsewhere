"""Integer interval hulls, exhaustive cycles and seeded random trials."""
import argparse
from itertools import permutations
from collections import Counter


def cycles(n):
    for v in permutations(range(1, n)):
        a = [0] * n
        i = 0
        for j in v:
            a[i] = j
            i = j
        yield tuple(a)


def times(p):
    n = len(p)
    M = {(0, n - 1): 0}

    def steps(i):
        R = []
        v = (i, i + 1)
        while v not in M:
            M[v] = None
            R.append(v)
            a, b = v
            S = p[a : b + 1]
            v = (min(S), max(S))
        z = M[v]
        if z is not None:
            for w in reversed(R):
                z += 1
                M[w] = z
        return z

    return tuple(steps(i) for i in range(n - 1))


def delay(p):
    v = times(p)
    return None if None in v else max(v)


from random import Random
from math import log, exp, factorial


def random_cycle(n, g, conditioned=False):
    if not conditioned:
        z = list(range(1, n))
        g.shuffle(z)
        v = [0] + z
    else:
        m = n // 3
        assert 3 * m == n and m >= 2
        z = [i for i in range(1, n - 1) if i not in (m, 2 * m)]
        z.append(2 * m)
        g.shuffle(z)
        v = [m, 0]
        for i in z:
            v.append(i)
            if i == 2 * m:
                v.append(n - 1)
    p = [0] * n
    for i, j in zip(v, v[1:] + v[:1]):
        p[i] = j
    return p


def failures(p):
    n = len(p)
    a, b = sorted((p.index(0), p.index(n - 1)))
    # z[j] is the last possible left end for a block ending at j
    # whose images straddle a and b
    z = []
    lo = hi = -1
    for k, x in enumerate(p):
        if x <= a:
            lo = k
        if x >= b:
            hi = k
        z.append(min(lo, hi))
    count = 0
    late = False
    for i, j in zip(p, p[1:]):
        if i > j:
            i, j = j, i
        if z[j] < i:
            count += 1
            if not late:
                h = p[i : j + 1]
                if z[max(h)] < min(h):
                    late = True
    return count, late


def target(n):
    if n % 2:
        return tuple(range(n - 2, 2 * n - 3))
    return (n - 3, n - 2, n - 2, n - 2, *range(n - 1, 2 * n - 6))


def exhaustive(n):
    total = miss = late = attain = 0
    R = Counter()
    U = Counter()
    limit = target(n)
    for p in cycles(n):
        W = times(p)
        total += 1
        if None not in W and n >= 5:
            V = tuple(sorted(W))
            assert all(a <= b for a, b in zip(V, limit)), (n, p, V, limit)
            attain += int(V == limit)
        c, f = failures(p)
        assert c == sum(t is None or t > 3 for t in W)
        assert f == any(t is None or t > 4 for t in W)
        R[c] += 1
        miss += c
        late += f
        if n % 3 == 0 and p[n // 3] == 0 and p[2 * n // 3] == n - 1:
            U[c] += 1
    print(n, total, miss, late, attain, R, sorted(U.items()))
    assert attain == 2 or n < 5


def slow(n):
    r = (n - 1) // 2
    p = [r] + [j for j in reversed(range(n)) if j != r]
    if n % 2 == 0:
        p[r], p[r + 1] = p[r + 1], p[r]
    i = 0
    seen = set()
    while i not in seen:
        seen.add(i)
        i = p[i]
    assert len(seen) == n
    assert tuple(sorted(times(p))) == target(n)
    return p


def samples(n, T, g):
    A = Counter()
    B = Counter()
    S = 0
    L = 0
    for _ in range(T):
        c, d = failures(random_cycle(n, g))
        A[c] += 1
        L += d
        S += c
        e, f = failures(random_cycle(n, g, True))
        B[e] += 1
    print(
        n,
        T,
        "mean",
        round(S / T, 4),
        "scaled",
        round(S / T / log(n), 3),
        "late",
        L,
        "scaled",
        round(L / T * n / log(n), 3),
        "cond",
        round(sum(k * v for k, v in B.items()) / T, 4),
        B[0],
    )


def histogram(n):
    A = Counter()
    for p in cycles(n):
        if p[n // 3] == 0 and p[2 * n // 3] == n - 1:
            A[failures(p)[0]] += 1
    return [A[k] for k in range(max(A) + 1)]


def examples():
    def picture(n):
        return [
            "bars",
            list(times(slow(n))),
            list(map(str, range(n - 1))),
            [times(slow(n)).index(max(times(slow(n))))],
        ]

    def bars(v):
        return ["bars", v, list(map(str, range(len(v))))]

    return {
        549: [
            (
                "Seven sites",
                picture(7),
                "From left to right, these are the times each unit gap takes to cover the whole interval.",
            ),
            (
                "Eight sites",
                picture(8),
                "Three gaps finish together at step six. This largest time is one step shorter than at size seven.",
            ),
        ],
        550: [
            (
                "A full cycle census",
                [
                    "plot",
                    [
                        [
                            0,
                            4 / 6,
                            18 / 24,
                            156 / 120,
                            1248 / 720,
                            10804 / 5040,
                            101676 / 40320,
                            1044268 / 362880,
                        ]
                    ],
                    ["mean misses"],
                ],
                "The mean number still missing at step three, for sizes three through ten.",
            ),
            (
                "All 40,320 cycles",
                bars([5460, 8574, 7776, 7018, 5314, 3490, 1446, 822, 420]),
                "Number of cycles at size nine by count of misses, from zero to eight.",
            ),
        ],
        551: [
            (
                "Two prescribed images",
                bars(histogram(9)),
                "At nine sites the two fixed images leave 720 cycles. The counts show their misses.",
            ),
            (
                "Predicted limit",
                bars([round(exp(-5) * 5**k / factorial(k), 4) for k in range(13)]),
                "The proposed probabilities for zero to twelve misses at large sizes, with mean five for the full law.",
            ),
        ],
        552: [
            (
                "A lasting obstruction",
                ["plot", [[2, 3, 1, 0]], ["image"]],
                "This map swaps the two outer unit gaps. Neither can ever cover the interval.",
            ),
            (
                "Slow but finite",
                ["plot", [[2, 4, 3, 1, 0]], ["image"]],
                "Two gaps are still short after four steps. By six steps both have finished.",
            ),
        ],
    }


def run(large, long):
    for n in range(3, 11 if large else 9):
        exhaustive(n)
    for n in range(5, 202 if large else 40):
        slow(n)
    print("EE-549 explicit construction through", n)
    g = Random(138)
    for n in (12, 48, 192, 768, 3072, 12288):
        if n > 768 and not long:
            break
        if n > 48 and not large:
            break
        samples(n, (3000 if n == 12288 else 4000) if large else 200, g)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    p.add_argument("--long", action="store_true", help="include the largest random trials")
    a = p.parse_args()
    run(a.large or a.long, a.long)
