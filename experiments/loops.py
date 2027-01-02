"""A marked loop. Use --large for all four searches from the notes."""
import argparse
from itertools import combinations, accumulate


def sharp(a, b, c):
    return 2 * max(a, b, c) ** 2 < a * a + b * b + c * c


# EE-501. Compress repeated weights until every pair belongs to an acute triple.
# On a doubled circle the marks then alternate with their antipodes.
def paired(m):
    step = 2 - (m % 2)
    found = {}

    def go(H, left):
        if left == 0:
            if len(H) < 3 or len(H) % 2 == 0:
                return
            x, y = H[0], H[-1]
            if not sharp(x + y, m - x, m - y):
                return
            if H > min(H[i:] + H[:i] for i in range(len(H))):
                return
            V = list(accumulate(H + H, initial=0))[:-1:2]
            triples = [
                (i, j, k) for i, j, k in combinations(V, 3) if sharp(j - i, k - j, 2 * m - k + i)
            ]
            if len({e for t in triples for e in combinations(t, 2)}) * 2 == len(H) * (len(H) - 1):
                found.setdefault((len(H), len(triples)), H)
            return
        for x in range(H[0] if H else step, left + 1, 2):
            if not H or sharp(x + H[-1], m - x, m - H[-1]):
                go(H + [x], left - x)

    go([], m)
    return found


def bound(m):
    q, r = divmod(m, 5)
    return 5 * q**3 + 3 * r * q * q + [0, 0, 2, 5, 9][r] * q + [0, 0, 0, 1, 2][r]


def pent(w):
    return sum(x * w[(i + 1) % 5] * w[(i + 3) % 5] for i, x in enumerate(w))


def split(n, k=5):
    if k == 1:
        yield [n]
    else:
        for i in range(n + 1):
            for tail in split(n - i, k - 1):
                yield [i] + tail


def first(M, N):
    for m in range(3, M + 1):
        assert set(paired(m)) <= {(3, 1), (5, 5)}
    for n in range(3, N + 1):
        q, r = divmod(n, 5)
        w = [q] * 5
        for i in [0, 3, 1, 2, 4][:r]:
            w[i] += 1
        assert max(map(pent, split(n))) == bound(n) == pent(w)
        P = [100 * n * j + i for j, a in enumerate(w) for i in range(a)]
        assert sum(sharp(j - i, k - j, 500 * n - k + i) for i, j, k in combinations(P, 3)) == bound(
            n
        )
    print("EE-501 supporting grids through", M, "and weights through", N)


# EE-502. Enumerate necklaces via periodic prefixes.
def necklaces(n, m):
    g = [1] * (n + 1)

    def rec(j, p, left):
        if j > n:
            if left == 0 and n % p == 0:
                yield tuple(accumulate(g[1:n], initial=0))
            return
        bot = g[j - p]
        top = left - (n - j) * g[1]
        for x in range(max(bot, left if j == n else 1), top + 1):
            g[j] = x
            yield from rec(j + 1, p if x == bot else j, left - x)

    yield from rec(1, 1, m)


def peak(L, k):
    m = 3 * L
    H = [
        [max(0, m - 2 * i) * max(0, m - 2 * j) * max(0, 2 * (i + j) - m) for j in range(m)]
        for i in range(m)
    ]

    def score(P):
        return sum(H[j - i][t - j] for i, j, t in combinations(P, 3))

    val = k**3 * L * (L * L - k * k + 1)
    S = tuple(j * L + i for j in range(3) for i in range(k))
    assert score(S) == val
    n = hits = 0
    for v in necklaces(3 * k, m):
        n += 1
        u = score(v)
        assert u <= val, (L, k, u, v)
        hits += int(u == val)
    assert hits == 1
    print("EE-502 L,k,necklaces,record", L, k, n, val)


def canonical(p, m):
    G = tuple(y - x for x, y in zip(p, p[1:] + (p[0] + m,)))
    return G == min(a[i:] + a[:i] for a in (G, G[::-1]) for i in range(len(p)))


def triples(m):
    for i, j, k in combinations(range(m), 3):
        a, b, c = j - i, k - j, m - k + i
        yield (
            (i, j, k),
            int(2 * max(a, b, c) ** 2 < a * a + b * b + c * c),
            max(0, (m - 2 * a) * (m - 2 * b) * (m - 2 * c)),
        )


