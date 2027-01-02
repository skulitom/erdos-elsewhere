"""Count quota histories and distances. Use --large for the stated ranges."""
import argparse
from collections import Counter, defaultdict, deque
from fractions import Fraction


def groups(m, n, low=1):
    if n == 1:
        if m >= low:
            yield (m,)
        return
    for x in range(low, m // n + 1):
        for w in groups(m - x, n - 1, x):
            yield (x,) + w


def ham(v):
    m = sum(v)
    d = len(v)
    J = range(d)
    for t in range(m + 1):
        w = [t * x // m for x in v]
        order = sorted(J, key=lambda i: -(t * v[i] % m))
        for i in order[: t - sum(w)]:
            w[i] += 1
        yield tuple(w)


def f3(a, b, c):
    m = a + b + c
    f = {(0, 0): 1}
    for t in range(1, m + 1):
        w = {}
        x, r = divmod(t * a, m)
        y, s = divmod(t * b, m)
        for X in range(x, x + 1 + (r > 0)):
            for Y in range(y, y + 1 + (s > 0)):
                if abs(m * (t - X - Y) - t * c) < m:
                    w[X, Y] = f.get((X - 1, Y), 0) + f.get((X, Y - 1), 0) + f.get((X, Y), 0)
        f = w
    return f[a, b]


def g3(a, b, c):
    m = a + b + c
    s = 0
    p = 0
    for t in range(1, m + 1):
        i, x = divmod(a * t, m)
        y = b * t % m
        z = c * t % m
        j = i + ((x + y + z) // m > ((y > x) + (z > x)))
        if j < p:
            s += 1
        p = j
    return s


def fair(v):
    m = sum(v)
    d = len(v)
    # Equal sizes have equivalent states up to permutation.
    weights = list(Counter(v).items())
    f = {(0,) * len(weights): 1}
    for t in range(1, m + 1):
        w = defaultdict(int)
        for row, c in f.items():
            r = []
            must = 0
            for j, ((a, k), x) in enumerate(zip(weights, row)):
                l, u = divmod(x, k)
                if (l + 1) * m < t * a + m:
                    r.append((j, k - u))
                if l * m <= t * a - m:
                    must += k - u
                    pick = j
            if must >= 2:
                continue
            for j, mul in r:
                if must == 0 or j == pick:
                    w[row[:j] + (row[j] + 1,) + row[j + 1 :]] += c * mul
        f = w
    return sum(f.values())


def allwords(v):
    m = sum(v)
    d = len(v)
    T = range(d)

    def rec(w, u):
        if len(w) == m:
            yield w
            return
        for i in T:
            y = u[:i] + (u[i] + 1,) + u[i + 1 :]
            if all(abs(y[j] * m - v[j] * (len(w) + 1)) < m for j in T):
                yield from rec(w + (i,), y)

    yield from rec((), (0,) * d)


def metric(v):
    N = sum(v)
    A = list(allwords(v))
    J = {w: i for i, w in enumerate(A)}
    adj = []
    tags = []
    for w in A:
        adj.append(
            [
                J[u]
                for i in range(N - 1)
                if w[i] != w[i + 1] and (u := w[:i] + (w[i + 1], w[i]) + w[i + 2 :]) in J
            ]
        )
        occ = [0] * len(v)
        seen = 0
        tag = 0
        for x in w:
            k = sum(v[:x]) + occ[x]
            occ[x] += 1
            tag |= seen << (k * N)
            seen |= 1 << k
        tags.append(tag)
    best = (Fraction(1), None)
    for i in range(len(A)):
        q = deque([i])
        d = [-1] * len(A)
        d[i] = 0
        while q:
            j = q.popleft()
            if j < i:
                k = (tags[j] ^ tags[i]).bit_count() // 2
                assert d[j] <= 2 * k
                if d[j] * best[0].denominator > k * best[0].numerator:
                    best = (Fraction(d[j], k), (v, A[i], A[j], k, d[j]))
            for h in adj[j]:
                if d[h] == -1:
                    d[h] = d[j] + 1
                    q.append(h)
        assert -1 not in d
    return best


def corridor(r):
    v = (1, 1, 2, 4 * r - 4)
    D = (3,) * (r - 1)

    def word(i, j):
        return D + (i,) + D + (2, 2) + D + (j,) + D

    u, w = word(0, 1), word(1, 0)
    V = set(allwords(v))
    assert u in V and w in V
    V.remove(u)
    q = deque([(u, 0)])
    while q:
        a, d = q.popleft()
        if a == w:
            return d
        for i in range(4 * r - 1):
            if a[i] != a[i + 1]:
                b = a[:i] + (a[i + 1], a[i]) + a[i + 2 :]
                if b in V:
                    V.remove(b)
                    q.append((b, d + 1))


def run(big):
    H = 202 if big else 32
    M = 146 if big else 22
    for m in range(3, H + 1):
        predicted = (m - 1) // 6 - (m % 12 in (8, 10))
        if m >= 5:
            x = 2 - m % 2
            y = (m - x) // 2
            assert g3(x, y, y) == predicted
        for v in groups(m, 3):
            assert g3(*v) <= predicted
            if m <= 24:
                seats = [w[0] for w in ham(v)]
                assert g3(*v) == sum(x > y for x, y in zip(seats, seats[1:]))
        if m <= M:
            top = max(f3(*w) for w in groups(m, 3))
            assert top == max(f3(i, i, m - 2 * i) for i in range(1, (m - 1) // 2 + 1))
            if m % 3:
                q = m // 3
                v = (q, q + 1, q + 1) if m in (5, 14) or m % 12 == 8 else (q, q, m - 2 * q)
                assert top == f3(*v)
    print("EE-509 through", H, "EE-511 through", M)
    L = 35 if big else 13
    for m in range(3, L + 1):
        for d in range(3, m + 1):
            S = m - d + 2
            bottom = min(fair((1,) * (d - 2) + (x, S - x)) for x in range(1, S // 2 + 1))
            for v in groups(m, d):
                c = fair(v)
                assert c >= bottom
                if m <= 7:
                    assert c == sum(1 for _ in allwords(v))
    print("EE-510 through", L)
    limits = (12, 10, 9, 8) if big else (8, 7, 6, 6)
    for d, L in enumerate(limits, 3):
        R = max((metric(v) for m in range(d, L + 1) for v in groups(m, d)), key=lambda a: a[0])
        print("EE-512 districts", d, "through", L, "worst ratio", R[0])
    for r in range(2, 8 if big else 5):
        assert corridor(r) == 8 * r - 3
        print("EE-512 four blocks", r, 4 * r + 1, 8 * r - 3)


def examples():
    def bars(m):
        a = 1 if m % 2 else 2
        b = (m - a) // 2
        s = [w[0] for w in ham((a, b, b))]
        return ["bars", s, list(map(str, range(m + 1))), [t for t in range(m) if s[t] > s[t + 1]]]

    return {
        509: [
            (
                "One person against two threes",
                bars(7),
                "Seats of district one as the assembly grows. The highlighted seat vanishes at size four.",
            ),
            (
                "One person against two sixes",
                bars(13),
                "Losses now occur after sizes five and seven.",
            ),
        ],
        510: [
            (
                "Six people",
                [
                    "bars",
                    [fair(v) for v in [(1, 1, 4), (1, 2, 3), (2, 2, 2)]],
                    ["114", "123", "222"],
                    [1],
                ],
                "Each digit is a district size. The low count is 16 orders.",
            ),
            (
                "Eight people",
                [
                    "bars",
                    [fair(v) for v in groups(8, 4)],
                    ["".join(map(str, v)) for v in groups(8, 4)],
                    [1],
                ],
                "Two singletons, a pair and a district of four give just 128 orders.",
            ),
        ],
        511: [
            (
                "Nine people",
                ["bars", [216, 220], ["333", "225"], [1]],
                "Three equal districts force one of each in every complete block of three seats.",
            ),
            (
                "A change at fourteen",
                ["bars", [7056, 7200], ["446", "455"], [1]],
                "Here the most equal split wins by 144.",
            ),
        ],
        512: [
            (
                "Trading two singletons",
                ["ribbon", ["2302313", "2312303"]],
                "The two symbols 0 and 1 need to pass one another. Both direct first moves fail.",
            ),
            (
                "Where the shortcuts fail",
                ["ribbon", ["232 0313", "23021 33"]],
                "Read up to each gap. Above, district 2 has two seats too early. Below, district 3 still has only one after five seats.",
            ),
            (
                "Reverse the middle pair",
                ["ribbon", ["2302313", "2303213", "2330213", "2332013"]],
                "Swap at boundaries 3, 2, 3 counting from zero.",
            ),
            (
                "Four more legal moves",
                ["ribbon", ["2332103", "2331203", "2313203", "2312303"]],
                "After crossing, return the two middle letters to their original order.",
            ),
        ],
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    run(p.parse_args().large)
