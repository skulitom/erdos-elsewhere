"""Exact unit-wire networks, using fractions throughout.

With incidence columns B for the missing edges, the new free Laplacian is
L - B B^T. If G is the intact inverse, eliminate the potential corrections
to get the small system (I - B^T G B) on the deleted edges. For a unit
voltage drive the conductance loss is the quadratic form of its inverse on
the original drops. For a fixed current between point contacts the same
expression gives the resistance increase. Here r(e,f) is e^T G f with
edge names standing for oriented incidence columns and pinned rows omitted.
"""
import sys
from fractions import Fraction as F
from itertools import combinations, product


def board(n):
    return [((i, j), (i + 1, j)) for i in range(n - 1) for j in range(n)] + [
        ((j, i), (j, i + 1)) for i in range(n - 1) for j in range(n)
    ]


def inverse(a):
    n = len(a)
    m = [list(map(F, row)) + [F(i == j) for j in range(n)] for i, row in enumerate(a)]
    for j in range(n):
        t = next((k for k in range(j, n) if m[k][j]), None)
        if t is None:
            return None
        m[t], m[j] = m[j], m[t]
        m[j] = [x / m[j][j] for x in m[j]]
        for k in range(n):
            if k != j and m[k][j]:
                c = m[k][j]
                m[k] = [x - c * y for x, y in zip(m[k], m[j])]
    return [row[n:] for row in m]


def green(n, pins):
    cells = [x for x in product(range(n), repeat=2) if x not in pins]
    ind = {x: i for i, x in enumerate(cells)}
    mat = [[0] * len(cells) for _ in cells]
    for e in board(n):
        for x, y in (e, e[::-1]):
            if x not in ind:
                continue
            mat[ind[x]][ind[x]] += 1
            if y in ind:
                mat[ind[x]][ind[y]] -= 1
    h = inverse(mat)

    def g(x, y):
        return h[ind[x]][ind[y]] if x in ind and y in ind else F(0)

    def r(e, f):
        a, b = e
        c, d = f
        return g(a, c) - g(a, d) - g(b, c) + g(b, d)

    return r


def clamped(n):
    return green(n, [(x, y) for x in (0, n - 1) for y in range(n)])


def delta(n, r, es):
    # All edges horizontal so the initial drop on each is 1/(n-1).
    m = inverse([[int(e == f) - r(e, f) for f in es] for e in es])
    return sum(map(sum, m)) / (n - 1) ** 2


