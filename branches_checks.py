"""Finite checks for Branches. Python 3.10+, standard library."""


def check_station():
    """EE-016. Bound the travel of five sample optimizers by integer bisection."""
    from itertools import product

    # The tripod. At p=1.5 even 4 sqrt(4) + sqrt(6) < 16. At p=2 the
    # forces are 16,16,6. At p=3 the balance on B is exact at 2/13.
    assert 16 > 4*2+3 and 6 < 3**2
    assert 16 <= 16+6
    assert 4*(4*13-2)**2 == 16*(13+2)**2 + (6*13+2)**2
    assert 6**4 > 16 + 4*4**4

    # u,v name an edge, a is distance from u in units of 1/S.
    S = 4096

    def station(ds, w, q):
        n = len(ds)
        force = [[w[i] * ds[u][i]**q for i in range(n)] for u in range(n)]
        for u, v, length, side in edges:
            def slope(t):
                return sum((w[i] * (ds[u][i]*S + t)**q if near_u else
                            -w[i] * (ds[u][i]*S - t)**q)
                           for i, near_u in enumerate(side))

            # An edge with both endpoints pulled inward contains the optimizer.
            if (sum(f if b else -f for f, b in zip(force[u], side)) < 0 and
                    sum(f if b else -f for f, b in zip(force[v], side)) > 0):
                lo, hi = 0, S*length
                while hi-lo > 1:
                    t = (lo+hi)//2
                    if slope(t) < 0:
                        lo = t
                    else:
                        hi = t
                return u, v, lo

        for u in range(n):
            if all(sum(f if b == (u == a) else -f
                       for f, b in zip(force[u], side)) >= 0
                   for a, b0, _, side in edges if u in (a, b0)):
                return u, u, 0
        raise AssertionError("No optimum found")

    def distance(ds, first, last):
        a, b, x = first
        u, v, y = last
        if (a, b) == (u, v):
            return abs(x-y)
        return min(i + ds[p][q]*S + j
                   for p, i in ((a, x), (b, ds[a][b]*S-x))
                   for q, j in ((u, y), (v, ds[u][v]*S-y)))

    count = 0
    for n in range(2, 7):
        for parents in product(*(range(i) for i in range(1, n))):
            ds = [[0]*n for _ in range(n)]
            for j, i in enumerate(parents, 1):
                for k in range(j):
                    ds[j][k] = ds[k][j] = 1+(i+j) % 3 + ds[i][k]
            edges = [(i, j, ds[i][j], [ds[i][k] < ds[j][k] for k in range(n)])
                     for j, i in enumerate(parents, 1)]
            diameter = max(map(max, ds))
            for w in product((1, 3), repeat=n):
                path = [station(ds, w, q) for q in (1, 2, 4, 8, 16)]
                trip = sum(distance(ds, x, y) for x, y in zip(path, path[1:]))
                # Each trip has two endpoints, each within 1/S of its true value.
                assert 2*(trip+8) <= diameter*S
                count += 1
    assert count == 8564
    print(f"EE-016  Five sample exponents satisfy the bound on {count:,} weighted trees.")


def check_leg():
    """EE-017. Enumerate cyclic tours, minimizing longest leg before total."""
    from itertools import combinations, permutations, product

    def routes(n):
        # Fix leaf zero first. Reverse tours have identical scores.
        return [tuple(zip((0,) + order, order + (0,))) for order in permutations(range(1, n))
                if order[0] < order[-1]]

    def score(tours, d):
        def pair(tour):
            lengths = [d[i][j] for i, j in tour]
            return max(lengths), sum(lengths)

        values = [pair(t) for t in tours]
        return min(values), min(x[1] for x in values)

    # Each internal edge is specified by the leaves on one side of its cut.
    # Zero internal lengths also cover contracted shapes.
    shapes = {
        4: [((0, 1),)],
        5: [((0, 1), (3, 4))],
        6: [((0, 1), (0, 1, 2), (4, 5)), ((0, 1), (2, 3), (4, 5))],
    }
    checked = 0
    for n, topologies in shapes.items():
        tours = routes(n)
        pairs = list(combinations(range(n), 2))
        for cuts in topologies:
            for weights in product((0, 1, 2, 4), repeat=len(cuts)):
                middle = {(i, j): sum(w for side, w in zip(cuts, weights)
                                     if (i in side) != (j in side)) for i, j in pairs}
                for spokes in product((1, 4), repeat=n):
                    d = [[0]*n for _ in range(n)]
                    for (i, j), length in middle.items():
                        d[i][j] = d[j][i] = spokes[i] + spokes[j] + length
                    W = sum(spokes) + sum(weights)
                    (_, L), shortest = score(tours, d)
                    assert shortest == 2*W and L <= 4*W
                    if n % 2 == 0:
                        assert (n+2)*L <= 4*n*W
                    checked += 1
    assert checked == 8768

    # Demo with four long and four short spokes. Try all 2,520 cyclic orders.
    tours = routes(8)
    d = [[0 if i == j else 20 if max(i, j) < 4 else 2 if min(i, j) >= 4 else 19
          for j in range(8)] for i in range(8)]
    assert len(tours) == 2520 and score(tours, d) == ((19, 152), 104)
    for t in tours:
        b = sum(i < 4 <= j for i, j in t)
        lengths = [d[i][j] for i, j in t]
        assert sum(lengths) == 88 + 16*b
        assert max(lengths) == (19 if b == 4 else 20)
    print(f"EE-017  {checked:,} weighted examples. Eight-leaf demo gives 104 unrestricted "
          "and 152 at the optimal cap of 19.")


