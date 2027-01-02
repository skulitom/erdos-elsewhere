"""Finite checks for EE-505 to EE-508. Pass --large for the full ranges in the notes."""
import argparse
from itertools import product
from math import comb


def shift(m, r):
    a, b, c, d = m
    return a * (r - 1) + b, a * (r - 2) + b, c * (r - 1) + d, c * (r - 2) + d


unit = (1, 0, 0, 1)


def nd(C):
    # Entrywise dominance survives multiplication on the right by any D(r).
    # Decreasing lexicographic order already checks the first entry.
    ans = {}
    for M, w in sorted(C.items(), reverse=True):
        a, b, c, d = M
        if any(f >= b and g >= c and h >= d for e, f, g, h in ans):
            continue
        ans[M] = w
    return ans


def tr(M):
    return abs(M[0] + M[3])


def rate(v):
    M = unit
    for j in v:
        M = shift(M, j)
    return tr(M)


def aim(n):
    L = 2 * (n // 8 + (n % 8 >= 2))
    return tuple((j + 1) * n // L - j * n // L for j in range(L))


def raw(w):
    a, b, c, d = unit
    for x in w:
        if not x:
            a, b, c, d = a, b + a, c, d + c
        else:
            a, b, c, d = a - b, b, c - d, d
    return (a, b, c, d)


def solve(n):
    S = {(0, 0): {unit: ()}}
    for t in range(1, n + 1):
        for p in (0, 1):
            C = {
                shift(m, r): w + (r,)
                for r in range(2, t + 1)
                for m, w in S.get((t - r, 1 - p), {}).items()
            }
            S[t, p] = nd(C)
        # Delete j alternating triples, leaving j copies of ABA at the seam.
        U = max(
            2,
            max(
                (tr(M) for j in range(t // 3 + 1) for M in S.get((t - 3 * j, j % 2), {})), default=0
            ),
        )
        if t <= 16:
            assert U == max(tr(raw(w)) for w in product(range(2), repeat=t))
        if t >= 12:
            assert U == rate(aim(t)), (t, U, rate(aim(t)))
        if t in (19, 20, 25, 26, 27, 42, n):
            print("EE-505", t, U, aim(t))


def wall(k, h):
    return (h + 1, h + 1) + (h, h + 1) * (k - 1) + (h, h) + (h + 1, h) * (k - 1)


def walls(K, h):
    states = {(0, 0): {unit: ()}}
    for r in range(1, 2 * K + 1):
        T = {}
        for (u, v), C in states.items():
            for x, y in product(range(2), repeat=2):
                if u + x > K or v + y > K:
                    continue
                Q = T.setdefault((u + x, v + y), {})
                for m in C:
                    Q[shift(shift(m, h + x), h + y)] = None
        states = {k: nd(v) for k, v in T.items()}
        if r % 2 == 0:
            k = r // 2
            t = max(map(tr, states[k, k]))
            assert t == rate(wall(k, h)), (k, h, t, rate(wall(k, h)))
    print("EE-507", h, "through", K, t)


def compute(R, total):
    S = {(0, 0): {unit: ()}}
    for r in range(1, R + 1):
        T = {}
        for (u, v), C in S.items():
            for i in range(u, total + 1):
                for j in range(v, total + 1):
                    if i + j > total:
                        continue
                    Q = T.setdefault((i, j), {})
                    for m, w in C.items():
                        Q[shift(shift(m, 2 + i - u), 2 + j - v)] = w + (2 + i - u, 2 + j - v)
        S = {k: nd(v) for k, v in T.items()}
        for (i, j), C in S.items():
            t, w = max((a + d, w) for (a, b, c, d), w in C.items())
            assert all(max(w[z::2]) - min(w[z::2]) <= 1 for z in (0, 1)), (r, i, j, t, w)
            if (r, i, j) == (4, 1, 2):
                assert t == 86
    print("EE-506", R * comb(total + 2, 2), "budget triples")


def returns(K):
    # In PSL(2,Z), S=ABA and T=(AB)^{-1} have orders 2 and 3.
    # The labels are TS and ST. State 0 is between labels.
    L = 12 * K
    one = (1, 0, 0, 0, 1, 0, 0, 0, 1)

    def mul(P, Q):
        a, b, c, d, e, f, g, h, i = P
        x, y, z, u, v, w, r, s, t = Q
        return (
            a * x + b * u + c * r,
            a * y + b * v + c * s,
            a * z + b * w + c * t,
            d * x + e * u + f * r,
            d * y + e * v + f * s,
            d * z + e * w + f * t,
            g * x + h * u + i * r,
            g * y + h * v + i * s,
            g * z + h * w + i * t,
        )

    def add(P, Q):
        return tuple(x + y for x, y in zip(P, Q))

    # Each initial state has at most two choices per pulse, so packing
    # coefficients into fixed-width blocks cannot cause a carry.
    base = 1 << (6 * K + 4)
    T = (0, base, 0, 0, 0, 0, 1, 0, 0)
    S = (0, 0, 1, 1, 0, 0, 0, 0, 0)
    zero = (0,) * 9

    def conv(a, b, n):
        out = zero
        for i in range(n + 1):
            if a[i] != zero and b[n - i] != zero:
                out = add(out, mul(a[i], b[n - i]))
        return out

    A = [one]
    B = [one]
    C = [one]
    f = [zero]
    g = [zero]
    h = [mul(mul(T, one), T)]
    u = [zero]
    for n in range(1, L + 1):
        f.append(mul(mul(S, B[n - 2]), S) if n >= 2 else zero)
        g.append(mul(conv(h, A, n - 3), T))
        u.append(add(f[n], g[n]))
        A.append(zero)
        B.append(zero)
        C.append(zero)
        A[n] = conv(f, A, n)
        B[n] = conv(g, B, n)
        C[n] = conv(u, C, n)
        h.append(mul(mul(T, A[n]), T))
        if n % 12 == 0:
            N = n // 2
            v = C[n][0]
            p = []
            for i in range(N + 1):
                v, x = divmod(v, base)
                p.append(x)
            assert not v and p == p[::-1]
            k = N // 6
            assert min(i for i, x in enumerate(p) if x) == k + 1
            assert p[k + 1] * (k + 1) == 6 * comb(2 * k - 2, k - 1)
            assert all(bool(p[j]) == (k + 1 <= j < 5 * k) for j in range(N + 1))
            if k <= 2:
                direct = [0] * (N + 1)
                for w in product((0, 1), repeat=N):
                    if raw(w) in [unit, (-1, 0, 0, -1)]:
                        direct[w.count(0)] += 1
                assert p == direct
            fails = [
                j
                for j in range(k + 2, 5 * k - 1)
                if p[j] ** 2 * j * (N - j) <= p[j - 1] * p[j + 1] * (j + 1) * (N - j + 1)
            ]
            assert bool(fails) == (k < 5)
            if k <= 5 or k == K:
                print("EE-508", k, sum(p), "violations", fails, "middle", p[3 * k - 2 : 3 * k + 1])


def examples():
    def bars(v):
        return ["bars", list(map(int, v)), list("AB" * (len(v) // 2))]

    return {
        505: [
            ("25 pulses", bars("444445"), "Five runs of four and one of five give score 3482."),
            (
                "26 pulses",
                bars("33343334"),
                "The extra pulse changes the number of runs. Eight runs now give 4622.",
            ),
        ],
        506: [
            (
                "Opposite long B runs",
                ["ribbon", ["23222332", "22232233"]],
                "Each row gives eight lengths, alternating A and B. Both score 76.",
            ),
            (
                "Move the second long B run",
                ["ribbon", ["23232232"]],
                "Positions two and four now hold the long B runs. The score rises to 86.",
            ),
        ],
        507: [
            (
                "Repeat four lengths",
                ["ribbon", ["33223322"]],
                "Four equal-neighbor pairs on the circle. Score 167.",
            ),
            (
                "Keep two breaks",
                ["ribbon", ["33232232"]],
                "Only the first two and the fifth and sixth lengths agree with a neighbor. Score 178.",
            ),
        ],
        508: [
            (
                "Six pulses",
                ["bars", [20, 10, 20], ["2", "3", "4"], [1]],
                "Return probabilities in percent at the three possible A counts with returns.",
            ),
            (
                "Thirty pulses",
                [
                    "bars",
                    [
                        round(100 * x / comb(30, j), 5)
                        for j, x in enumerate([837660, 1105215, 1180102, 1105215, 837660], 13)
                    ],
                    list(map(str, range(13, 18))),
                    [2],
                ],
                "Percent returning near the center. The probability at 15 now beats its neighbors by a narrow margin.",
            ),
        ],
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    big = p.parse_args().large
    solve(256 if big else 44)
    compute(12 if big else 5, 17 if big else 7)
    for h in range(2, 10 if big else 6):
        walls(12 if big else 5, h)
    for k in range(1, 15):
        assert rate(wall(k + 2, 2)) == 14 * rate(wall(k + 1, 2)) - rate(wall(k, 2)) - 2
    returns(48 if big else 9)
