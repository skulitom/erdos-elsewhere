"""Reproducible enumerations for Tables. No symmetry quotient except fixing the identity."""
from itertools import product
from collections import Counter


def loops(n, zero=False):
    a = [list(range(n))] + [[i] + [-1] * (n - 1) for i in range(1, n)]
    if zero:
        for i in range(1, n):
            a[i][i] = 0
    cells = [(i, j) for i in range(1, n) for j in range(i + int(zero), n)]

    def rec(k):
        if k == len(cells):
            yield tuple(map(tuple, a))
            return
        i, j = cells[k]
        for x in range(n):
            if x in a[i] or any(row[j] == x for row in a):
                continue
            a[i][j] = x
            a[j][i] = x
            yield from rec(k + 1)
            a[i][j] = -1
            a[j][i] = -1

    yield from rec(0)


def defect(a):
    n = len(a)
    return [
        (i, j, k) for i, j, k in product(range(1, n), repeat=3) if a[a[i][j]][k] != a[i][a[j][k]]
    ]


def words(a, x, k):
    vals = [set(), {x}]
    for m in range(2, k + 1):
        vals.append({a[i][j] for l in range(1, m) for i in vals[l] for j in vals[m - l]})
    return vals[1:]


def delayed(n):
    m, d = n, n - 2
    # left multiplication by 1 cycles through 0,1,...,m-1
    a = [[-1] * n for _ in range(n)]
    f = [set(range(n)) for _ in range(n)]
    cells = []
    for i in range(n):
        for j in range(i, n):
            if i == 0:
                x = j
            elif i < m and j < m and (i == 1 or i + j < d):
                x = (i + j) % m
            else:
                cells.append((i, j))
                continue
            if x not in f[i] or x not in f[j]:
                return
            f[i].remove(x)
            f[j].discard(x)
            a[i][j] = a[j][i] = x

    def candidates(i, j):
        return f[i] & f[j]

    def rec():
        if not cells:
            if any(a[i % m][(d - i) % m] != d % m for i in range(1, d)):
                return [
                    (
                        sum(a[i][j] != (i + j) % n for i in range(n) for j in range(n)),
                        tuple(tuple(r) for r in a),
                    )
                ]
            return
        total = []
        i, j = min(cells, key=lambda p: len(candidates(*p)))
        cells.remove((i, j))
        for x in candidates(i, j):
            a[i][j] = a[j][i] = x
            f[i].remove(x)
            f[j].discard(x)
            sol = rec()
            if sol:
                total += sol
            f[i].add(x)
            f[j].add(x)
        cells.append((i, j))
        return total

    return rec()


def trade(m):
    n = 2 * m
    return [[(i + j + (m if i % m == j % m == 1 else 0)) % n for i in range(n)] for j in range(n)]


def midpoint(n):
    q = n - 1

    def cell(x, y):
        if not x or not y:
            return x + y
        if x == y:
            return 0
        return 1 + ((x + y - 2) * (q + 1) // 2) % q

    return [[cell(i, j) for j in range(n)] for i in range(n)]


def show(a):
    return ["grid", ["".join(map(str, row)) for row in a]]


def board(s):
    return [list(map(int, row)) for row in s.split("/")]


slow = board(
    "012345678/123456780/234568017/345670821/456781302/568017243/670832154/781204536/807123465"
)
fast = board("0123456/1230564/2345610/3056241/4562103/5614032/6401325")


def addition(n):
    return [[(i + j) % n for j in range(n)] for i in range(n)]


def examples():
    return {
        209: [
            (
                "Addition",
                show(addition(6)),
                "Rows and columns run from 0 to 5. Every triple associates.",
            ),
            (
                "Four edits",
                show(trade(3)),
                "Change entries where both indices are 1 or 4. There are now 32 failed triples.",
            ),
        ],
        210: [
            (
                "Order six",
                show(midpoint(6)),
                "The midpoint construction with zero as identity. All 100 eligible triples fail.",
            ),
            (
                "Order ten",
                show(midpoint(10)),
                "With nine finite residues, multiplication by 3 loses information. The table labels 1, 1, 4 now associate.",
            ),
        ],
        211: [
            (
                "A delayed split",
                show(slow),
                "Multiplication by 1 is a cyclic shift. Two times five gives 8 instead of 7.",
            ),
            (
                "Changed cells",
                [
                    "grid",
                    [
                        "".join("-" if v != (i + j) % 9 else "." for j, v in enumerate(row))
                        for i, row in enumerate(slow)
                    ],
                ],
                "Red cells differ from addition. All changes lie on or beyond the diagonal where the index sum is seven.",
            ),
        ],
        212: [
            (
                "Seven symbols",
                show(fast),
                "Choose one nonzero letter. All copies will have this same value. Only the parentheses can move.",
            ),
            (
                "All values",
                ["bars", [len(s) for s in words(fast, 1, 9)], list(range(1, 10)), [8]],
                "The number of possible products reaches seven at nine copies. Each other nonzero letter gives the same counts.",
            ),
        ],
    }


if __name__ == "__main__":
    for m in range(3, 14):
        assert len(defect(trade(m))) == 16 * (2 * m - 4)
    for n in range(4, 25, 2):
        assert (len(defect(midpoint(n))) == (n - 1) ** 2 * (n - 2)) == ((n - 1) % 3 != 0)
    for n in range(4, 9):
        c = Counter()
        winning = 0
        for a in loops(n, zero=(n == 8)):
            d = len(defect(a))
            c[d] += 1
            if n == 7 and all(len(words(a, i, 9)[-1]) == 7 for i in range(1, 7)):
                winning += 1
                assert any(len(words(a, i, 8)[-1]) != 7 for i in range(1, 7))
        print("EE-209 and EE-210", n, sum(c.values()), "tables, defects", sorted(c.items()))
        if n == 6:
            assert sum(c.values()) == 456 and min(z for z in c if z) == 32 and max(c) == 100
        if n == 7:
            assert sum(c.values()) == 6240 and winning == 360 and max(c) == 144
            print("EE-212 optimal tables", winning)
        if n == 8:
            assert sum(c.values()) == 6240 and c[294] == 120
    for n in range(6, 10):
        completions = delayed(n)
        h, w = max(completions)
        assert h == [14, 18, 30, 36][n - 6]
        print("EE-211", n, len(completions), "completions, maximum", h)
    assert [len(v) for v in words(slow, 1, 7)] == [1, 1, 1, 1, 1, 1, 2]
    for x in range(1, 7):
        assert [len(v) for v in words(fast, x, 9)] == [1, 1, 1, 2, 2, 2, 4, 6, 7]
