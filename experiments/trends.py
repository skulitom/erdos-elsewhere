"""Bridge slopes by exact rank and cross multiplication. Use --large through 20 steps."""
import argparse
from fractions import Fraction as F
from itertools import combinations


def walks(n):
    for inds in combinations(range(2 * n), n):
        w = [-1] * (2 * n)
        for i in inds:
            w[i] = 1
        yield tuple(w)


def heights(w):
    h = [0]
    for x in w:
        h.append(h[-1] + x)
    return h


def show(w):
    return "".join("U" if x == 1 else "D" for x in w)


def ramp(n):
    return (-1,) * (n // 2) + (1,) * n + (-1,) * (n - n // 2)


def slopes(w):
    h = heights(w)
    n = len(w)
    return [F(h[j] - h[i], j - i) for i in range(n) for j in range(i + 1, n + 1)]


def med(v):
    return sorted(v)[(len(v) - 1) // 2]


def positive(w):
    h = heights(w)
    return sum(x < y for i, y in enumerate(h) for x in h[:i])


def poscuts(w):
    from collections import Counter

    h = heights(w)
    N = len(w)
    T = N * (N + 1) // 2
    freq = Counter(h[:-1])
    lo = {}
    hi = {}
    k = 0
    z = []
    for x in sorted(freq):
        lo[x] = k
        k += freq[x]
        hi[x] = N - k
    P = positive(w)
    for a, b in zip(h, h[1:]):
        z.append(P)
        P += lo[b] - hi[a]
    assert P == z[0]
    return z


def decode(w):
    return tuple(1 if c == "U" else -1 for c in w)


def hist(w, idx, K):
    s = [0] * K
    h = heights(w)
    for j in range(1, len(h)):
        for i in range(j):
            a = h[j] - h[i]
            b = j - i
            if 3 * a >= b:
                s[idx[a, b]] += 1
    for k in range(K - 2, -1, -1):
        s[k] += s[k + 1]
    return s


def passes(w, q, strict):
    h = heights(w)
    n = len(w) // 2
    a = q.numerator
    b = q.denominator
    z = [0] * len(h)
    for j in range(len(h)):
        for i in range(j):
            if b * (h[j] - h[i]) >= a * (j - i) + int(strict):
                z[i] += 1
                z[j] += 1
    return sum(x > n for x in z) > n


def fit(w):
    n = len(w) // 2
    return sum((i - n) * x for i, x in enumerate(heights(w))), sum(
        (i - n) ** 2 for i in range(2 * n + 1)
    )


def draw(w):
    return ["plot", [heights(w)], ["Height"]]


def disagreement():
    return decode("U" * 232 + ("UD" * 15 + "U") * 30 + "D" * 400 + "U" * 138)


def examples():
    w = ramp(5)
    h = heights(w)
    rows = [
        float(med([F(h[j] - h[i], j - i) for j in range(len(h)) if i != j])) for i in range(len(h))
    ]
    z = disagreement()
    a, b = fit(z)
    avg = F(sum(heights(z)), len(z) + 1)
    return {
        241: [
            (
                "One climb",
                draw(ramp(7)),
                "The seven consecutive up-steps give 72 pairs with positive slope.",
            ),
            (
                "A break in the climb",
                draw(decode("DDDUUUUDUUUDDD")),
                "Moving one down-step inside the climb increases that count to 73.",
            ),
        ],
        242: [
            ("Ten steps", draw(w), "Every dot contributes one local median."),
            (
                "Eleven row medians",
                ["bars", rows, [str(i) for i in range(11)], [4, 5]],
                "The middle rank is 1/2. The pooled median is 1/3.",
            ),
        ],
        243: [
            (
                "Move the cut",
                ["bars", poscuts(ramp(4)), list("01234567"), [0, 1, 7]],
                "Three counts exceed 18, half of all pairs.",
            ),
            (
                "Six of twelve",
                [
                    "bars",
                    poscuts(decode("UUUUUDDDUDDD")),
                    [str(i) for i in range(12)],
                    list(range(6, 12)),
                ],
                "The last six cuts clear the threshold of 39.",
            ),
        ],
        244: [
            (
                "Long shallow climb",
                ["plot", [heights(z)[::10]], ["Height"]],
                "Sampled every ten steps. The long middle contributes many positive slopes.",
            ),
            (
                "A falling line",
                [
                    "plot",
                    [
                        heights(z)[::10],
                        [float(avg + F(a, b) * (i - 850)) for i in range(0, 1701, 10)],
                    ],
                    ["Height", "Fit"],
                ],
                "The least-squares line slopes down, about −0.126 per step.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    big = parser.parse_args().large
    for n in range(1, 11 if big else 8):
        vals = sorted({F(u - d, u + d) for u in range(1, n + 1) for d in range(u // 2 + 1)})
        idx = {
            (u - d, u + d): vals.index(F(u - d, u + d))
            for u in range(1, n + 1)
            for d in range(u // 2 + 1)
        }
        ref = hist(ramp(n), idx, len(vals))
        k = (n + 1) // 2
        q = F(k - 1, k + 1)
        if n >= 2:
            assert passes(ramp(n), q, False)
        most = 0
        for w in walks(n):
            assert all(x <= y for x, y in zip(hist(w, idx, len(vals)), ref))
            if 2 <= n <= 8:
                assert not passes(w, q, True)
            if w[0] == 1 and w == max(w[i:] + w[:i] for i in range(2 * n)):
                a = poscuts(w)
                if n <= 6:
                    assert a == [positive(w[i:] + w[:i]) for i in range(2 * n)]
                most = max(most, sum(2 * x > n * (2 * n + 1) for x in a))
        assert most <= n
        print(
            "EE-241 to 243",
            n,
            len(vals),
            "thresholds, row maximum",
            q if 2 <= n <= 8 else "not tested",
            "best cuts",
            most,
        )
    assert positive(ramp(7)) == 72 and positive(decode("DDDUUUUDUUUDDD")) == 73
    for s, expect in [
        ("UUUUUUDDDDDUDUUUDDDDDDUUUD", 14),
        (
            "DUDDUUDUUDDDDUUUUUDUDDDUUUDUUDUUDUUDDDUUDDUDDUUUUDDUUUDUUUDUDDDDDDUDDDDDDUDDDDDDDDDDDUUUUUDUDUDUUUDUDDDDDDUUDUUUUUUUDDUDDUUUUDDDUUUDUUUDUDDUUUUUUUUUUDUDUUDDUUUDUUUUDDUDDDUDDDUDDDDDDDDUUDDDDDDUDUUUUUUD",
            130,
        ),
    ]:
        w = decode(s)
        n = len(w) // 2
        assert not sum(w)
        a = poscuts(w)
        assert a == [positive(w[i:] + w[:i]) for i in range(2 * n)]
        assert sum(2 * x > n * (2 * n + 1) for x in a) == expect
        print("EE-243 witness", expect, "of", 2 * n)
    w = disagreement()
    assert len(w) == 1700 and not sum(w) and positive(w) == 724228
    assert fit(w) == (-51552000, 410139450)
    print("EE-244", positive(w), "positive, least squares", F(*fit(w)))
