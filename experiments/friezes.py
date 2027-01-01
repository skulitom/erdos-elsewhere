"""Conway-Coxeter rows. Use --large to reach thirteen vertices."""
import argparse
from math import comb
from itertools import combinations
from collections import Counter


def grow(w, i):
    x, y = w[i]
    u, v = w[i + 1]
    return w[: i + 1] + ((x + u, y + v),) + w[i + 1 :]


def det(a, b):
    return abs(a[0] * b[1] - a[1] * b[0])


def line(w):
    return tuple(det(w[i - 1], w[(i + 1) % len(w)]) for i in range(len(w)))


def key(t):
    return min(w[i:] + w[:i] for w in [t, t[::-1]] for i in range(len(t)))


def triangle(w):
    return sorted(det(x, y) for x, y in combinations(w, 2))


def classes(n):
    ws = {((1, 0), (0, 1)): ()}
    for j in range(2, n):
        ws = {grow(w, i): path + (i,) for w, path in ws.items() for i in range(j - 1)}
    assert len(ws) == comb(2 * (n - 2), n - 2) // (n - 1)
    types = {}
    for w, path in ws.items():
        k = key(line(w))
        if k in types:
            assert triangle(w) == triangle(types[k][0])
        types[k] = (w, path)
    return types


def greedy(n):
    ws = {((1, 0), (0, 1)): ()}
    for m in range(2, n):
        new = {}
        for w, path in ws.items():
            a = [sum(det(x, y) for y in w) for x in w]
            scores = [u + v for u, v in zip(a, a[1:])]
            best = min(scores)
            for i, k in enumerate(scores):
                if k == best:
                    new[grow(w, i)] = path + (i,)
        ws = new
        if len(ws) > 2000:
            raise ValueError(m)
    return sorted((sum(triangle(w)), p) for w, p in ws.items())


def build(p):
    w = ((1, 0), (0, 1))
    for i in p:
        w = grow(w, i)
    return w


def drawing(p):
    w = build(p)
    edges = [
        [i, j, 1 if j == i + 1 or (i == 0 and j == len(w) - 1) else 0]
        for i, j in combinations(range(len(w)), 2)
        if det(w[i], w[j]) == 1
    ]
    return ["circle", list(map(str, line(w))), edges]


def examples():
    return {
        217: [
            (
                "First octagon",
                drawing([0, 1, 2, 3, 4, 3]),
                "Edges join unit determinants. Each number counts triangles meeting that vertex. Only this octagon has a 5.",
            ),
            (
                "Second octagon",
                drawing([0, 1, 2, 3, 3, 2]),
                "The entire bag of 28 weights is unchanged. There are now two vertices labeled 4.",
            ),
        ],
        218: [
            (
                "Fibonacci entries",
                ["bars", [1, 2, 3, 5, 8, 13]],
                "Distinct entries in one zigzag octagon, listed in increasing order. Only six numbers occur.",
            ),
            (
                "More variety",
                ["bars", [1, 2, 3, 4, 5, 7, 8, 11]],
                "Eight distinct weights, even though the largest drops from 13 to 11.",
            ),
        ],
        219: [
            (
                "Total 79",
                drawing([0, 1, 2, 2, 3, 3]),
                "The sum counts every pair, including the pairs whose chords are hidden. The visible edges all have weight one.",
            ),
            (
                "Total 75",
                drawing([0, 1, 2, 2, 2, 3]),
                "The next best total misses by four. No eight-vertex row scores 76, 77 or 78.",
            ),
            (
                "Missing band",
                ["bars", [1, 2, 4, 7, 12, 20, 33, 54], list(range(6, 14))],
                "The gap from first to second place by polygon size.",
            ),
        ],
        220: [
            (
                "Cost 24",
                drawing([0, 1, 2, 1]),
                "The gaps 0, 1, 2, 1 are cheapest at their respective steps. The last insertion costs ten.",
            ),
            (
                "Cost 25",
                drawing([0, 1, 0, 2]),
                "Choosing differently at a tie raises the last price to eleven. In either diagram the forbidden closing edge runs back to the top.",
            ),
        ],
    }


def fib(n):
    a, b = 0, 1
    for _ in range(n):
        a, b = b, a + b
    return a


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    for n in range(4, 14 if parser.parse_args().large else 11):
        types = classes(n)
        counts = Counter(tuple(triangle(w)) for w, p in types.values())
        assert max(counts.values()) <= (1 if n < 8 else 2)
        values = sorted(set(sum(v) for v in counts), reverse=True)
        variety = max(len(set(v)) for v in counts)
        assert variety == [2, 3, 4, 6, 8, 10, 13, 17, 21, 26][n - 4]
        if n >= 6:
            assert values[0] == fib(n + 3) - n - 2 and values[0] - values[1] == fib(n - 3) - 1
        g = greedy(n)
        assert 8 * g[-1][0] <= 9 * values[-1]
        print(
            "size",
            n,
            "profiles",
            len(types),
            "bags",
            len(counts),
            "variety",
            variety,
            "top two",
            values[:2],
            "minimum",
            values[-1],
            "greedy range",
            g[0][0],
            g[-1][0],
        )
    assert triangle(build([0, 1, 2, 3, 4, 3])) == triangle(build([0, 1, 2, 3, 3, 2]))