# EE-503. Bit j in a mask represents site j.
def free(m):
    F = [[0] * m for _ in range(m)]
    for (i, j, k), a, h in triples(m):
        if a:
            F[i][j] |= 1 << k
            F[i][k] |= 1 << j
            F[j][k] |= 1 << i
    best = tuple(range(m // 2 + 1))
    count = 0

    def rec(P, S):
        nonlocal best, count
        count += 1
        while len(P) + S.bit_count() > len(best):
            bit = S & -S
            i = bit.bit_length() - 1
            S -= bit
            Y = S
            for j in P:
                Y &= ~F[j][i]
            Q = P + (i,)
            if len(Q) > len(best):
                best = Q
            rec(Q, Y)

    rec((0,), (1 << m) - 2)
    assert len(best) == m // 2 + 1 + (m == 12)
    assert not any(sharp(j - i, k - j, m - k + i) for i, j, k in combinations(best, 3))
    return len(best), count


# EE-504. Only power sum ties need a full multiset comparison.
def small(m):
    T = {z: h for z, a, h in triples(m)}

    def moment(t):
        return (t, t * t, t * t * t)

    M = []
    for i in range(m):
        L = [T[tuple(sorted((0, i, k)))] for k in range(m) if i and k != i and k]
        M.append(tuple(sum(x**j for x in L) for j in (1, 2, 3)))
    seen = {}
    n = 0

    def deck(P):
        return sorted(T[z] for z in combinations(sorted(set(range(m)) - set(P)), 3))

    for a in range(1, m // 4 + 1):
        for b in range(a, m - 3 * a + 1):
            for c in range(a, m - b - 2 * a + 1):
                P = (0, a, a + b, a + b + c)
                if not canonical(P, m):
                    continue
                n += 1
                D = [M[j - i] for i, j in combinations(P, 2)]
                G = [moment(T[z]) for z in combinations(P, 3)]
                key = tuple(sum(x[j] for x in D) - sum(x[j] for x in G) for j in range(3))
                for Q in seen.get(key, []):
                    assert deck(P) != deck(Q), (m, P, Q)
                seen.setdefault(key, []).append(P)
    h = m // 2
    C = (2 * h - 2, 2 * h - 1, 2 * h)
    if h >= 5:
        assert deck(C + (h, h - 1)) == deck(C + (h, h - 2))
    return n


def examples():
    def loop(n, P, T=()):
        edges = [[i, (i + 1) % n, 0] for i in range(n)]
        if T:
            edges.extend([[j, T[(i + 1) % 3], 1] for i, j in enumerate(T)])
        return [
            "circle",
            [str(i) if i in P else "" for i in range(n)],
            edges,
            [1 if i in T else 0 if i in P else 4 for i in range(n)],
        ]

    return {
        501: [
            (
                "One of five triples",
                loop(5, range(5), [0, 1, 3]),
                "The gold vertices give pieces 1, 2 and 2 along the loop. Their chords only indicate the choice of cuts.",
            ),
            (
                "Double each bunch",
                ["bars", [36, 40], ["thirds", "fifths"], [1]],
                "For ten marks, tight bunches of 4, 3 and 3 give 36 successes. Five pairs give 40.",
            ),
        ],
        502: [
            (
                "Three runs of two",
                loop(12, [0, 1, 4, 5, 8, 9], [0, 5, 9]),
                "The chosen marks give lengths 5, 4 and 3. Their integer score is 48. The eight positive scores sum to 416.",
            ),
            (
                "Spread the six marks out",
                loop(12, range(0, 12, 2), [0, 4, 8]),
                "Only two triples score, each worth 64.",
            ),
        ],
        503: [
            (
                "Twelve sites",
                loop(12, [0, 1, 3, 4, 6, 7, 9, 10]),
                "Take two out of every three sites. None of the 56 triples produces an acute triangle.",
            ),
            (
                "A ninth mark",
                loop(12, [0, 1, 2, 3, 4, 6, 7, 9, 10], [0, 2, 7]),
                "Adding site 2 lets a player cut off lengths 2, 5 and 5.",
            ),
        ],
        504: [
            (
                "Three adjacent pairs missing",
                loop(11, [0, 1, 2, 3, 6, 7]),
                "The five missing sites form a pair and a run of three.",
            ),
            (
                "Two adjacent pairs missing",
                loop(11, [0, 1, 2, 4, 6, 7]),
                "Move the mark at 3 to 4. The new shape has precisely the same readings.",
            ),
            (
                "Both area lists",
                ["bars", [12, 3, 3, 1, 1], ["0", "9", "21", "25", "45"]],
                "The heights count the triples producing each integer reading. Multiply the labels by 11/16 to get squared areas.",
            ),
        ],
    }


def run(large):
    first(80 if large else 21, 40 if large else 15)
    for L in range(2, 10 if large else 7):
        for k in range(1, L // 2 + 1):
            peak(L, k)
    lim = 42 if large else 25
    totals = [free(m)[0] for m in range(5, lim + 1)]
    print("EE-503 starting at five sites", totals)
    checked = sum(small(m) for m in range(9, 80 if large else 26, 2))
    if large:
        assert checked == 101265
    print("EE-504 patterns checked", checked)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    run(p.parse_args().large)
