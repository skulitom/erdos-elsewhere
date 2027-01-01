"""Invisible pursuit by breadth-first search. --large runs all pattern and star tests."""
import sys
from itertools import product
from itertools import combinations
from collections import deque


def moves(n, cycle=False):
    return [
        sum(1 << j for j in range(n) if abs(i - j) == 1 or (cycle and abs(i - j) == n - 1))
        for i in range(n)
    ]


def masks(n, k):
    return [sum(1 << i for i in a) for a in combinations(range(n), k)]


def search(adj, choices, rests=0, misses=0):
    n = len(adj)
    from functools import lru_cache

    @lru_cache(None)
    def out(x):
        r = 0
        while x:
            b = x & -x
            x -= b
            r |= adj[b.bit_length() - 1]
        return r

    init = ((1 << n) - 1,) * ((rests + 1) * (misses + 1))
    q = deque([(init, ())])
    seen = {init}
    while q:
        state, w = q.popleft()
        for a in choices:
            res = []
            for i, u in enumerate(state):
                r, s = divmod(i, misses + 1)
                unseen = u & ~a
                if s:
                    unseen |= state[i - 1] & a
                v = out(unseen)
                if r:
                    v |= state[i - misses - 1] & ~a
                    if s:
                        v |= state[i - misses - 2] & a
                res.append(v)
            z = tuple(res)
            if not z[-1]:
                return w + (a,)
            if z not in seen:
                seen.add(z)
                q.append((z, w + (a,)))


def star(a, l=3):
    r = [0] * (1 + a * l)
    for i in range(a):
        p = 0
        for j in range(1, l + 1):
            t = i * l + j
            r[t] |= 1 << p
            r[p] |= 1 << t
            p = t
    return r


def count(n, rests):
    h = (1 << n) - 1
    d = {(h,) * (rests + 1): 1}
    seen = set(d)
    for i in range((rests + 2) * (n - 2)):
        e = {}
        for st, c in d.items():
            for a in masks(n, 1):
                rem = [x & ~a for x in st]
                t = tuple(
                    (((x << 1) & h) | (x >> 1) | (rem[j - 1] if j else 0))
                    for j, x in enumerate(rem)
                )
                if t not in seen:
                    e[t] = e.get(t, 0) + c
        d = e
        seen.update(e)
        if (0,) * (rests + 1) in d:
            return i + 1, d[(0,) * (rests + 1)]


def rotations(n, p):
    return [sum(1 << ((j + i) % n) for i in p) for j in range(n)]


def rigid(n, k):
    adj = moves(n, True)

    def tryit(p):
        return search(adj, rotations(n, p))

    simple = [x for x in [tryit(list(range(k))), tryit(list(range(0, 2 * k, 2)))] if x]
    win = min(simple, key=len)
    best = len(win)
    seen = set()
    for p in combinations(range(n), k):
        if p[0]:
            break
        if p in seen:
            continue
        seen.update(tuple(sorted((s * i + j) % n for i in p)) for s in (1, -1) for j in range(n))
        z = tryit(p)
        if z and len(z) < best:
            best = len(z)
            print("counterexample", n, k, p, best, len(win))
    return best, win


def arms(a):
    # Permute arms to give every state a unique representative.
    adj = star(a, 4)
    n = len(adj)
    full = (1 << n) - 1
    options = masks(n, 2)

    def canonical(x):
        z = x & 1
        for j, b in enumerate(sorted((x >> (4 * i + 1)) & 15 for i in range(a))):
            z |= b << (4 * j + 1)
        return z

    q = deque([(full, 0)])
    seen = {full}
    while q:
        x, d = q.popleft()
        for lamps in options:
            bits = x & ~lamps
            y = 0
            while bits:
                b = bits & -bits
                bits -= b
                y |= adj[b.bit_length() - 1]
            if y == 0:
                return d + 1
            z = canonical(y)
            if z not in seen:
                seen.add(z)
                q.append((z, d + 1))


def wins_sweeps(n, rests, ds):
    h = (1 << n) - 1
    state = [h] * (rests + 1)
    for d in ds:
        for x in range(1, n - 1) if d else range(n - 2, 0, -1):
            u = [s & ~(1 << x) for s in state]
            state = [((s << 1) & h) | (s >> 1) | (u[i - 1] if i else 0) for i, s in enumerate(u)]
    return state[-1] == 0


