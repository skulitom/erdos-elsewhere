"""Domino tilings, EE-084 to EE-087. Run with --large for all quoted board sizes."""
import sys
from collections import Counter
from functools import cache


# Scan row by row. A 1 in the orientation mask means vertical.
def tilings(n, m):
    def rec(i, x, v):
        while i < n * m and x >> i & 1:
            i += 1
        if i == n * m:
            yield v
            return
        if i % m + 1 < m and not x >> (i + 1) & 1:
            yield from rec(i + 2, x | 3 << i, v)
        if i + m < n * m and not x >> (i + m) & 1:
            bits = (1 + (1 << m)) << i
            yield from rec(i + 1, x | bits, v | bits)

    return list(rec(0, 0, 0))


def moves(n, m, L):
    f = [(3 | (3 << m)) << (i * m + j) for i in range(n - 1) for j in range(m - 1)]
    s = set(L)
    return {a: [b for b in f if (a & b in (0, b)) and a ^ b in s] for a in L}


def parallel(M, t):
    w = [0]
    for b in M[t]:
        w.extend([x | b for x in w if not x & b])
    return [t ^ y for y in w[1:]]


def diameter(n, m, L):
    M = moves(n, m, L)
    ids = {t: i for i, t in enumerate(L)}
    G = [[ids[u] for u in parallel(M, t)] for t in L]
    seen = [1 << i for i in range(len(L))]
    U = (1 << len(L)) - 1
    r = 0
    while True:
        hits = []
        for v, adj in zip(seen, G):
            if v != U:
                for i in adj:
                    v |= seen[i]
                    if v == U:
                        break
            hits.append(v)
        assert hits != seen
        r += 1
        if min(hits) == U:
            i = next(i for i, v in enumerate(seen) if v != U)
            j = (U ^ seen[i]).bit_length() - 1
            return r, L[i], L[j]
        seen = hits


