"""Exact cavity tests and periodic families in three dimensions."""
import argparse
from itertools import product


def search(n, goal):
    cells = list(product(range(n), repeat=3))
    N = n**3
    A = [
        sum(1 << j for j, w in enumerate(cells) if sum(abs(a - b) for a, b in zip(u, w)) == 1)
        for u in cells
    ]
    outer = sum(1 << i for i, r in enumerate(A) if r.bit_count() < 6)
    full = (1 << N) - 1
    steps = 0

    def go(mask, k, used):
        nonlocal steps
        steps += 1
        if k <= 0:
            # all solid components meet boundary
            solid = full ^ used
            reach = outer & solid
            q = reach
            while q:
                t = q & -q
                q ^= t
                new = A[t.bit_length() - 1] & solid & ~reach
                reach |= new
                q |= new
            return used if reach == solid else None
        if mask.bit_count() < k:
            return
        # greedy matching on the unused subgraph
        r = mask
        size = 0
        while r:
            t = r & -r
            r -= t
            size += 1
            z = r & A[t.bit_length() - 1]
            r ^= z & -z
        if size < k:
            return
        if any(used & v == v for v in A if v.bit_count() == 6):
            return
        t = mask & -mask
        i = t.bit_length() - 1
        return go(mask & ~A[i] ^ t, k - 1, used | t) or go(mask ^ t, k, used)

    res = go(full, goal, 0)
    print(n, goal, steps, res)

    # Any smaller subfamily would remain attached on refilling other isolated cells.
    assert res is None


from itertools import product

pattern = "#.....#.#....#.#.#.##....#.#..#...#..#.#..#.#....#.##....#.#..#."


def tile(n):
    return {
        u
        for u in product(range(n), repeat=3)
        if pattern[(u[0] % 4) * 16 + (u[1] % 4) * 4 + (u[2] % 4)] == "#"
    }


def stripe(m):
    n = 3 * m
    h = {u for u in product(range(n), repeat=3) if sum(u) % 3 == 0}
    for i in range(m):
        h.remove((3 * i, 0, 0))
        if i:
            h.remove(((3 * i - 3) % n, 3, 0))
    return h


def cells(n):
    return set(product(range(n), repeat=3))


def neighbors(u, n, torus):
    for k in range(3):
        for d in (-1, 1):
            v = u[k] + d
            if torus or 0 <= v < n:
                yield u[:k] + (v % n,) + u[k + 1 :]


def solid_graph(n, h, torus=False):
    V = cells(n)
    assert h <= V and all(w not in h for u in h for w in neighbors(u, n, torus))
    S = V - h
    return {u: [w for w in neighbors(u, n, torus) if w in S] for u in S}


def shell(n, h, damage=False):
    g = solid_graph(n, h)
    for lost in [None] + (list(g) if damage else []):
        seen = {v for v in g if v != lost and (0 in v or n - 1 in v)}
        q = list(seen)
        while q:
            for v in g[q.pop()]:
                if v != lost and v not in seen:
                    q.append(v)
                    seen.add(v)
        assert len(seen) == len(g) - (lost is not None)


def robust(m):
    # For every possible first deletion test connectedness and absence of
    # articulation vertices in what remains. This covers every second deletion.
    n = 3 * m
    h = stripe(m)
    g = solid_graph(n, h, True)
    assert len(h) == 9 * m**3 - 2 * m + 1
    for lost in [None] + list(g):
        order = {}

        def visit(v, parent):
            t = lo = order[v] = len(order)
            children = 0
            for u in g[v]:
                if u == parent or u == lost:
                    continue
                if u in order:
                    lo = min(lo, order[u])
                    continue
                children += 1
                a = visit(u, v)
                assert parent is None or a < t
                lo = min(lo, a)
            assert parent is not None or children <= 1
            return lo

        visit(next(v for v in g if v != lost), None)
        assert len(order) == len(g) - (lost is not None)
    print("torus", n, len(h), "survives two losses")


def parity(n):
    restored = {
        2: [],
        3: [],
        4: [(1, 2, 2), (2, 1, 2)],
        5: [(1, 2, 1), (1, 2, 3), (3, 1, 2), (3, 3, 2)],
    }
    return {v for v in cells(n) if sum(v) % 2 == (n != 5)} - set(restored[n])


def columns(n):
    def trial(a, b):
        return {
            (x, y, z)
            for x, y, z in cells(n)
            if (x + y + z) % 2 == b
            and ((x + 2 * y) % 5 != a or z == 0 or (n % 2 == 0 and z == n - 1))
        }

    return max((trial(a, b) for a in range(5) for b in range(2)), key=len)


def examples():
    def slice_at(n, h, k):
        return [
            "grid",
            ["".join("o" if (k, y, x) in h else "*" for x in range(n)) for y in range(n)],
        ]

    h = parity(5)
    return {
        453: [
            (
                f"Slice {k}",
                slice_at(5, h, k),
                "Circles are cavities. The four restored sites sit in slices 1 and 3.",
            )
            for k in range(5)
        ],
        454: [
            (
                "Vertical columns",
                [
                    "grid",
                    [
                        "".join("+" if (x + 2 * y) % 5 == 0 else "." for x in range(10))
                        for y in range(10)
                    ],
                ],
                "Each gold site is the footprint of a solid column.",
            ),
            (
                "Five directions",
                ["grid", [".....", "..*..", ".*+*.", "..*..", "....."]],
                "Staying put and the four horizontal moves give five different residues.",
            ),
        ],
        455: [
            (
                f"Periodic slice {k}",
                slice_at(4, tile(4), k),
                "Circles mark cavities. The pattern has 22 holes across the four layers.",
            )
            for k in range(4)
        ],
        456: [
            (
                "Six along each axis",
                slice_at(6, stripe(2), 0),
                "Fill three cells back in across the two interfaces of the periodic array.",
            ),
            (
                "Nine along each axis",
                slice_at(9, stripe(3), 0),
                "Slice zero through a 238-cavity array that survives any two further losses.",
            ),
        ],
    }


def main(large):
    for n, t in [(2, 4), (3, 13), (4, 30), (5, 59)]:
        h = parity(n)
        assert len(h) == t
        shell(n, h)
        if large or n < 5:
            search(n, t + 1)
    for n in [4, 5, 8, 12, 20, 30] if large else [4, 5, 8, 12]:
        h = columns(n)
        shell(n, h)
        print("column trial", n, len(h), (5 * len(h) - 2 * n**3) / n**2)
    for n in [4, 6, 8, 12] if large else [4, 6]:
        h = tile(n)
        shell(n, h, True)
        print("one loss", n, len(h))
    robust(2)
    if large:
        robust(3)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    main(p.parse_args().large)
