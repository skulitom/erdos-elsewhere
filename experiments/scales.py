"""Exact interval search, circular plans and report counts for EE-109 to EE-112.
Use --large to extend the partition and endpoint searches.
"""
import sys
from functools import cache
from itertools import combinations, product


def masks(n, worlds):
    tests = []
    for a in range(n):
        for b in range(a + 1, n + 1):
            tests.append(
                tuple(
                    sum(1 << i for i, p in enumerate(worlds) if sum(a <= x < b for x in p) == k)
                    for k in range(3)
                )
            )
    return tests


def tree(n, split=False):
    W = list(product(range(n), range(n, 2 * n))) if split else list(combinations(range(n), 2))
    tests = masks(n * (1 + split), W)

    @cache
    def ok(M, d):
        if M.bit_count() <= 1:
            return True
        if M.bit_count() > 3**d:
            return False
        T = set()
        for test in tests:
            sizes = tuple(
                sorted((M & m for m in test), key=lambda x: (x.bit_count(), x), reverse=True)
            )
            a = sizes[0].bit_count()
            if a <= 3 ** (d - 1) and a < M.bit_count():
                T.add(sizes)
        for sub in sorted(T, key=lambda x: tuple(k.bit_count() for k in x)):
            if all(ok(m, d - 1) for m in sub):
                return True
        return False

    d = 0
    M = (1 << len(W)) - 1
    while not ok(M, d):
        d += 1
    ok.cache_clear()
    return d


def batches(n, t, d):
    W = list(combinations(range(n), 2))
    S = (1 << len(W)) - 1
    tests = masks(n, W)
    tests = sorted(set(tuple(sorted(p)) for p in tests if S not in p))
    plans = set()
    for choices in combinations(tests, t):
        parts = (S,)
        for row in choices:
            parts = tuple(x & y for x in parts for y in row if x & y)
        plans.add(tuple(sorted(parts, key=lambda x: (-x.bit_count(), x))))
    plans = sorted(plans, key=lambda p: tuple(x.bit_count() for x in p))
    cap = max(map(len, plans))

    @cache
    def ok(M, k):
        if M.bit_count() <= 1:
            return True
        if M.bit_count() > cap**k:
            return False
        for p in plans:
            if all(ok(M & x, k - 1) for x in p):
                return True
        return False

    return ok(S, d)


from itertools import combinations


def optimum(h, m, upper):
    n = h * m

    def runs(B):
        return (B & ~((B >> 1) | ((B & 1) << (n - 1)))).bit_count()

    choices = [[] for _ in range(n)]
    for p in combinations(range(n), h):
        a = sum(1 << i for i in p)
        if runs(a) < h:
            continue
        price = n - max(j - i for i, j in zip(p, p[1:] + (p[0] + n,))) - 2 * (h - 1)
        if price <= upper:
            choices[p[0]].append((price, a, p))
    for row in choices:
        row.sort()

    def rec(S, masks, P, u):
        if len(P) == m:
            return P
        i = (S & -S).bit_length() - 1
        for d, a, p in choices[i]:
            if d > u:
                break
            if a & S == a:
                new = [a | t for t in masks]
                if all(t.bit_count() == n or runs(t) >= h for t in new):
                    v = rec(S ^ a, masks + new, P + [p], u - d)
                    if v:
                        return v

    for b in range(upper + 1):
        P = rec((1 << n) - 1, [0], [], b)
        if P:
            return b, P


def partitions(left, k, n, prior=()):
    if not left:
        yield prior
        return
    for c in combinations(left[1:], k - 1):
        a = (left[0],) + c
        if any((y - x) == 1 for x, y in zip(a, a[1:] + (a[0] + n,))):
            continue
        yield from partitions(tuple(i for i in left if i not in a), k, n, prior + (a,))


def count(P, n, k):
    sig = [sum((k + 1) ** l for l, (i, j) in enumerate(P) if i <= x < j) for x in range(n)]
    if len(set(sig)) < n:
        return 0
    return len({sum(s) for s in combinations(sig, k)})


