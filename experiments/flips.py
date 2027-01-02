"""Flip graphs, cheap triangulations and energy barriers."""
import argparse
from math import comb
from functools import lru_cache
from collections import Counter


@lru_cache(None)
def alltri(a, b):
    if b - a < 2:
        return ((),)
    return [
        x + y + (((a, c),) if c > a + 1 else ()) + (((c, b),) if c < b - 1 else ())
        for c in range(a + 1, b)
        for x in alltri(a, c)
        for y in alltri(c, b)
    ]


def graph(n):
    T = alltri(0, n - 1)
    A = [[] for _ in T]
    D = {}
    for i, t in enumerate(T):
        for j in range(n - 3):
            key = tuple(sorted(t[:j] + t[j + 1 :]))
            if key in D:
                k = D.pop(key)
                A[i].append(k)
                A[k].append(i)
            else:
                D[key] = i
    return T, A


from collections import deque


def stats(n):
    T, A = graph(n)
    C = [sum(min(b - a, n - b + a) for a, b in t) for t in T]
    h = min(C)
    Z = [i for i, c in enumerate(C) if c == h]
    good = set(Z)
    q = deque(Z)
    while q:
        i = q.popleft()
        for j in A[i]:
            if C[j] >= C[i] and j not in good:
                good.add(j)
                q.append(j)
    seen = set()
    sinks = []
    for i in range(len(T)):
        if i in seen or i in good:
            continue
        seen.add(i)
        q = deque([i])
        low = True
        cnt = 0
        while q:
            a = q.popleft()
            cnt += 1
            for j in A[a]:
                if C[j] < C[a]:
                    low = False
                if C[j] == C[a] and j not in seen:
                    q.append(j)
                    seen.add(j)
        if low:
            sinks.append((C[i] - h, cnt))
    # exact thresholds joining minima and eccentricity
    for L in range(h, max(C) + 1):
        dist = {Z[0]: 0}
        q = deque(dist)
        while q:
            i = q.popleft()
            for j in A[i]:
                if C[j] <= L and j not in dist:
                    q.append(j)
                    dist[j] = dist[i] + 1
        if all(j in dist for j in Z):
            break
    strict = sum(all(C[i] < C[j] for j in A[i]) for i in range(len(T)))
    assert (h, len(Z)) == optimal(n)
    print(
        "graph",
        n,
        "strict",
        strict,
        "best",
        h,
        len(Z),
        "barrier",
        L - h,
        "outside",
        len(T) - len(good),
        "sinks",
        Counter(sinks),
    )
    if n == 11:
        assert sinks == [(1, 176)]
        t = ((1, 10), (2, 4), (2, 10), (4, 7), (4, 10), (5, 7), (7, 10), (8, 10))
        assert next(i for i, u in enumerate(T) if tuple(sorted(u)) == t) not in good
    return strict, L - h


