"""Queues for unit tickets, EE-125 to EE-128. Use --large for the full checks."""
import sys
from math import sqrt
from itertools import permutations, combinations_with_replacement
from collections import defaultdict


def equal(n):
    def gen(a, b, c, w):
        if not (a + b + c):
            yield w
        if a:
            yield from gen(a - 1, b, c, w + "1")
        if b:
            yield from gen(a, b - 1, c, w + "2")
        if c:
            yield from gen(a, b, c - 1, w + "3")

    yield from gen(n, n, n, "")


def reserve(w):
    s = t = l = r = 0
    for a in w:
        s += (a == "2") - (a == "1")
        t += (a == "3") - (a == "2")
        l = max(t, l)
        r = max(r, s + 2 * l)
    return r


def cyclic(w):
    return min(reserve(w[i:] + w[:i]) for i in range(len(w)))


def distribution(n):
    M = {(0, 0, 0, 0, 0): 1}
    for _ in range(3 * n):
        N = defaultdict(int)
        for (a, b, c, l, r), w in M.items():
            if a < n:
                N[a + 1, b, c, l, r] += w
            if b < n:
                N[a, b + 1, c, l, max(r, b + 1 - a + 2 * l)] += w
            if c < n:
                k = max(l, c + 1 - b)
                N[a, b, c + 1, k, max(r, b - a + 2 * k)] += w
        M = N
    return [sum(x for (*_, y), x in M.items() if y == r) for r in range(3 * n + 1)]


def canonical(n):
    for w in equal(n):
        if w[0] == "1" and all(w <= w[i:] + w[:i] for i in range(1, len(w)) if w[i] == "1"):
            yield w


def act(t, b):
    a, d = t
    if b == 1:
        return (a + 1, d)
    if b == 2:
        return (a - 1, d + 1) if a else None
    if d:
        return (a, d - 1)
    if a >= 2:
        return (a - 2, d)


def possible(rows, r):
    k = len(rows[0])
    states = {((r, 0),) * k}
    for row in rows:
        nxt = set()
        orders = set(permutations(row))
        for X in states:
            for y in orders:
                Y = tuple(map(act, X, y))
                if None not in Y:
                    nxt.add(tuple(sorted(Y)))
        states = nxt
    return bool(states)


def groups(k, m):
    # Sorting a group can only help the pooled prefix inequalities.
    n = k * m // 3
    R = list(combinations_with_replacement((1, 2, 3), k))

    def walk(p, a, b, c):
        if len(p) == m:
            yield p
            return
        for row in R:
            x, y, z = a + row.count(1), b + row.count(2), c + row.count(3)
            if n >= x >= y >= z:
                yield from walk(p + [row], x, y, z)

    yield from walk([], 0, 0, 0)


def fork(k, r):
    # State is singles, twos, threes. Fives are never useful for change.
    X = {(k + r, 2 * k, k)}
    for i in range(k):
        X = {
            (a - u, b - v, c - w)
            for a, b, c in X
            for u, v, w in ((4, 0, 0), (2, 1, 0), (0, 2, 0), (1, 0, 1))
            if a >= u and b >= v and c >= w
        }
    return X


def handles_both(k, r):
    return any(a >= k and a + 2 * b >= 4 * k for a, b, c in fork(k, r))


def examples():
    w = "111111333333222222"
    R = [reserve(w[i:] + w[:i]) for i in range(18)]
    sh = w[14:] + w[:14]

    def show(n):
        v = distribution(n)
        return ["bars", v, list(map(str, range(len(v)))), list(range(0, len(v), 2))]

    return {
        125: [
            (
                "One of each",
                show(1),
                "There are six orders. Highlighted bars count the queues requiring an even number of initial singles.",
            ),
            (
                "Two of each",
                show(2),
                "By reserve size zero through six, the even bars total 50 and the odd bars total 40.",
            ),
        ],
        126: [
            (
                "Three blocks",
                ["ribbon", [w, sh]],
                "Six of each bill, shown at the original opening and starting with the last four twos.",
            ),
            (
                "Move the opening",
                ["bars", R, None, [14]],
                "Try the eighteen openings in order. The minimum reserve is four, at the cut marked in coral.",
            ),
        ],
        127: [
            (
                "Original groups",
                ["ribbon", ["11", "23", "23"]],
                "The single queue works with no starting cash. Each row is now one simultaneous round.",
            ),
            (
                "Separate tills",
                ["ribbon", ["123", "132"]],
                "Read across each cashier’s line. With two starting singles each, both can make change at every step.",
            ),
        ],
        128: [
            (
                "No reserve",
                ["bars", [4 - z for z in range(5)], ["0", "1", "2", "3", "4"]],
                "At k = 4 and no reserve the maximum number of threes that can be spent is four minus the number z retained. The ending of twos demands z ≥ 4.",
            ),
            (
                "Three extra",
                [
                    "bars",
                    [min(3 + z - 4, 3 - 3 * z) for z in range(5)],
                    ["0", "1", "2", "3", "4"],
                    [1],
                ],
                "The smaller slack in the two necessary inequalities reaches zero only at z = 1. This fork can be handled with three extra singles.",
            ),
        ],
    }


if __name__ == "__main__":
    large = "--large" in sys.argv
    for n in (2, 4, 8, 16):
        a = distribution(n)
        if n == 2:
            assert a == [5, 16, 30, 19, 14, 5, 1]
        excess = sum(x * (-1) ** r for r, x in enumerate(a)) / sum(a)
        print("EE-125, n, bias, scaled", n, excess, sqrt(n) * excess)
    for n in range(1, 6 if large else 5):
        maximum = max(cyclic(w) for w in canonical(n))
        assert maximum == (2 * n + 2) // 3 == cyclic("1" * n + "3" * n + "2" * n)
        print("EE-126, n and maximum", n, maximum)
    p = [(1, 1), (2, 3), (2, 3)]
    assert not possible(p, 1) and possible(p, 2)
    for k, m in [(2, 6), (3, 4), (4, 3)]:
        a = list(groups(k, m))
        assert a and all(possible(x, 2) for x in a)
        print("EE-127, drawers, rounds and possible grouped inputs", k, m, len(a))
    for k in range(1, 13):
        r = (3 * k + 3) // 4
        assert handles_both(k, r) and not handles_both(k, r - 1)
        print("EE-128, k and fork reserve", k, r)