def openings(n):
    r = clamped(n)
    h = [((n // 2 - 1, j), (n // 2, j)) for j in range(n)]

    def conductance(S):
        return F(n, n - 1) - delta(n, r, [e for j, e in enumerate(h) if j not in S])

    for k in range(1, n):
        nearest = [
            s
            for s in combinations(range(n), k)
            if all(abs((2 * i + 1) * n - (2 * y + 1) * k) <= k for i, y in enumerate(s))
        ]
        vs = {s: conductance(s) for s in combinations(range(n), k)}
        best = max(vs.values())
        yield k, max(vs[s] for s in nearest) == best, max(vs, key=vs.get), best


def table(n, gone, hi=None, lo=None):
    if hi is None:
        hi = {(0, j) for j in range(n)}
        lo = {(n - 1, j) for j in range(n)}
    free = [x for x in product(range(n), repeat=2) if x not in hi | lo]
    rows = {x: [] for x in product(range(n), repeat=2)}
    for a, b in board(n):
        if (a, b) not in gone:
            rows[a].append(b)
            rows[b].append(a)
    g = inverse([[len(rows[a]) if a == b else -int(b in rows[a]) for b in free] for a in free])
    v = {a: F(a in hi) for a in hi | lo}
    h = [len(set(rows[x]) & hi) for x in free]
    for i, x in enumerate(free):
        v[x] = sum(t * b for t, b in zip(g[i], h))
    from math import lcm

    d = lcm(*(x.denominator for x in v.values()))
    c = sum(1 - v[b] for a in hi for b in rows[a])
    return d, int(c * d), [[int(d * v[x, y]) for x in range(n)] for y in range(n)]


def grid_view(n, cuts, labels=None, terminals=None):
    places = list(product(range(n), repeat=2))
    edges = [[places.index(a), places.index(b), 3] for a, b in board(n) if (a, b) not in cuts]
    colors = [
        (1 if x == 0 else 2 if x == n - 1 else 0)
        if not terminals
        else (1 if (x, y) == terminals[0] else 2 if (x, y) == terminals[1] else 0)
        for x, y in places
    ]
    return [
        "graph",
        [[x, -y] for x, y in places],
        edges,
        [labels[y][x] for x, y in places] if labels else None,
        colors,
    ]


def slit(n, i, js):
    return [((i, j), (i + 1, j)) for j in js]


def examples():
    def labelled(n, cuts, t=None):
        v, c, u = table(n, cuts, *([{t[0]}, {t[1]}] if t else []))
        return grid_view(n, cuts, u, t)

    t = ((0, 0), (2, 1))
    return {
        185: [
            (
                "Top wire",
                labelled(3, slit(3, 0, [0])),
                "The numbers are potentials scaled by 19. The missing top link leaves two active exits from the left clamp, giving 21/19.",
            ),
            (
                "Middle wire",
                labelled(3, slit(3, 0, [1])),
                "Scale by 7 instead. Moving the cut to the middle gives current 8 at that voltage, or 8/7 at unit voltage.",
            ),
        ],
        186: [
            (
                "Grouped",
                labelled(4, slit(4, 1, [0, 1])),
                "Cut from the top through two neighboring rows. With 87 units of voltage the last two bridges carry 68 units of current.",
            ),
            (
                "Separated",
                labelled(4, slit(4, 1, [1, 3])),
                "Two separated cuts in the same column give 80/91, a larger reading than 68/87.",
            ),
        ],
        187: [
            (
                "Two of four",
                grid_view(4, slit(4, 1, [1, 3])),
                "Keeping rows 0 and 2 wins over keeping the two extreme rows. At this size rounding ties matter.",
            ),
            (
                "Two of six",
                grid_view(6, slit(6, 2, [0, 2, 3, 5])),
                "Rows 1 and 4 are exactly at the band centers. This placement maximizes the current among fifteen choices.",
            ),
        ],
        188: [
            (
                "Missing horizontal",
                labelled(3, [((1, 0), (2, 0))], t),
                "Only the gold and red points are contacts. The top right corner follows its sole remaining neighbor to zero.",
            ),
            (
                "Missing vertical",
                labelled(3, [((2, 0), (2, 1))], t),
                "The same corner now reads 64. All other potentials agree with the previous frame and the reading is still 56/89.",
            ),
        ],
    }


def ties(n):
    E = board(n)
    a = (0, 0)
    r = green(n, [a])
    for j in range(1, n - 1):
        probe = (a, (n - 1, j))
        vals = [r(probe, probe) + r(probe, e) ** 2 / (1 - r(e, e)) for e in E]
        if n == 3:
            for e, z in zip(E, vals):
                d, c, _ = table(n, [e], {a}, {probe[1]})
                assert F(d, c) == z
        yield len(E) - len(set(vals))


if __name__ == "__main__":
    large = "--large" in sys.argv
    for n in range(2, 11 if large else 7):
        r = clamped(n)
        E = board(n)[: n * (n - 1)]
        classes = {delta(n, r, [e]) for e in E}
        assert len(classes) == (n // 2) * ((n + 1) // 2)
        print("EE-185", n, len(classes), "readings")
        if n <= 6:
            for k in range(1, min(4, n)):
                if n > 5 and k == 3 and not large:
                    continue
                group = slit(n, (n - 1) // 2, range(k))
                loss = delta(n, r, group)
                assert max(delta(n, r, x) for x in combinations(E, k)) == loss
                d, c, _ = table(n, group)
                assert F(c, d) == F(n, n - 1) - loss
                print("EE-186", n, k, "minimum", F(c, d))
        if n >= 3:
            values = list(ties(n))
            assert min(values) == 3
            if n == 5:
                assert values == [4, 4, 3]
            print("EE-188", n, "ties for each contact", values)
    for n in range(4, 13 if large else 9, 2):
        for k, match, rows, v in openings(n):
            assert match
            if (n, k) == (6, 2):
                assert v == F(38, 51)
        print("EE-187 rounding valid for all counts on", n, "rows")
    for n, i, rows, v in [
        (3, 0, [0], F(21, 19)),
        (3, 0, [1], F(8, 7)),
        (4, 1, [0, 1], F(68, 87)),
        (4, 1, [1, 3], F(80, 91)),
        (4, 1, [0, 3], F(6, 7)),
        (4, 1, [1, 2], F(6, 7)),
        (4, 0, [0, 1], F(2099, 2482)),
    ]:
        d, c, _ = table(n, slit(n, i, rows))
        assert F(c, d) == v
