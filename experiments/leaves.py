"""Optimal alphabetic trees and bottleneck costs in the rotation graph."""
import argparse, heapq
from itertools import combinations, product
from functools import lru_cache


@lru_cache(None)
def dp(w):
    if len(w) <= 1:
        return 0, 1, (), 0
    ds = []
    for i in range(1, len(w)):
        l = dp(w[:i])
        r = dp(w[i:])
        ds.append((l[0] + r[0], l[1] * r[1], i, 1 + max(l[3], r[3])))
    a = min(x[0] for x in ds)
    choices = [v for v in ds if v[0] == a]
    return (
        sum(w) + a,
        sum(x[1] for x in choices),
        tuple(x[2] for x in choices),
        min(x[3] for x in choices),
    )


def words(n, m, d=4):
    for ii in combinations(range(n + m), n):
        w = [1] * (n + m)
        for j in ii:
            w[j] = d
        yield tuple(w)


@lru_cache(None)
def greedy(w):
    if len(w) == 1:
        return 0
    x = min(a + b for a, b in zip(w, w[1:]))
    return x + max(
        greedy(w[:i] + (x,) + w[i + 2 :]) for i in range(len(w) - 1) if w[i] + w[i + 1] == x
    )


@lru_cache(None)
def trees(n):
    if n == 1:
        return (None,)
    return tuple((x, y) for i in range(1, n) for x in trees(i) for y in trees(n - i))


@lru_cache(None)
def size(t):
    return 1 if t is None else size(t[0]) + size(t[1])


@lru_cache(None)
def cost(t):
    return 0 if t is None else cost(t[0]) + cost(t[1]) + size(t)


@lru_cache(None)
def nbr(t):
    if t is None:
        return ()
    x, y = t
    a = []
    if x is not None:
        a.append((x[0], (x[1], y)))
    if y is not None:
        a.append(((x, y[0]), y[1]))
    return tuple(a + [(u, y) for u in nbr(x)] + [(x, u) for u in nbr(y)])


def barrier(n):
    T = trees(n)
    idx = {t: i for i, t in enumerate(T)}
    a = min(map(cost, T))
    opt = {t for t in T if cost(t) == a}
    q = [(a, idx[next(t for t in T if t in opt)])]
    seen = set()
    while q:
        m, i = heapq.heappop(q)
        t = T[i]
        if t in seen:
            continue
        seen.add(t)
        opt.discard(t)
        if not opt:
            return m - a
        for u in nbr(t):
            if u not in seen:
                heapq.heappush(q, (max(m, cost(u)), idx[u]))
    raise ValueError("unreachable optimum")


def draw(t, w):
    p = []
    edges = []
    labels = []
    colors = []

    def go(u, start, h):
        i = len(p)
        p.append([start + (size(u) - 1) / 2, -h])
        labels.append(str(w[start]) if u is None else "")
        colors.append(0 if u is not None else 1)
        if u is not None:
            x, y = u
            edges.append([i, go(x, start, h + 1)])
            edges.append([i, go(y, start + size(x), h + 1)])
        return i

    go(t, 0, 0)
    return ["graph", p, edges, labels, colors]


def examples():
    d = (None, None)
    b = (d, d)
    c = (None, d)
    return {
        257: [
            (
                "Alternating",
                draw(b, [4, 1, 4, 1]),
                "All four leaves have depth two, for total cost 20.",
            ),
            (
                "Grouped",
                draw((None, c), [4, 4, 1, 1]),
                "The depths 1, 2, 3, 3 now give total cost 18.",
            ),
        ],
        258: [
            ("Balanced", draw(b, [1, 1, 1, 2]), "All at depth two gives cost 10."),
            (
                "A tie",
                draw((c, None), [1, 1, 1, 2]),
                "Bring the 2 up to depth one. Either shape on the first three leaves gives the same total.",
            ),
        ],
        259: [
            (
                "Optimum at 3 + 3",
                draw(((d, None), c), [1] * 6),
                "Cost 16. The root divides the leaves equally.",
            ),
            (
                "Pay one",
                draw((d, (None, c)), [1] * 6),
                "Rotate at the root to reach a split of 2 + 4. The cost rises to 17.",
            ),
            (
                "Recover",
                draw((d, b), [1] * 6),
                "Rebalance the right subtree with one rotation. The cost returns to 16.",
            ),
        ],
        260: [
            (
                "Start at an end",
                draw(b, [1] * 4),
                "Join disjoint adjacent pairs and then merge them. Charges 2, 2, 4.",
            ),
            (
                "Start in the middle",
                draw((None, (d, None)), [1] * 4),
                "A different first tie gives charges 2, 3, 4.",
            ),
        ],
    }


def fib(n):
    a, b = 0, 1
    for i in range(n):
        a, b = b, a + b
    return a


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    big = parser.parse_args().large
    for k in [2, 3, 4, 5, 6, 10, 100]:
        for n in range(1, 8 if big else 6):
            target = (k + 1) * (n + dp((1,) * n)[0])
            assert dp((1, k) * n)[0] == target == max(dp(w)[0] for w in words(n, n, k))
        dp.cache_clear()
        print("EE-257 weight", k, "through", n)
    for n in range(2, 17 if big else 12):
        ways = 0
        excess = 0
        for w in product([1, 2], repeat=n):
            v, count, _, _ = dp(w)
            ways = max(ways, count)
            if n <= 13:
                excess = max(excess, greedy(w) - v)
                assert 2 * (greedy(w) - v) <= sum(w)
        assert ways <= fib(n)
        print(
            "EE-258",
            n,
            "most shapes",
            ways,
            "EE-260 max absolute loss",
            excess if n <= 13 else "skipped",
        )
    w = (1,) * 4 + (2,) * 4 + (1,) * 4
    assert dp(w)[0] == 56 and greedy(w) == 62
    charges = []
    for j in [10, 2, 8, 2, 7, 5, 3, 1, 2, 2, 1]:
        sums = [x + y for x, y in zip(w, w[1:])]
        assert sums[j - 1] == min(sums)
        charges.append(min(sums))
        w = w[: j - 1] + (min(sums),) + w[j + 1 :]
    assert sum(charges) == 62
    print("EE-260", charges)
    dp.cache_clear()
    greedy.cache_clear()
    for n in range(3, 13 if big else 10):
        m = barrier(n)
        if n in (6, 12):
            assert m == n // 6
        print("EE-259", n, "leaves", len(trees(n)), "shapes, extra", m)
