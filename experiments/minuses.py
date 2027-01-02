"""Alternating sign matrices, interlacing rows and independent matching tests for EE-537 to EE-540."""
import argparse
from collections import defaultdict, Counter
from itertools import combinations, product


def below(b):
    def gen(a):
        if len(a) == len(b) - 1:
            yield a
            return
        j = len(a)
        for x in range(max(b[j], a[-1] + 1 if a else b[0]), b[j + 1] + 1):
            yield from gen(a + (x,))

    yield from gen(())


def dist(n):
    S = {tuple(range(n)): {0: 1}}
    for r in reversed(range(1, n)):
        T = defaultdict(Counter)
        for b, m in S.items():
            for a in below(b):
                z = len(set(a) - set(b))
                row = T[a]
                for d, c in m.items():
                    row[d + z] += c
        S = T
    K = (n - 1) ** 2 // 4
    return [[S[j,].get(d, 0) for d in range(K + 1)] for j in range(n)]


def det(A):
    if len(A) == 1:
        return A[0][0]
    return sum(
        v * (-1) ** j * det([r[:j] + r[j + 1 :] for r in A[1:]]) for j, v in enumerate(A[0]) if v
    )


def minors(n):
    V = dist(n)[: (n + 1) // 2]
    for d in (2, 3):
        for idx in combinations(range(len(V)), d):
            for J in combinations(range(len(V[0])), d):
                M = [[V[i][j] for j in J] for i in idx]
                if d == 2:
                    z = M[0][0] * M[1][1] - M[1][0] * M[0][1]
                else:
                    (a, b, c), (f, g, h), (x, y, z) = M
                    z = a * (g * z - h * y) + b * (h * x - f * z) + c * (f * y - g * x)
                assert z >= 0, (n, idx, J, M, z)
    if n == 8:
        M = [w[7:11] for w in V]
        assert det(M) == -923457975
        print("EE-537 order four", M, det(M))
    return sum(map(sum, V)) * 2 - (sum(V[-1]) if n % 2 else 0)


def sets(n):
    S = {tuple(range(n)): {0: 1}}
    for r in reversed(range(1, n)):
        T = defaultdict(dict)
        for b, M in S.items():
            for a in below(b):
                z = sum(1 << (n * r + j) for j in a if j not in b)
                W = T[a]
                for p, c in M.items():
                    i = p | z
                    W[i] = W.get(i, 0) + c
        S = T
    A = Counter()
    for t in S.values():
        A.update(t)
    return A


def bits(p):
    while p:
        x = p & -p
        yield x
        p ^= x


def showmask(n, k):
    return [(i // n, i % n) for b in bits(k) for i in [b.bit_length() - 1]]


from functools import lru_cache
from math import factorial


def slots(n, S, cells=None):
    G = [set() for _ in range(n + len(S))]
    L = list(range(n))
    R = list(range(n))
    r = n
    for i in range(n):
        for j in range(n):
            if (i, j) in S:
                L[i] = R[j] = r
                r += 1
            else:
                G[L[i]].add(R[j])
                if cells is not None:
                    cells[L[i], R[j]] = (i, j)
    return G


def feasible(n, S):
    cells = {}
    G = slots(n, S, cells)
    Y = {}

    def push(i, seen):
        for j in G[i]:
            if j in seen:
                continue
            seen.add(j)
            if j not in Y or push(Y[j], seen):
                Y[j] = i
                return True
        return False

    if not all(push(i, set()) for i in sorted(range(len(G)), key=lambda i: len(G[i]))):
        return False
    P = {cells[i, j] for j, i in Y.items()}
    A = [[int((i, j) in P) - int((i, j) in S) for j in range(n)] for i in range(n)]
    for v in A + list(zip(*A)):
        assert [x for x in v if x] == [1, -1] * v.count(-1) + [1]
    return True


def permanent(n, S):
    G = slots(n, S)
    L = sorted(sum(1 << j for j in g) for g in sorted(G, key=len))
    L.sort(key=int.bit_count)

    @lru_cache(None)
    def calc(mask):
        i = mask.bit_count()
        if i == len(L):
            return 1
        t = L[i] & ~mask
        total = 0
        while t:
            v = t & -t
            t -= v
            total += calc(mask | v)
        return total

    a = calc(0)
    calc.cache_clear()
    return a


def board(h):
    return {
        (i, j) for i in range(h + 1, 3 * h + 2) for j in range(h + 1, 3 * h + 2) if (i + j) % 2 == 0
    }


def inspect(h):
    n = 4 * h + 3
    S = board(h)
    assert feasible(n, S)
    boundary = {x for x in S if min(x) == h + 1 or max(x) == 3 * h + 1}
    assert {x for x in S if feasible(n, S - {x})} == boundary
    b = len(boundary)
    t = len(S) - b
    assert b == 4 * h and 8 * t == (b - 2) ** 2 + 4
    print("EE-539 checkerboard", n, len(S), t, b)


def pattern(n, k):
    return {(i, i) for i in range(1, k)} | {(n - 2, n - 2)}


def low(n, k):
    m = n - k - 2
    return (m * m + m + 1) * factorial(m)


def examine(n, total):
    A = sets(n)
    assert sum(A.values()) == total
    hist = Counter()
    mins = {}
    for p, c in A.items():
        k = p.bit_count()
        if 2 <= k <= n - 2:
            mins[k] = min(c, mins.get(k, c))
        t = sum((p ^ x) not in A for x in bits(p))
        b = k - t
        if t:
            assert b >= 2 and 8 * t <= (b - 2) ** 2 + 4, (n, showmask(n, p))
            hist[t] += 1
        if n <= 6:
            assert permanent(n, set(showmask(n, p))) == c
    assert mins == {k: low(n, k) for k in range(2, n - 1)}
    print(
        "EE-538/539 order, masks, matrices, minima, forced histogram", n, len(A), total, mins, hist
    )
    return A


def central(n):
    j = n // 2
    return {(j - 1, j), (j, j - 1)}


def pairs(n, A):
    count = permanent(n, central(n))
    pts = list(product(range(1, n - 1), repeat=2))
    assert count > 0
    for i, j in pts:
        assert permanent(n, {(i, j)}) == i * j * (n - 1 - i) * (n - 1 - j) * factorial(n - 3)
    for pair in combinations(pts, 2):
        z = permanent(n, set(pair))
        assert z <= count
        if A is not None:
            assert z == A[sum(1 << (n * i + j) for i, j in pair)]
    print("EE-540 order and peak", n, count)


def run(full):
    for n in range(2, 15 if full else 9):
        total = minors(n)
        A = examine(n, total) if n <= (8 if full else 7) else None
        if 4 <= n <= (10 if full else 7):
            pairs(n, A)
    print("EE-537 minors of orders 2 and 3 through", n)
    for n in range(4, 13 if full else 9):
        for k in range(2, n - 1):
            assert permanent(n, pattern(n, k)) == low(n, k)
    for h in range(1, 7 if full else 4):
        inspect(h)
    S = {(2, 2), (2, 5), (3, 3), (4, 2), (4, 5)}
    assert permanent(8, S) == 96 and not feasible(8, S - {(3, 3)})
    assert permanent(7, {(2, 2), (3, 3)}) == 648 and permanent(7, central(7)) == 720


def grid(n, S, U=()):
    return [
        "grid",
        [
            "".join("-" if (i, j) in U else "+" if (i, j) in S else "." for j in range(n))
            for i in range(n)
        ],
    ]


def examples():
    D = dist(6)

    def bars(row):
        return ["bars", row, list(map(str, range(len(row)))), [row.index(max(row))]]

    A = board(3)
    return {
        537: [
            (
                "Against the edge",
                bars(D[0]),
                "Size six. Counts by number of minuses when the top 1 is at the left edge.",
            ),
            (
                "Toward the middle",
                bars(D[2]),
                "Move the top 1 two columns to the right. The distribution shifts toward more minuses.",
            ),
        ],
        538: [
            (
                "Two corners",
                grid(7, pattern(7, 2)),
                "Only the two marked entries must be negative. There are 78 completions.",
            ),
            (
                "One more diagonal mark",
                grid(7, pattern(7, 3)),
                "The extra mark leaves 14 completions.",
            ),
        ],
        539: [
            (
                "A crowded center",
                grid(7, board(1), {(3, 3)}),
                "Each gold minus can be dropped individually. The red minus must stay.",
            ),
            (
                "Twenty-five marks",
                grid(15, A, {(i, j) for i, j in A if min(i, j) > 4 and max(i, j) < 10}),
                "The twelve marks on the square boundary are individually removable. All thirteen interior marks are forced.",
            ),
        ],
        540: [
            (
                "On the diagonal",
                grid(7, {(2, 2), (3, 3)}),
                "These are the only negative cells. There are 648 choices of the positive entries.",
            ),
            (
                "Across the diagonal",
                grid(7, central(7)),
                "Switch the columns of the two marks and the count rises to 720.",
            ),
        ],
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    run(p.parse_args().large)
