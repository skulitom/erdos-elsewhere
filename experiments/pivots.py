"""Complete pivoting with exact integer updates and rational trace values."""
from functools import cache
from itertools import product
from fractions import Fraction as F
from math import prod
from random import Random


def exact(a, b):
    q, r = divmod(a, b)
    assert r == 0
    return q


def norm(a):
    return max(abs(v) for row in a for v in row)


def nxt(a, i, j, d):
    # Fraction-free elimination. The preceding pivot d divides every updated minor.
    return tuple(
        tuple(exact(a[i][j] * y - a[i][l] * row[j], d) for l, y in enumerate(row) if l != j)
        for k, row in enumerate(a)
        if k != i
    )


def walk(a):
    d = 1
    w = []
    idx = []
    while a:
        h = norm(a)
        if not h:
            return None
        i, j = next((i, j) for i, row in enumerate(a) for j, t in enumerate(row) if abs(t) == h)
        w.append(F(h, abs(d)))
        idx.append((i, j))
        d, a = a[i][j], nxt(a, i, j, d)
    return w, idx


def code(a):
    return "/".join("".join("+" if x > 0 else "-" if x < 0 else "0" for x in row) for row in a)


def fmt(w):
    return ",".join(map(str, w))


def circ(r):
    return tuple(r[-i:] + r[:-i] for i in range(len(r)))


@cache
def paths(a, d=1):
    if not a:
        return {(): ()}
    h = norm(a)
    paths_by_size = {}
    if not h:
        return {}
    val = F(h, abs(d))
    for i, row in enumerate(a):
        for j, z in enumerate(row):
            if abs(z) != h:
                continue
            for w, q in paths(nxt(a, i, j, d), z).items():
                paths_by_size[(val,) + w] = ((i, j),) + q
    return paths_by_size


def clean(a, d=1):
    if not a:
        return ()
    h = norm(a)
    if h == 0 or h % abs(d):
        return None
    for i, row in enumerate(a):
        for j, y in enumerate(row):
            if abs(y) == h:
                nexts = clean(nxt(a, i, j, d), y)
                if nexts != None:
                    return ((i, j),) + nexts


def board(s):
    return tuple(tuple(1 if t == "+" else -1 for t in row) for row in s.split("/"))


FIVE = board("++-++/+---+/--+++/--+-+/+++-+")
SIX = board("--+-++/++++-+/---+++/++++++/+---++/--++-+")
SMALL = board("--+-+-/---+-+/-++++-/-+--+-/+++-++/-++-++")


def repeat(bits):
    # Normalize the border and embed independent four-row blocks.
    block = [
        [FIVE[i][j] * FIVE[4][j] * FIVE[i][4] * FIVE[4][4] - 1 for j in range(4)] for i in range(4)
    ]
    n = 4 * len(bits) + 1
    a = [[1] * n for i in range(n)]
    for k in range(len(bits)):
        for i, j in product(range(4), repeat=2):
            a[4 * k + i][4 * k + j] += block[i][j]
    # Convert block-relative coordinates to active coordinates.
    path = [(n - 1, n - 1)]
    waiting = 0
    for bit in bits:
        segment = [(2, 3), (1, 2), (0, 1)] if bit else [(3, 1), (2, 2), (1, 1), (0, 0)]
        path.extend((i + waiting, j + waiting) for i, j in segment)
        waiting += bit
    path.extend([(0, 0)] * waiting)
    d = 1
    values = []
    for i, j in path:
        z = a[i][j]
        assert abs(z) == norm(a) > 0
        values.append(F(abs(z), abs(d)))
        a, d = nxt(a, i, j, d), z
    assert not a
    return tuple(values)


def picture(a):
    return ["grid", ["".join("*" if x > 0 else "-" for x in row) for row in a]]


def examples():
    return {
        213: [
            (
                "A sign matrix",
                picture(FIVE),
                "Teal means +1 and coral means −1. Start both eliminations at the bottom right.",
            ),
            (
                "Two peaks",
                ["plot", [[1, 2, 2, 2, 2], [1, 2, 2, 4, 1]], ["Peak 2", "Peak 4"]],
                "Both absolute products equal 16. Only the tie choices change.",
            ),
        ],
        214: [
            (
                "Three traces",
                [
                    "plot",
                    [[1, 2, 2, 2, 2, 2], [1, 2, 2, 4, 2, 1], [1, 2, 2, 2, 4, 1]],
                    ["Level", "Early", "Late"],
                ],
                "One matrix of order six. Two paths have the same peak at different steps.",
            ),
            (
                "Three blocks",
                ["bars", list(map(float, repeat([1, 0, 1]))), list(range(1, 14)), [3, 10]],
                "The choices 1, 0, 1 produce two peaks of 4. The final two unit pivots were saved for the end.",
            ),
        ],
        215: [
            (
                "Small determinant",
                picture(SMALL),
                "This six-row matrix has determinant of magnitude 32. Teal is positive.",
            ),
            (
                "A final fraction",
                ["bars", [1, 2, 2, 4, 3, 2 / 3], list(range(1, 7)), [5]],
                "An extra factor of three at the fifth step is canceled by a last pivot of magnitude 2/3.",
            ),
        ],
        216: [
            (
                "Four shifts",
                picture(circ((1, 1, 1, -1))),
                "The negative sign wraps around to the left in the second row.",
            ),
            (
                "Upper left throughout",
                ["bars", [1, 2, 2, 4], list(range(1, 5)), [3]],
                "This legal path reaches the full matrix dimension. The original cyclic symmetry is lost in the first update.",
            ),
        ],
    }


if __name__ == "__main__":
    for i, (a, num) in enumerate([(FIVE, 2), (SIX, 3), (SMALL, 4)], 213):
        choices = paths(a)
        assert len(choices) == num and len({prod(t) for t in choices}) == 1
        print("EE-" + str(i), [fmt(v) for v in sorted(choices)])
        if i == 213:
            assert {max(w) for w in choices} == {2, 4}
        if i == 215:
            assert all(prod(w) == 32 for w in choices)
            assert sum(all(v.denominator == 1 for v in w) for w in choices) == 3
        paths.cache_clear()
    for k in range(1, 6):
        assert len({repeat(bits) for bits in product((0, 1), repeat=k)}) == 2**k
    rng = Random(550)
    for n in range(5, 10):
        tested = 0
        for _ in range(180):
            a = tuple(tuple(rng.choice([1, -1]) for _ in range(n)) for _ in range(n))
            u = walk(a)
            if u and prod(u[0]) == 2 ** (n - 1):
                tested += 1
                assert clean(a) is not None
        print("EE-215", n, tested, "minimal determinants sampled")
    for n in range(3, 13):
        best = 0
        for v in product([1, -1], repeat=n - 1):
            a = circ((1,) + v)
            t = walk(a)
            if t and max(t[0]) > best:
                best = max(t[0])
                b = a
                h = t
        print("EE-216", n, best, code(b).split("/")[0], fmt(h[0]))
        assert best <= n
    assert best == 8