def check_ruler():
    """EE-018. Check all leaf pairs at heights three and five."""
    from itertools import combinations, product

    def check(h, rows):
        n = 2**h
        positions = []
        for row in rows:
            x = [0, 0]  # Root 1 is at zero.
            assert len(row) == 2*n-2 and set(row) <= {"0", "1"}
            for node, bit in enumerate(row, 2):
                x.append(x[node//2] + (1 if bit == "1" else -1))
            positions.append(x)
        for a, b in combinations(range(n, 2*n), 2):
            distance = 2 * (a ^ b).bit_length()
            gaps = [abs(x[a] - x[b]) for x in positions]
            assert max(gaps) == distance and gaps.count(distance) == 2

    demo = ["01001100001111", "01010100011011", "01011000101101",
            "01100101000111", "01101010001110"]
    assert [int(s[::-1], 2) for s in demo] == [15410, 13866, 11546, 14502, 7254]
    check(3, demo)

    def ruler(g, i, j):
        def sign(path):
            s = path[0]
            a, b = (i, j) if s == 0 else (j, i)
            if len(path) <= 1+g or path[1+g] == a:
                return s
            if len(path) <= 3 or path[3] == b:
                return 1-s
            return s if len(path) <= 4 or path[4] == g else 1-s

        return "".join(str(sign(p)) for k in range(1, 6) for p in product(range(2), repeat=k))

    check(5, [ruler(*bits) for bits in product(range(2), repeat=3)])
    print("EE-018  Exactly two witnesses for each of 28 and 496 pairs on 5 and 8 rulers.")


def check_twins():
    """EE-019. Search all pairs of small trees on equal-length edge grids."""
    from itertools import combinations_with_replacement

    def canonical(tree):
        # Nested tuples encode rooted trees with the child order forgotten.
        def rooted(x, parent):
            return tuple(sorted(rooted(y, x) for y in tree[x] if y != parent))
        return min(rooted(x, None) for x in range(len(tree)))

    def shapes(edges):
        layer = [[()]]
        for n in range(1, edges + 1):
            distinct = {}
            for tree in layer:
                for i in range(n):
                    nxt = tree + [(i,)]
                    nxt[i] += (n,)
                    distinct[canonical(nxt)] = nxt
            layer = list(distinct.values())
        return layer

    def distances(tree):
        def row(start):
            d = [-1]*len(tree)
            todo = [start]
            d[start] = 0
            for i in todo:
                for j in tree[i]:
                    if d[j] == -1:
                        todo.append(j)
                        d[j] = d[i]+1
            return d
        return [row(i) for i in range(len(tree))]

    def possible(a, b, threshold, target):
        # A vertex is a location on the first tree paired with one on the second.
        # A legal placement is precisely a clique in this compatibility graph.
        xy = [(x, y) for x in range(len(a)) for y in range(len(b))]
        adj = [sum(1 << i for i, (u, v) in enumerate(xy)
                   if a[x][u] + b[y][v] >= threshold) for x, y in xy]

        def search(pool, need):
            if need == 0:
                return True
            # Greedily partition the candidates into independent color classes.
            order = []
            left, colors = pool, 0
            while left:
                colors += 1
                available = left
                while available:
                    bit = available & -available
                    index = bit.bit_length()-1
                    order.append((colors, index))
                    left ^= bit
                    available &= left & ~adj[index]
            # The prefix ending at color c can supply at most c vertices.
            for c, index in reversed(order):
                if c < need:
                    break
                if search(pool & adj[index], need-1):
                    return True
                pool ^= 1 << index
            return False

        return search((1 << len(xy))-1, target)

    for k, scale, count in [(2, 2, 3), (2, 3, 11), (3, 2, 11), (4, 2, 47)]:
        # Vertices lie on trees with k*scale edges of length 1/scale each.
        tables = [distances(t) for t in shapes(k*scale)]
        assert len(tables) == count
        for a, b in combinations_with_replacement(tables, 2):
            assert not possible(a, b, 2*scale, k*k+2)
        print(f"EE-019  k = {k}, step 1/{scale}, checked {count*(count+1)//2} "
              f"pairs of shapes. No packing of {k*k+2} labels.")


if __name__ == "__main__":
    check_station()
    check_leg()
    check_ruler()
    check_twins()