def sensors(n, m, L, k):
    full = (1 << m) - 1

    def choose(rows, seen, used):
        if len(rows) == n:
            mask = sum((full ^ v) << (i * m) for i, v in enumerate(rows))
            if len(set(t & mask for t in L)) == len(L):
                return mask
            return
        for a in range(full + 1):
            b = used + m - a.bit_count()
            # If two adjacent rows both miss the same two columns then a
            # perimeter switch along the 2 x k strip cannot be detected.
            if rows and (a & rows[-1]).bit_count() >= 2:
                continue
            # Similarly a neighboring column pair can be missed at most once.
            adj = a & (a >> 1)
            if adj & seen:
                continue
            r = n - len(rows) - 1
            if b + (r // 2) * (m - 1) + (max(0, a.bit_count() - 1) if r % 2 else 0) > k:
                continue
            mask = choose(rows + [a], seen | adj, b)
            if mask is not None:
                return mask

    return choose([], 0, 0)


def adaptive(n, m, L, depth):
    probes = [sum(1 << j for j, v in enumerate(L) if v >> i & 1) for i in range(n * m)]

    @cache
    def can(s, h):
        count = s.bit_count()
        if count <= 1:
            return True
        if count > 1 << h:
            return False
        candidates = []
        for p in probes:
            a = s & p
            b = s ^ a
            large = max(a.bit_count(), b.bit_count())
            if large <= 1 << (h - 1) and large < count:
                candidates.append(
                    (large, a, b) if a.bit_count() >= b.bit_count() else (large, b, a)
                )
        return any(can(a, h - 1) and can(b, h - 1) for _, a, b in sorted(candidates))

    return can((1 << len(L)) - 1, depth)


def frequencies(n):
    @cache
    def rows(used):
        def fill(j, dom, down):
            if j >= n:
                yield dom, down
            elif (used >> j) & 1:
                yield from fill(j + 1, dom, down)
            else:
                yield from fill(j + 1, dom, down | 1 << j)
                if j + 1 < n and not (used >> (j + 1)) & 1:
                    yield from fill(j + 2, dom | 1 << j, down)

        return list(fill(0, 0, 0))

    # Large integer expansion. Each coefficient < 2^(n*n+1) since each orientation pattern determines its tiling.
    shift = n * n + 1
    dp = {(0, 0): 1}
    for i in range(n):
        nxt = {}
        for (h, u), v in dp.items():
            for g, d in rows(u):
                if d and i + 1 == n:
                    continue
                step = (h & g).bit_count() + (d & (d >> 1)).bit_count()
                nxt[g, d] = nxt.get((g, d), 0) + (v << (step * shift))
        dp = nxt
    coeff = sum(dp.values())
    return [
        coeff >> (shift * i) & ((1 << shift) - 1)
        for i in range((coeff.bit_length() - 1) // shift + 1)
    ]


def examples():
    h = frequencies(6)
    return {
        84: [
            (
                "Inside first",
                ["ribbon", ["HHHHHH", "VHHHHV", "VVHHVV", "VVHHVV", "VHHHHV", "HHHHHH"]],
                "H means horizontal and V means vertical. Only the center can turn in round one.",
            ),
            (
                "Nine rounds",
                ["ribbon", ["VHHHHV", "VVHHVV", "VVVVVV", "VVVVVV", "VVHHVV", "VHHHHV"]],
                "Exactly nine parallel rounds are needed to reach this orientation pattern.",
            ),
        ],
        85: [
            (
                "Checkerboard",
                ["grid", ["*.*.", ".*.*", "*.*.", ".*.*"]],
                "Eight black cells give eight answers.",
            ),
            (
                "Omit one",
                ["grid", ["..*.", ".*.*", "*.*.", ".*.*"]],
                "Seven chosen in this pattern distinguish all 36 tilings.",
            ),
        ],
        86: [
            (
                "Root query",
                ["grid", ["+...", "....", "....", "...."]],
                "Asking about a corner on side four splits the 36 possibilities evenly.",
            ),
            (
                "Budgets",
                ["bars", [32, 36, 64], ["5 bits", "Tiles", "6 bits"]],
                "Five bits cannot identify the tiling. A suitable six-query decision tree can.",
            ),
        ],
        87: [
            (
                "Side four",
                ["bars", frequencies(4)[1:], list(range(1, 7)), [2]],
                "The peak is at three. The bar at four is shorter.",
            ),
            (
                "Side six",
                ["bars", h[1:], list(range(1, len(h))), [8]],
                "The score of nine occurs 1,476 times.",
            ),
        ],
    }


if __name__ == "__main__":
    large = "--large" in sys.argv
    for n in (2, 4, 6) if large else (2, 4):
        L = tilings(n, n)
        assert len(L) == len(set(L))
        r, a, b = diameter(n, n, L)
        assert r == 2 * n - 3
        print(n, "tilings", len(L), "parallel diameter", r)
        cost = n * n // 2 - 1
        checker = sum(1 << (i * n + j) for i in range(n) for j in range(n) if (i + j) % 2 == 0) - 1
        assert len({t & checker for t in L}) == len(L)
        assert sensors(n, n, L, cost - 1) is None
        print("Minimum fixed queries", cost)
        depth = {2: 1, 4: 6, 6: 15}[n]
        assert adaptive(n, n, L, depth)
        print("Adaptive depth achieved", depth)
        hist = frequencies(n)
        direct = Counter(map(len, moves(n, n, L).values()))
        assert sum(hist) == len(L) and hist == [direct[i] for i in range(len(hist))]

    L = tilings(4, 6)
    assert len(L) == 281 and not adaptive(4, 6, L, 9) and adaptive(4, 6, L, 10)
    print("4 by 6 adaptive minimum", 10)
    for n in range(4, 15 if large else 11, 2):
        h = frequencies(n)
        mode = h.index(max(h))
        assert h.count(max(h)) == 1 and mode == (3 if n == 4 else n * n // 4)
        print(n, "tilings", sum(h), "mode", mode, "frequency", h[mode])
