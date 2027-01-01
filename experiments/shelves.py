"""Move-to-front traces with two copies of each title. Use --large for the eight-title search."""
import sys
from random import Random
from math import comb
from fractions import Fraction
from collections import Counter


def traces(n, t):
    def it(w, L):
        if len(w) == n * t:
            yield w
            return
        for i in range(min(n, len(L) + 1)):
            if i == len(L):
                yield from it(w + (i,), L + [1])
            elif L[i] < t:
                L[i] += 1
                yield from it(w + (i,), L)
                L[i] -= 1

    yield from it((), [])


def ranks(w):
    stack = list(dict.fromkeys(w[::-1]))
    A = []
    for a in w:
        A.append(1 + stack.index(a))
        stack.remove(a)
        stack.insert(0, a)
    return tuple(A)


def show(w):
    return "".join(chr(65 + i) for i in w)


def least(w):
    return min(w[i:] + w[:i] for i in range(len(w)))


def deck(w):
    return tuple(sorted(least(ranks(tuple(x for x in w if x != i))) for i in set(w)))


def scan(n):
    decks = {}
    seen = set()
    bad = []
    for w in traces(n, 2):
        a = least(ranks(w))
        if a in seen:
            continue
        seen.add(a)
        d = deck(w)
        if d in decks:
            bad.append((show(w), show(decks[d])))
        decks[d] = w
    return len(seen), len(bad), bad[:3]


def close_traces(n, h):
    def go(left, w, j):
        if not left:
            yield w
            return
        x = min(left)
        for y in range(x + n - h, x + n + h + 1):
            if y in left:
                t = list(w)
                t[x] = t[y] = j
                yield from go(left - {x, y}, tuple(t), j + 1)

    yield from go(set(range(2 * n)), (-1,) * (2 * n), 0)


def both_gaps(w):
    d = {}
    for i, x in enumerate(w):
        if x in d:
            yield i - d[x]
            yield len(w) - i + d[x]
        else:
            d[x] = i


def stats(n):
    H = set()
    Z = Counter()
    for w in traces(n, 2):
        r = ranks(w)
        H.add(tuple(sorted(r)))
        Z[r.count(n)] += 1
    N = sum(Z.values())
    mean = Fraction(sum(k * c for k, c in Z.items()), N)
    assert mean == Fraction(4**n, comb(2 * n, n))
    return len(H), Z, sum((k - mean) ** 2 * c for k, c in Z.items()) / N


A = "ABCDEFAGBHECDGFH"
B = "ABCDEFAGBHDECGFH"


def digits(r):
    return "".join(map(str, r))


def examples():
    w = "AABBCDDC"
    q = "ABACDEDBFCFE"

    def bars(s, n):
        R = ranks(s)
        return ["bars", list(R), list(s), [i for i, x in enumerate(R) if x == n]]

    def distribution(n):
        z = stats(n)[1]
        return [
            "bars",
            [round(100 * z[i] / sum(z.values()), 1) for i in range(2, n * 2 + 1)],
            list(map(str, range(2, n * 2 + 1))),
        ]

    return {
        133: [
            (
                "A full period",
                bars(w, 4),
                "The back requests are marked in coral. Reading the same title immediately gives rank one.",
            ),
            (
                "Forget the order",
                ["bars", [ranks(w).count(i) for i in range(1, 5)], ["1", "2", "3", "4"]],
                "Three requests come from the front and three from the back. The two middle positions occur once each.",
            ),
        ],
        134: [
            (
                "Three back requests",
                bars(q, 6),
                "Six books with tolerance four. No identical titles are neighbors, and only three requests reach the last book.",
            ),
            (
                "Gap lengths",
                ["bars", list(both_gaps(q)), list("AABBCCDDEEFF")],
                "Each pair of bars sums to twelve. Every forward distance is at least two and at most ten.",
            ),
        ],
        135: [
            (
                f"{n} books",
                distribution(n),
                "Exact percentages for each possible number of back requests, starting at two. Height zero indicates an impossible value.",
            )
            for n in (4, 6)
        ],
        136: [
            (
                "Two lists",
                ["ribbon", [A, B]],
                "The lists differ in three positions. Their full cyclic access records are distinct.",
            ),
            (
                "Full records",
                ["ribbon", [digits(ranks(A)), digits(ranks(B))]],
                "These rows disagree even after all rotations. The reading order has a fixed direction.",
            ),
            (
                "Delete A",
                ["ribbon", [digits(least(ranks(w.replace("A", "")))) for w in (A, B)]],
                "After deleting A the two rows agree up to rotation. Each is shown with its least rotation first.",
            ),
        ],
    }


if __name__ == "__main__":
    large = "--large" in sys.argv
    for n, k in enumerate((1, 2, 5, 16, 62, 285, 1444), 1):
        h, Z, v = stats(n)
        assert h == k
        print("EE-133 and EE-135, n, distinct profiles, variance", n, h, float(v))
    for n, h in ((6, 4), (7, 2), (8, 3), (9, 2)):
        b = min(ranks(w).count(n) for w in close_traces(n, h))
        assert b * (h + 1) >= 2 * n
        print("EE-134, n, tolerance, minimum", n, h, b)
    assert ranks("ABACDEDBFCFE").count(6) == 3
    rng = Random(135)
    for n in (24, 64, 144):
        z = []
        w = list(range(n)) * 2
        for _ in range(700):
            rng.shuffle(w)
            z.append(ranks(w).count(n))
        mean = sum(z) / len(z)
        print("EE-135 sample", n, mean, sum((x - mean) ** 2 for x in z) / len(z))
    assert least(ranks(A)) != least(ranks(B)) and deck(A) == deck(B)
    for i, j in zip("ABCDEFGH", "AFDECBHG"):
        assert least(ranks(A.replace(i, ""))) == least(ranks(B.replace(j, "")))
    for n in range(2, 9 if large else 7):
        size, count, pairs = scan(n)
        assert (size, count) == [
            (2, 1),
            (5, 1),
            (18, 2),
            (105, 8),
            (902, 10),
            (9749, 6),
            (127072, 1),
        ][n - 2]
        print("EE-136, cyclic records and distinct decks", n, size, size - count, pairs[:1])
