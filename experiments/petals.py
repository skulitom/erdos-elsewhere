"""EE-325–328. Use --large for all rooted orders through nine petals,
the long progression examples and the histogram through n=18.
Add --eleven for the longer 10! enumeration of the eleven-petal spectrum.
"""
import argparse
from math import comb
from itertools import combinations_with_replacement, permutations
from functools import cache
from collections import Counter
from math import factorial


@cache
def terms(n):
    a = []
    for i, j, k, l in combinations_with_replacement(range(n), 4):
        if (
            i < j < k < l
            or i == j < k < l
            and i % 2 == k % 2 != l % 2
            or i < j == k < l
            and i % 2 == j % 2 == l % 2
            or i < j < k == l
            and i % 2 != j % 2 == k % 2
        ):
            a.append((i, j, k, l, (-1) ** (i + j + k + l + 1)))
    return a


def c(v):
    return sum(w for i, j, k, l, w in terms(len(v)) if v[i] < v[k] and v[l] < v[j])


def step(n, k):
    return tuple((i * k) % n for i in range(n))


def changes(v):
    n = len(v)
    c0 = c(v)
    d = []
    for i in range(n - 1):
        w = tuple(i if j == i + 1 else i + 1 if j == i else j for j in v)
        d.append(c(w) - c0)
    return d


def drop(v):
    n = len(v)
    j = v.index(1)
    return sum((-1) ** (i + j + k + 1) for i in range(1, j) for k in range(j + 1, n) if v[i] > v[k])


def swap(v):
    return tuple(1 - i if i < 2 else i for i in v)


@cache
def hist(x, y, a, b):
    # extra left (+, -), right (+,-) at the end of a word of increasing heights
    if x + y + a + b == 0:
        return {0: 1}
    d = Counter()
    for z, t, g in [
        (x, (x - 1, y, a, b), a - b),
        (y, (x, y - 1, a, b), b - a),
        (a, (x, y, a - 1, b), 0),
        (b, (x, y, a, b - 1), 0),
    ]:
        if z:
            for i, p in hist(*t).items():
                d[i + g] += z * p
    return dict(d)


def eq(n):
    z = 0
    for j in range(1, 2 * n + 1):
        a = (j - 1) // 2
        b = j // 2
        r = n - j // 2
        s = n - (j + 1) // 2
        d = hist(a, b, r, s)
        assert sum(d.values()) == factorial(2 * n - 1)
        z += d.get(0, 0)
    return z


def spectrum(m):
    d = Counter()
    g = 0
    silent = 0
    for p in permutations(range(1, m)):
        v = (0,) + p
        x = c(v)
        d[x] += 1
        if m <= 9:
            assert x - c(swap(v)) == drop(v)
            silent += drop(v) == 0
            g = max(g, -max(changes(v)))
    n = m // 2
    assert max(d) == comb(n + 2, 4) and d[max(d)] == 2
    assert c(step(m, n)) == c(step(m, n + 1)) == max(d)
    s = sorted(d)
    print(
        "325,327",
        m,
        "petals",
        sorted(d.items()),
        "largest gap",
        max(b - a for a, b in zip(s, s[1:])),
    )
    if m <= 9:
        assert silent == eq(n)
        print("326", m, "deepest guaranteed loss", g)


def star(v):
    n = len(v)
    a = [i * (n // 2) % n for i in range(n)]
    labels = [""] * n
    for i, j in enumerate(a):
        labels[j] = str(v[i])
    return [
        "circle",
        labels,
        [[j, a[(i + 1) % n], i % 5] for i, j in enumerate(a)],
        [1] + [0] * (n - 1),
    ]


def examples():
    v = step(7, 3)
    w = (0, 5, 8, 4, 1, 6, 2, 7, 3)
    return {
        325: [
            (
                "Heights on the star",
                star(v),
                "From the top, jump three positions clockwise. Each label gives the height of the departing strand.",
            ),
            (
                "Two orders",
                ["ribbon", ["0362514", "0415263"]],
                "Read each row from left to right. The two orientations both give five.",
            ),
        ],
        326: [
            (
                "Spiral",
                ["bars", [-d for d in changes(v)], list("012345")],
                "All six exchanges cost two. The horizontal labels give the lower height.",
            ),
            (
                "Nine petals",
                ["bars", [-d for d in changes(w)], list("01234567")],
                "One choice costs four, while swapping four and five gains two.",
            ),
        ],
        327: [
            (
                "Seven petals",
                ["ribbon", ["0123 5"]],
                "Among scores from 0 to 5 only the value 4 is missing.",
            ),
            (
                "Nine petals",
                [
                    "bars",
                    [1 if i in (11, 13, 14) else 0 for i in range(16)],
                    list(map(str, range(16))),
                    [11, 13, 14],
                ],
                "Three gaps in the nonnegative part of the spectrum. Bars mark absent scores.",
            ),
        ],
        328: [
            (
                "Rooted counts",
                ["bars", [20, 4], ["same", "changed"]],
                "The two lowest strands can trade heights silently on 20 of 24 five-petal orders.",
            ),
            (
                "Multiply by n",
                [
                    "bars",
                    [n * eq(n) / factorial(2 * n) for n in (2, 3, 4, 5, 6, 7, 8)],
                    list("2345678"),
                ],
                "The scaled probability grows slowly through n = 8.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    parser.add_argument("--eleven", action="store_true")
    args = parser.parse_args()
    for m in (5, 7, 9) if args.large else (5, 7):
        spectrum(m)
    if args.eleven:
        spectrum(11)
    for n in range(2, 19 if args.large else 9):
        z = eq(n)
        print("328", n, z, round(n * z / factorial(2 * n), 6))
    for n in range(2, 13 if args.large else 6):
        m = 2 * n + 1
        v = step(m, n)
        assert c(v) == comb(n + 2, 4)
        assert changes(v) == [1 - n] * (m - 1)
        print("spiral", m, c(v), "loss", n - 1)
    print("326 drops", [-d for d in changes((0, 5, 8, 4, 1, 6, 2, 7, 3))])
