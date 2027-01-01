"""Exact shortest routes and row-by-row path counts on the ternary carpet."""
import argparse


def carpet(r):
    a = [(0, 0)]
    for k in range(r):
        a = [
            (3 * x + i, 3 * y + j)
            for x, y in a
            for i in range(3)
            for j in range(3)
            if (i, j) != (1, 1)
        ]
    return sorted(a)


def holes(r):
    return [
        (3**k * (3 * x + 1), 3**k * (3 * y + 1), 3**k)
        for k in range(r)
        for x, y in carpet(r - k - 1)
    ]


def adj(a):
    s = set(a)
    return {
        p: [
            (x, y)
            for x, y in [(p[0] + 1, p[1]), (p[0] - 1, p[1]), (p[0], p[1] + 1), (p[0], p[1] - 1)]
            if (x, y) in s
        ]
        for p in a
    }


def dist(g, p):
    d = {p: 0}
    q = [p]
    for x in q:
        for y in g[x]:
            if y not in d:
                d[y] = d[x] + 1
                q.append(y)
    return d


def around(p, q, holes):
    a, b = sorted([p[0], q[0]])
    c, d = sorted([p[1], q[1]])
    return (
        b
        - a
        + d
        - c
        + 2
        * max(
            [0]
            + [min(c - y + 1, y + s - d) for x, y, s in holes if a < x and b >= x + s]
            + [min(a - x + 1, x + s - b) for x, y, s in holes if c < y and d >= y + s]
        )
    )


def corners(r):
    a = carpet(r)
    d = {(0, 0): 1}
    for x, y in a[1:]:
        d[x, y] = d.get((x - 1, y), 0) + d.get((x, y - 1), 0)
    return d[a[-1]]


def corner(r):
    n = 3**r
    f = [0] * n
    f[0] = 1
    middle = [0] * n
    for i in range(1, n):
        middle[i] = 2 * middle[i // 3] + int(i % 3 == 1)
    for y in range(n):
        z = 0
        for i in range(n):
            z = 0 if middle[y] & middle[i] else z + f[i]
            f[i] = z
    return f[-1]


def hub(r):
    s = 3 ** (r - 1)
    u = [0]
    for k in range(r - 1):
        u = [3 * x + j for x in u for j in [0, 2]]
    a = {(x, y) for x in (s - 1, 2 * s) for y in [s - 1, 2 * s] + [s + i for i in u]}
    return a | {(y, x) for x, y in a}


def index(a):
    g = adj(a)
    R = {p: i for i, p in enumerate(a)}
    B = [[R[t] for t in g[s] if t[0] != s[0]] for s in a]
    C = [[R[t] for t in g[s] if t[1] != s[1]] for s in a]
    return R, B, C


def labels(i, B, C):
    m = len(B)
    q = [i]
    D = [-1] * m
    D[i] = 0
    X = [m] * m
    Y = [m] * m
    X[i] = Y[i] = 0
    for x in q:
        d = D[x] + 1
        for L, U, V in ((B, X, Y), (C, Y, X)):
            z = min(U[x], V[x] + 1)
            for y in L[x]:
                if D[y] < 0:
                    q.append(y)
                    D[y] = d
                if d == D[y] and z < U[y]:
                    U[y] = z
    assert len(q) == m
    return D, list(map(min, X, Y))


def all_pairs(r):
    a = carpet(r)
    R, B, C = index(a)
    h = holes(r)
    best = 0
    med = 10**20
    M = set()
    for i, p in enumerate(a):
        D, T = labels(i, B, C)
        if r <= 3:
            assert D == [around(p, q, h) for q in a]
        best = max(best, max(T))
        s = sum(D)
        if s < med:
            med = s
            M = set()
        if s == med:
            M.add(p)
    assert M == hub(r) and 4 * med == 8**r * (7 * 3 ** (r - 1) + 1)
    assert best == max(2, 2 * r - 1)
    print(
        "EE-261 to 263",
        r,
        "all pairs",
        len(a) ** 2,
        "hole test",
        r <= 3,
        "median",
        med,
        "sites",
        len(M),
        "bends",
        best,
    )


def drawing(r, points=(), marks=()):
    s = set(carpet(r))
    u = set(points)
    v = set(marks)
    assert (u | v) <= s

    def tile(p):
        return "-" if p in v else "+" if p in u else "*" if p in s else "."

    return ["grid", ["".join(tile((x, y)) for x in range(3**r)) for y in reversed(range(3**r))]]


def examples():
    p = [(2, 4), (6, 4)]
    a = [(x, 2) for x in range(2, 7)] + [(2, 3), (6, 3)]
    b = [(0, 1), (7, 5)]
    c = [(x, 2) for x in range(7)] + [(6, y) for y in range(3, 6)]
    return {
        261: [
            (
                "Across the gap",
                drawing(2, (), p),
                "The two marked cells are four columns apart. The central square blocks all direct routes.",
            ),
            (
                "A shortest detour",
                drawing(2, a, p),
                "Going down two rows and back adds four steps.",
            ),
        ],
        262: [
            (
                "Twelve winners",
                drawing(2, hub(2)),
                "Each gold cell has total distance 352 to the 64 survivors.",
            ),
            (
                "Twenty winners",
                drawing(3, hub(3)),
                "The central hole grows. More gaps appear among the best meeting places.",
            ),
        ],
        263: [
            (
                "The endpoints",
                drawing(2, (), b),
                "A shortest path needs seven horizontal and four vertical moves.",
            ),
            ("Three bends", drawing(2, c, b), "Go up one, right six, up three and right one."),
        ],
        264: [
            (
                "Two ways",
                drawing(1, [(0, 1), (0, 2), (1, 2)], [(0, 0), (2, 2)]),
                "One of the two shortest corner routes is marked.",
            ),
            (
                "A hundred ways",
                drawing(
                    2,
                    [(x, 0) for x in range(1, 9)] + [(8, y) for y in range(1, 8)],
                    [(0, 0), (8, 8)],
                ),
                "Each shortest route uses eight right steps and eight up steps.",
            ),
        ],
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    big = p.parse_args().large
    for r in range(1, 5 if big else 4):
        all_pairs(r)
    if big:
        R, B, C = index(carpet(5))
        D, T = labels(R[10, 30], B, C)
        assert T[R[212, 151]] == 9
        print("EE-263 level five witness", (10, 30), (212, 151), "bends", T[R[212, 151]])
    z = 1
    for r in range(1, 9 if big else 6):
        m = corner(r)
        if r <= 4:
            assert m == corners(r)
        if r >= 7:
            assert 4748 * z**3 < m < 4749 * z**3
        print("EE-264", r, m if r <= 4 else str(m.bit_length()) + " bits", "ratio", m / z**3)
        z = m