def circle(n, lamps):
    return [
        "circle",
        list(range(n)),
        [[i, (i + 1) % n, 3] for i in range(n)],
        [1 if i in lamps else 0 for i in range(n)],
    ]


def track(n, p):
    return ["grid", ["." * i + "+" + "." * (n - i - 1) for i in p]]


def examples():
    return {
        173: [
            (
                "Five perches",
                track(5, [1, 2, 3] * 3),
                "Time runs downward, with one row per night. The three sweeps can point either way. Here all run to the right.",
            ),
            (
                "Six perches",
                track(6, [1, 2, 3, 4, 4, 3, 2, 1, 1, 2, 3, 4]),
                "For an even number of perches, reverse the sweep after each pass. Repeating the endpoint changes the parity being tested.",
            ),
        ],
        174: [
            (
                "Five passes",
                ["ribbon", ["123", "123", "123", "123", "123"]],
                "Read each row as one sweep. The five passes together tolerate one rest and one failed flash.",
            ),
            (
                "Night counts",
                ["bars", [9, 15, 18], ["Rest", "Both", "Twice"], [1]],
                "One rest costs nine nights. One rest and one failure cost fifteen together. Duplicating the first plan spends eighteen.",
            ),
        ],
        175: [
            (
                "Four lamps",
                circle(10, [0, 1, 2, 3]),
                "Start with four consecutive perches lit. The same pattern can turn as far as desired each night.",
            ),
            (
                "First turn",
                circle(10, [3, 4, 5, 6]),
                "Turn three places. Two more such turns complete a guaranteed search in four nights.",
            ),
            (
                "Independent",
                circle(10, [0, 2, 7, 9]),
                "The middle flash of the faster flexible plan lights 0, 2, 7 and 9. It cannot be obtained by rotating 0, 2, 4 and 6.",
            ),
        ],
        176: [
            (
                "Three arms",
                [
                    "graph",
                    [[0, 0]]
                    + [
                        [d * x, d * y]
                        for x, y in [(1, 0), (-0.86, 0.61), (-0.86, -0.61)]
                        for d in range(1, 5)
                    ],
                    [[i, 0 if i % 4 == 1 else i - 1] for i in range(1, 13)],
                    list(range(13)),
                    [1 if i in (0, 2) else 0 for i in range(13)],
                ],
                "The first pair of lights covers the center and perch 2. The eight-night plan in the note checks the three arms together.",
            ),
            (
                "Shortest times",
                ["bars", [6, 8, 10, 14, 16, 18, 22], list(range(2, 9)), [3, 6]],
                "The number of arms runs from two to eight. The cost jumps by four at five arms and again at eight.",
            ),
        ],
    }


if __name__ == "__main__":
    large = "--large" in sys.argv
    for n in range(4, 12):
        for r in range(5):
            expected = [
                ds
                for ds in product((0, 1), repeat=r + 2)
                if n % 2 or all(x != y for x, y in zip(ds, ds[1:]))
            ]
            assert all(wins_sweeps(n, r, ds) for ds in expected)
            assert count(n, r) == ((r + 2) * (n - 2), len(expected))
    print("EE-173 every shortest search for n=4..11 and r=0..4")
    for n in range(3, 10):
        for r, s in [(0, 1), (1, 1), (2, 1), (1, 2)]:
            plan = search(moves(n), masks(n, 1), r, s)
            assert len(plan) == (r + 2 * s + 2) * (n - 2)
    print("EE-174 mixed budgets checked through 9 perches")
    assert len(search(moves(10, True), masks(10, 4))) == 3
    for n in range(4, 17 if large else 13, 2):
        times = []
        for k in range(2, n // 2 + 1):
            best, plan = rigid(n, k)
            assert len(plan) == best
            if n == 10 and k == 4:
                assert best == 4
            times.append(best)
        print("EE-175", n, times)
    for a in range(2, 9 if large else 6):
        cost = arms(a)
        assert cost == 2 * a + 2 * ((a + 1) // 3)
        print("EE-176 arms", a, "minimum", cost)
