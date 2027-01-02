"""Tree powers. Cholesky tests on edge differences, using only Python's standard library."""
from math import log, sqrt, expm1
import argparse


def positive(a):
    # A lower triangle suffices. The entries below the diagonal are reused.
    for i, row in enumerate(a):
        for j in range(i + 1):
            other = a[j]
            x = row[j] - sum(row[k] * other[k] for k in range(j))
            if i == j:
                if x <= 0:
                    return False
                row[i] = sqrt(x)
            else:
                row[j] = x / other[j]
    return True


def critical(make, its=34):
    a, b = 1.0, 2.0
    for _ in range(its):
        m = (a + b) / 2
        if positive(make(m)):
            a = m
        else:
            b = m
    return (a + b) / 2


def second(q, n):
    # Take the linear term out before differencing near q=1.
    v = [0.0] + [i * expm1((q - 1) * log(i)) for i in range(1, n + 2)]
    return [1.0] + [(v[i + 1] + v[i - 1] - 2 * v[i]) / 2 for i in range(1, n + 1)]


def tripod(m, q):
    f = second(q, 2 * m)
    return [[f[i - j] - 2 * f[i + j + 1] for j in range(i + 1)] for i in range(m)]


def radial(h, q):
    f = second(q, 2 * h)
    return [
        [
            2 ** ((i + j) / 2)
            * (f[i - j] / (2**j) - sum(f[i + j - 2 * l - 1] / (2 ** (l + 1)) for l in range(j)))
            for j in range(1, i + 1)
        ]
        for i in range(1, h + 1)
    ]


def tree(parents):
    # The root is 0. Entry i-1 is the parent of i.
    d = [[0]]
    for i, p in enumerate(parents, 1):
        row = [d[p][j] + 1 for j in range(i)]
        for j, t in enumerate(row):
            d[j].append(t)
        d.append(row + [0])

    def matrix(q):
        v = [k**q for k in range(len(d))]
        return [
            [
                (v[d[p][j]] + v[d[i][r]] - v[d[i][j]] - v[d[p][r]]) / 2
                for j, r in enumerate(parents[:i], 1)
            ]
            for i, p in enumerate(parents, 1)
        ]

    return matrix


def comb(m):
    return list(range(m - 1)) + list(range(m))


def levels(n):
    return [max(0, (i - 2) // 2) for i in range(1, n)]


def shape(parents):
    adj = [[] for _ in range(len(parents) + 1)]
    for i, j in enumerate(parents, 1):
        adj[i].append(j)
        adj[j].append(i)

    def root(i, p):
        return tuple(sorted(root(j, i) for j in adj[i] if j != p))

    return min(root(i, None) for i in range(len(adj)))


def extend(group):
    result = {}
    for P in group.values():
        for i in range(len(P) + 1):
            if P.count(i) + (i != 0) < 3:
                T = P + [i]
                result.setdefault(shape(T), T)
    return result


def compare(bound):
    group = {(): []}
    for n in range(2, bound + 1):
        group = extend(group)
        if n < 4:
            continue
        b = levels(n)
        y = critical(tree(b))
        key = shape(b)
        assert key in group
        for typ, p in group.items():
            if typ != key:
                assert positive(tree(p)(y + 1e-8)), (n, p)
        print("level", n, "shapes incl. path", len(group), "candidate", y)


def examples():
    def tree_view(points, parents):
        return [
            "graph",
            points,
            [[i, j, 0] for i, j in enumerate(parents, 1)],
            list(map(str, range(len(points)))),
            [1] + [0] * len(parents),
        ]

    def scale(a, labels):
        return ["bars", [round(y, 5) for y in a], list(map(str, labels)), []]

    m = [2, 4, 8, 16]
    base = [[i, j] for j in [0, 1] for i in range(5)]
    return {
        429: [
            (
                "Three equal arms",
                tree_view(
                    [[0, 0], [0, 1], [-1, -1], [1, -1], [0, 2], [-2, -2], [2, -2]],
                    [0, 0, 0, 1, 2, 3],
                ),
                "At two steps per arm, leaves on different arms have distance four.",
            ),
            (
                "Critical powers",
                scale([critical(lambda q: tripod(n, q)) for n in m], m),
                "Powers at arm lengths 2 to 16, tested on equal coefficients across arms.",
            ),
        ],
        430: [
            (
                "Five teeth",
                tree_view(base, comb(5)),
                "Walk along the base before climbing to a different tooth.",
            ),
            (
                "Scaled excess",
                scale(
                    [(critical(tree(comb(n))) - 1) * log(n) for n in [4, 6, 8, 10, 12]],
                    [4, 6, 8, 10, 12],
                ),
                "Multiply the excess over one by the natural logarithm of the number of teeth.",
            ),
        ],
        431: [
            (
                "A full tree",
                tree_view(
                    [[0, 2], [-2, 1], [2, 1], [-3, 0], [-1, 0], [1, 0], [3, 0]], [0, 0, 1, 1, 2, 2]
                ),
                "The two edge levels contain two and four edges.",
            ),
            (
                "Depth test",
                scale(
                    [
                        (critical(lambda q: radial(n, q), 48) - 1) * 2**n / n
                        for n in [5, 10, 15, 20]
                    ],
                    [5, 10, 15, 20],
                ),
                "Rescaled critical powers on the subspace constant across each edge level.",
            ),
        ],
        432: [
            (
                "Fill the next level",
                tree_view(
                    [[0, 2], [-2, 1], [0, 1], [2, 1], [-2.5, 0], [-1.5, 0], [-0.5, 0], [0.5, 0]],
                    levels(8),
                ),
                "After three children at the root, each parent can accept two.",
            ),
            (
                "Smallest powers",
                scale([critical(tree(levels(n))) for n in range(6, 12)], range(6, 12)),
                "The candidate has the smallest numerical threshold at each of these sizes.",
            ),
        ],
    }


def main(large):
    for m in [1, 2, 4, 8, 16, 32, 64] if large else [1, 2, 4, 8, 16]:
        a = critical(lambda q: tripod(m, q))
        if m <= 4:
            assert abs(critical(tree([max(i - 3, 0) for i in range(1, 3 * m + 1)])) - a) < 1e-8
        print("tripod", m, a, (a - 4 / 3) * log(m) ** 2)
        if m >= 4 and m <= 32:
            r = critical(tree(comb(m)))
            print("comb", m, r, (r - 1) * log(m))
    for h in [2, 3, 4, 8, 10, 15, 20, 25, 30] if large else [2, 3, 4, 8, 10]:
        r = critical(lambda q: radial(h, q), 48)
        if h <= 4:
            assert (
                abs(critical(tree([(i - 1) // 2 for i in range(1, 2 ** (h + 1) - 1)])) - r) < 1e-8
            )
        print("radial", h, r, (r - 1) * 2**h / h)
    compare(15 if large else 10)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    main(p.parse_args().large)