def target(n, b=0):
    m = n // 3

    def seg(a, d):
        if d == 1:
            return []
        return [tuple(sorted((a % n, (a + d) % n)))] + seg(a, d // 2) + seg(a + d // 2, d // 2)

    return sorted(e for i in range(3) for e in seg(i * m + b, m))


def optimal(n):
    d = [None, (0, 1)]
    for k in range(2, n):
        choices = [(d[i][0] + d[k - i][0], d[i][1] * d[k - i][1]) for i in range(1, k)]
        best = min(x for x, y in choices)
        cost = 0 if k == n - 1 else min(k, n - k)
        d.append((best + cost, sum(y for x, y in choices if x == best)))
    return d[-1]


def count(n):
    h = 1
    while 6 * h <= n:
        h *= 2
    return n * comb(3 * h, n - 3 * h) // 3 - (n // 2 if n == 4 * h else 0)


def frame(n, E, h=()):
    return [
        "circle",
        list(map(str, range(n))),
        [[i, (i + 1) % n, 3] for i in range(n)] + [[i, j, 1 if (i, j) in h else 0] for i, j in E],
        [],
    ]


def examples():
    first = target(6)
    trap = [(1, 10), (2, 4), (2, 10), (4, 7), (4, 10), (5, 7), (7, 10), (8, 10)]
    low = [(1, 10), (2, 4), (2, 6), (2, 10), (4, 6), (6, 8), (6, 10), (8, 10)]
    steps = [first]
    for x, y in [((0, 4), (2, 5)), ((0, 2), (1, 5)), ((2, 4), (3, 5)), ((2, 5), (1, 3))]:
        steps.append([e for e in steps[-1] if e != x] + [y])
    assert sorted(steps[-1]) == target(6, 1)
    return {
        417: [
            (
                "A strict minimum",
                frame(6, first),
                "Any flip replaces a span of two by a diameter of span three.",
            ),
            (
                "Doubling",
                frame(12, target(12), [(0, 4), (4, 8), (0, 8)]),
                "Retain the hexagon on the even vertices. Add six ears.",
            ),
        ],
        418: [
            (
                "A double center",
                frame(8, [(0, 2), (2, 4), (4, 6), (0, 6), (0, 4)], [(0, 4)]),
                "The highlighted diameter can be approached from either side.",
            ),
            (
                "Number of optima",
                [
                    "bars",
                    [optimal(i)[1] for i in range(7, 14)],
                    list(map(str, range(7, 14))),
                    [1, 5],
                ],
                "The count falls from 60 to 4 between nine and twelve vertices.",
            ),
        ],
        419: [
            (
                f"After {i} flips",
                frame(6, t, [(2, 5)]),
                f"Total cost {sum(min(b-a,6-b+a) for a,b in t)}. The temporary diameter disappears on the last flip.",
            )
            for i, t in enumerate(steps)
        ],
        420: [
            (
                "Cost 22",
                frame(11, trap, [(1, 10)]),
                "Flip the highlighted diagonal without changing the total.",
            ),
            (
                "An equal move",
                frame(11, [(0, 2)] + trap[1:], [(0, 2)]),
                "The component of ties contains 176 states. No state offers a cheaper flip.",
            ),
            ("Cost 21", frame(11, low), "A cheaper state exists elsewhere in the graph."),
        ],
    }


def check24():
    n = 24

    def energy(t):
        return sum(min(j - i, n - j + i) for i, j in t)

    def moves(t):
        adj = [{(i + 1) % n, (i - 1) % n} for i in range(n)]
        for a, b in t:
            adj[a].add(b)
            adj[b].add(a)
        for a, b in t:
            c, d = sorted(adj[a] & adj[b])
            yield (a, b), (c, d)

    def follow(t, e, f):
        return (t - {e}) | {f}

    g = frozenset(target(n, 1))
    s = frozenset(target(n))
    assert optimal(n) == (72, 8)
    assert len({frozenset(target(n, i)) for i in range(8)}) == 8
    route = [
        [(1, 4), (3, 5)],
        [(1, 3), (2, 4)],
        [(1, 5), (4, 9)],
        [(5, 7), (6, 9)],
        [(4, 6), (5, 9)],
        [(1, 9), (4, 17)],
        [(1, 17), (4, 21)],
        [(0, 21), (1, 23)],
        [(0, 4), (1, 21)],
        [(0, 2), (1, 4)],
        [(0, 17), (4, 21)],
        [(6, 8), (7, 9)],
        [(17, 20), (19, 21)],
        [(17, 19), (18, 20)],
        [(0, 20), (17, 21)],
        [(0, 22), (21, 23)],
        [(0, 21), (20, 22)],
        [(0, 17), (4, 20)],
        [(4, 17), (9, 20)],
        [(9, 17), (13, 20)],
        [(4, 8), (6, 9)],
        [(4, 13), (9, 20)],
        [(4, 9), (8, 13)],
        [(9, 11), (10, 13)],
        [(8, 10), (9, 13)],
        [(0, 13), (4, 20)],
        [(0, 8), (4, 13)],
        [(10, 12), (11, 13)],
        [(13, 16), (15, 17)],
        [(13, 15), (14, 16)],
        [(13, 17), (16, 20)],
        [(16, 18), (17, 20)],
        [(0, 16), (13, 20)],
        [(0, 13), (8, 16)],
        [(8, 12), (10, 13)],
        [(8, 13), (12, 16)],
        [(12, 14), (13, 16)],
    ]
    x = g
    height = 0
    for a, b in route:
        if b in x:
            a, b = b, a
        assert (a, b) in moves(x)
        x = follow(x, a, b)
        height = max(height, energy(x))
    assert x == s and height == 76
    stack = [s]
    seen = {s}
    while stack:
        t = stack.pop()
        c = energy(t)
        for (i, j), (k, l) in moves(t):
            if c - min(j - i, n - j + i) + min(l - k, n - l + k) > 75:
                continue
            other = follow(t, (i, j), (k, l))
            if other not in seen:
                stack.append(other)
                seen.add(other)
    assert g not in seen and len(seen) == 16965
    print("24 vertices", len(seen), "states at ceiling 75,", len(route), "flips at ceiling", height)


def main(large):
    if large:
        check24()
    bound = 128 if large else 50
    for n in range(4, bound + 1):
        assert count(n) == optimal(n)[1]
    print("count formula through", bound)
    for n in range(4, 15 if large else 12):
        r, d = stats(n)
        assert r == {6: 2, 12: 4}.get(n, 0)
        if n in (6, 12):
            assert d == n // 6


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    main(p.parse_args().large)