def readings(q):
    row = [count(P, 2 * q, q) for P in partitions(tuple(range(2 * q)), 2, 2 * q)]
    return min(v for v in row if v), max(row)


def check_wire(h, m, P):
    n = h * m
    arcs = []
    for c in P:
        edges = [(y - x, x) for x, y in zip(c, c[1:] + (n + c[0],))]
        edges.remove(max(edges))
        arcs += edges
    worlds = list(combinations(range(n), h - 1))
    assert len(arcs) == (h - 1) * m
    reports = {tuple(sum((i - x) % n < d for i in w) for d, x in arcs) for w in worlds}
    assert len(reports) == len(worlds)
    return sum(d for d, x in arcs)


def examples():
    p = optimum(4, 4, 2)[1]

    def picture(links):
        a = [0] * 16
        edges = []
        for j, group in enumerate(p):
            for i in group:
                a[i] = j
            pairs = list(zip(group, group[1:] + group[:1]))
            pairs.remove(max(pairs, key=lambda z: (z[1] - z[0]) % 16))
            if links:
                edges.extend((x, y, j) for x, y in pairs)
        return ["circle", [str(i) for i in range(16)], edges, a]

    half = [(0, 4), (1, 5), (2, 6), (3, 7)]
    return {
        109: [
            (
                "A cut of four",
                ["bars", [10, 20, 6], ["0", "1", "2"], [1]],
                "Of 36 possible pairs in a row of nine, 20 give the middle answer when we weigh four coins.",
            ),
            (
                "Optimal depth",
                ["bars", [tree(n) for n in range(3, 10)], list(map(str, range(3, 10))), [6]],
                "The row size runs from three to nine. Each bar is the smallest worst-case number of adaptive interval tests.",
            ),
        ],
        110: [
            (
                "Sixteen gaps",
                picture(False),
                "The four colors partition the gaps into classes of four. Each color recurs at nonadjacent positions.",
            ),
            (
                "Twelve arc tests",
                picture(True),
                "Each line joins the endpoints of a measured short arc. The ten lengths of two and two lengths of three cost 26 in total.",
            ),
        ],
        111: [
            (
                "First round",
                ["ribbon", ["AAAABBBBCCCC", "1111        ", "    2222    "]],
                "Two tests count the first and second four-coin blocks. Subtract both readings from two to recover the third count.",
            ),
            (
                "One in each",
                ["ribbon", ["AAAABBBB", "11  22  ", "1   2   "]],
                "With one heavy coin in each block, bisect both blocks. In the illustrated branch both are in the left halves, so the last two tests weigh single coins.",
            ),
        ],
        112: [
            (
                "Opposite pairs",
                ["ribbon", ["HH..HH..", "H.H.H.H.", "H..HH..H"]],
                "Each length-four window contains two Hs in every row, including the windows crossing the seam.",
            ),
            (
                "Single-coin signatures",
                [
                    "ribbon",
                    ["".join("1" if a <= i < b else "0" for i in range(8)) for a, b in half],
                ],
                "Each row is a test. Reading down each column gives eight distinct signatures for a single heavy coin.",
            ),
        ],
    }


if __name__ == "__main__":
    large = "--large" in sys.argv
    data = [tree(n) for n in range(3, 13)]
    print("EE-109, sizes 3 to 12", data)
    assert data == [2, 3, 4, 4, 5, 5, 5, 6, 6, 6] and tree(9, True) == 6
    for m in range(3, 9 if large else 6):
        b, P = optimum(4, m, m - 2)
        assert b == m - 2 and check_wire(4, m, P) == 6 * m + b
        print("EE-110, groups and minimum cost", m, 6 * m + b)
    for n in (9, 12) if large else (9,):
        assert batches(n, 2, 3)
        print("EE-111, two tests per round suffice for", n)
    for q in range(2, 7 if large else 6):
        v = readings(q)
        assert v == ((3**q + 1) // 2, [5, 16, 48, 162, 544][q - 2])
        print("EE-112, q and range", q, v)
