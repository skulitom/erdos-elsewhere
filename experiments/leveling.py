"""Discrete optimal transport on a board and a cycle.

Use --large for all boards through n=8 and all three circle optima through m=14.
The certificates need only integer and rational arithmetic. For each circle size
we record the unrestricted maximum, capped maximum and capped minimum. A record
contains work per edge, prices for (1,C_1,...,C_floor(m/2)) bounding the raw
integer cost T, and a lottery attaining the bound. Rotate and relabel each row
uniformly. The prices and lotteries were found by linear programming. None of
the checks depend on the optimizer or on floating point output.
"""
import argparse
from math import comb, factorial, isqrt, lcm
from fractions import Fraction as F
from itertools import permutations, product
from collections import Counter


def symmetries(p):
    m = len(p)
    for a in (p, tuple(map(p.index, range(m)))):
        for b in (a, a[::-1]):
            yield b
            yield tuple(m - 1 - x for x in b)


def spread(p):
    # One rook per row. Start by giving that rook all targets in its row.
    n = len(p)
    I = range(n)
    cost = [[max(abs(i - x), abs(p[i] - y)) for i in I] for x, y in product(I, repeat=2)]
    owner = [i for i in I for _ in I]
    while True:
        # arc i -> j is the cheapest target to transfer from i to j.
        edges = [[n + 1] * n for _ in I]
        which = [[None] * n for _ in I]
        for t, i in enumerate(owner):
            row = cost[t]
            for j, v in enumerate(row):
                delta = v - row[i]
                if delta < edges[i][j]:
                    edges[i][j], which[i][j] = delta, t
        price = [0] * n
        parent = [None] * n
        for _ in I:
            end = None
            for i in I:
                for j, w in enumerate(edges[i]):
                    if price[j] > price[i] + w:
                        price[j] = price[i] + w
                        parent[j] = i
                        end = j
            if end is None:
                break
        if end is None:
            # Each target attains the minimum adjusted price. Summing
            # cancels the potentials since every rook supplies n units.
            assert Counter(owner) == {i: n for i in I}
            value = sum(row[i] for row, i in zip(cost, owner))
            dual = n * sum(price) + sum(min(v - z for v, z in zip(row, price)) for row in cost)
            assert value == dual
            return value, owner
        # Follow predecessors onto a negative cycle. Rotating one
        # target per rook preserves all supplies and strictly cuts cost.
        for _ in I:
            end = parent[end]
        j = end
        savings = 0
        while True:
            i = parent[j]
            owner[which[i][j]] = j
            savings -= edges[i][j]
            j = i
            if j == end:
                break
        assert savings > 0


def rooks(n):
    I = tuple(range(n))
    best = n**3
    high = 0
    ties = set()
    count = 0
    for p in permutations(I):
        orbit = set(symmetries(p))
        if p != min(orbit):
            continue
        count += len(orbit)
        val, _ = spread(p)
        best = min(best, val)
        if val > high:
            high, ties = val, set()
        if val == high:
            ties.update(orbit)
    assert count == factorial(n)
    assert high == n * (n * n // 4)
    assert ties == ({I, I[::-1]} if n >= 4 else set(permutations(I)))
    print("EE-597", n, "boards", count, "min", best, "max", high, "ties", len(ties))


def configs(m):
    # Generate the lexicographically largest rotation of each pile row.
    # A periodic row would have repeat count dividing both m and m-1.
    a = [0] * m

    def extend(i, k, period):
        if i == m:
            if not k and period == m:
                yield a.copy()
            return
        x = a[i - period]
        if x <= k:
            a[i] = x
            yield from extend(i + 1, k - x, period)
        for y in range(max(0, k - (m - i - 1) * a[0]), min(x, k + 1)):
            a[i] = y
            yield from extend(i + 1, k - y, i + 1)

    for h in range(1, m):
        a[0] = h
        yield from extend(1, m - 1 - h, 1)


def features(a):
    m = len(a)
    return [1] + [sum(a[i] * a[i - d] for i in range(m)) for d in range(1, m // 2 + 1)]


def flows(a):
    m = len(a)
    H = [0]
    for x in a[:-1]:
        H.append(H[-1] + m * x - (m - 1))
    return H


def cost(a):
    H = flows(a)
    z = sorted(H)[len(a) // 2]
    return sum(abs(x - z) for x in H)


def check_row(m, a):
    H = flows(a)
    b = m * m // 4
    R = m * (m * m - 1)
    q = m * sum(x * x for x in H) - sum(H) ** 2
    median = sorted(H)[m // 2]
    w = sum(abs(x - median) for x in H)
    slack = m * m * R * (w - b) - b * (12 * q - m * R)
    assert slack >= 0 and (slack == 0) == (max(a) in (1, m - 1)), (a, q, w, slack)
    return w


def check_witness(m, r, capped):
    val, prices, lottery = r
    c = list(map(F, prices))
    den = lcm(*(v.denominator for v in c))
    target = [F(1)] + [F((m - 1) * (m - 2), m)] * (m // 2)
    assert len(c) == len(target) and sum(x * y for x, y in zip(c, target)) == F(val) * m * m, (
        m,
        r,
        1,
    )
    assert all(
        len(a) == m and sum(a) == m - 1 and min(a) >= 0 and (not capped or max(a) <= 2) and F(p) > 0
        for a, p in lottery
    )
    assert all(sum(F(p) * features(a)[i] for a, p in lottery) == t for i, t in enumerate(target)), (
        m,
        r,
        2,
    )
    assert sum(F(p) * cost(a) for a, p in lottery) == F(val) * m * m, (m, r, 3)
    return [int(v * den) for v in c], den


def certify(m):
    main, cap, small = CERTIFICATES[m]
    prices = [check_witness(m, r, i > 0) for i, r in enumerate((main, cap, small))]
    n = 0
    for a in configs(m):
        n += 1
        w = check_row(m, a)
        h = features(a)
        for i, (c, L) in enumerate(prices):
            if i and max(a) > 2:
                break
            z = sum(x * y for x, y in zip(h, c)) - w * L
            assert z >= 0 if i < 2 else z <= 0, (a, z, i)
    assert n * m == comb(2 * m - 2, m - 1)
    print(m, n, small[0], cap[0], main[0])


def balanced(n):
    """EE-598. Exact balanced-sign law, before the optional zero insertion."""
    if n == 2:
        return {(1, -1): F(1, 2), (-1, 1): F(1, 2)}
    s = n // 2
    e = s % 2
    p = (F(s * s, n - 1) - e) / (s * s - e)
    half = balanced(s + e)
    out = Counter()
    for sign in (-1, 1):
        out[(sign,) * s + (-sign,) * s] += p / 2
        if e:
            # force the first sum to equal sign
            left = Counter()
            for v, q in half.items():
                left[tuple(-v[-1] * sign * x for x in v[:-1])] += q
        else:
            left = half
        for x, q in left.items():
            for y, r in left.items():
                out[x + tuple(-z for z in y[::-1])] += (1 - p) * q * r / 2
    return out


def check_balanced(n):
    law = balanced(n)
    assert sum(law.values()) == 1
    assert all(sum(x) == 0 and p >= 0 for x, p in law.items())
    for i in range(n):
        assert sum(p * x[i] for x, p in law.items()) == 0
        for j in range(i):
            assert sum(p * x[i] * x[j] for x, p in law.items()) == -F(1, n - 1)
    return sum(p * sum(abs(sum(x[:j])) for j in range(n)) / n for x, p in law.items())


def check_waves(K):
    """EE-599/600. Set H=1. Check the cyclic covariance without Fourier transforms."""
    profile = [F(0)] * K
    total = F(0)
    d = 1
    while d < K:
        p = F(3 * K * K, 4 * d * d * (K * K - 1))
        total += p
        x = [0] * K
        for j in range(2 * d):
            x[j * K // (2 * d)] = (-1) ** j
        assert sum(x) == 0
        for t in range(K):
            profile[t] += p * F(sum(x[i] * x[i - t] for i in range(K)), K)
        d *= 2
    assert total == 1
    for t in range(K):
        assert profile[t] == F(3 * K, K * K - 1) * (int(t == 0) - F(1, K))


def check_rounding(m):
    """Check both ways to choose amplitudes, including uneven last blocks."""
    K = 1 << (isqrt(m).bit_length() - 1)
    L = m // K // 2 * 2
    u = K * L
    fac = (1 - F(1, K * K)) / 3
    n = m - 1
    q = n % K
    beta = F(q * (K - q), K * (K - 1))
    square = (n - K * beta) * fac
    H = isqrt(int(square))
    assert H * H <= square <= (H + 1) ** 2 and H + 1 <= n // K
    for J in range(3):
        for t in range(J % 2, m - u + 1, 2):
            base, extra = divmod((t - J) // 2, K)
            r = [2 * (base + (i < extra)) + (i < J) for i in range(K)]
            assert sum(r) == t and sum(x % 2 for x in r) == J
            gamma = (u - J - F(t * t, u)) / (u - 1)
            beta = (sum(x * x for x in r) - F(t * t, K)) / (K - 1)
            square = K * (L * gamma - beta) * fac
            H = isqrt(int(square)) // 2 * 2
            assert H * H <= square <= (H + 2) ** 2
            assert H + 2 + max(map(abs, r)) <= L - 1
            assert gamma * (1 - F(1, u)) + F(t * t, u * u) == 1 - F(J, u)
            assert beta + square / (K * fac) == L * gamma


CERTIFICATES = {
    3: [
        ["8/27", ["4", "-2"], [[[2, 0, 0], "1/3"], [[1, 1, 0], "2/3"]]],
        ["8/27", ["4", "-2"], [[[2, 0, 0], "1/3"], [[1, 1, 0], "2/3"]]],
        ["8/27", ["4", "-2"], [[[2, 0, 0], "1/3"], [[1, 1, 0], "2/3"]]],
    ],
    4: [
        [
            "13/32",
            ["14", "-3", "-2"],
            [[[2, 1, 0, 0], "1/2"], [[2, 0, 1, 0], "1/4"], [[1, 1, 1, 0], "1/4"]],
        ],
        [
            "13/32",
            ["14", "-3", "-2"],
            [[[2, 1, 0, 0], "1/2"], [[2, 0, 1, 0], "1/4"], [[1, 1, 1, 0], "1/4"]],
        ],
        [
            "13/32",
            ["14", "-3", "-2"],
            [[[2, 1, 0, 0], "1/2"], [[2, 0, 1, 0], "1/4"], [[1, 1, 1, 0], "1/4"]],
        ],
    ],
    5: [
        [
            "12/25",
            ["36", "-4", "-6"],
            [[[2, 1, 0, 0, 1], "12/25"], [[2, 0, 2, 0, 0], "9/25"], [[1, 1, 1, 1, 0], "4/25"]],
        ],
        [
            "12/25",
            ["36", "-4", "-6"],
            [[[2, 1, 0, 0, 1], "12/25"], [[2, 0, 2, 0, 0], "9/25"], [[1, 1, 1, 1, 0], "4/25"]],
        ],
        [
            "264/625",
            ["144/5", "-16/5", "-22/5"],
            [[[2, 2, 0, 0, 0], "9/25"], [[2, 0, 1, 1, 0], "12/25"], [[1, 1, 1, 1, 0], "4/25"]],
        ],
    ],
    6: [
        [
            "143/252",
            ["59", "-22/7", "-38/7", "-3"],
            [
                [[3, 0, 1, 0, 1, 0], "1/21"],
                [[3, 0, 0, 2, 0, 0], "1/14"],
                [[2, 1, 1, 0, 0, 1], "11/21"],
                [[2, 1, 0, 0, 2, 0], "5/14"],
            ],
        ],
        [
            "121/216",
            ["46", "-2", "-7/2", "-9/4"],
            [
                [[2, 2, 1, 0, 0, 0], "1/12"],
                [[2, 1, 1, 0, 0, 1], "1/3"],
                [[2, 1, 0, 2, 0, 0], "1/12"],
                [[2, 1, 0, 0, 2, 0], "1/2"],
            ],
        ],
        [
            "53/108",
            ["61", "-4", "-6", "-3"],
            [
                [[2, 1, 2, 0, 0, 0], "5/12"],
                [[2, 1, 1, 1, 0, 0], "1/4"],
                [[2, 1, 0, 2, 0, 0], "1/4"],
                [[2, 0, 1, 1, 1, 0], "1/12"],
            ],
        ],
    ],
    7: [
        [
            "1068/1715",
            ["504/5", "-16/5", "-6", "-36/5"],
            [
                [[3, 0, 0, 3, 0, 0, 0], "13/70"],
                [[2, 1, 1, 0, 0, 1, 1], "24/35"],
                [[2, 1, 0, 0, 1, 2, 0], "3/70"],
                [[2, 0, 2, 0, 2, 0, 0], "3/35"],
            ],
        ],
        [
            "208/343",
            ["64", "-1", "-3", "-4"],
            [
                [[2, 2, 1, 0, 0, 0, 1], "5/28"],
                [[2, 2, 0, 0, 2, 0, 0], "1/28"],
                [[2, 1, 0, 0, 1, 2, 0], "19/28"],
                [[2, 0, 2, 0, 2, 0, 0], "3/28"],
            ],
        ],
        [
            "178/343",
            ["124", "-6", "-8", "-9"],
            [
                [[2, 2, 0, 0, 2, 0, 0], "1/14"],
                [[2, 1, 1, 2, 0, 0, 0], "11/14"],
                [[2, 0, 2, 0, 2, 0, 0], "1/14"],
                [[2, 0, 2, 0, 1, 1, 0], "1/14"],
            ],
        ],
    ],
    8: [
        [
            "1937/2816",
            ["1970/11", "-4", "-82/11", "-102/11", "-5"],
            [
                [[3, 1, 1, 0, 0, 1, 1, 0], "1/2"],
                [[3, 1, 0, 0, 2, 0, 1, 0], "7/176"],
                [[3, 0, 0, 2, 0, 2, 0, 0], "5/176"],
                [[3, 0, 0, 1, 2, 1, 0, 0], "23/176"],
                [[2, 1, 1, 1, 0, 0, 1, 1], "53/176"],
            ],
        ],
        [
            "675/1024",
            ["124", "-5/3", "-9/2", "-37/6", "-13/4"],
            [
                [[2, 2, 1, 1, 0, 0, 1, 0], "3/8"],
                [[2, 2, 1, 0, 0, 2, 0, 0], "9/32"],
                [[2, 2, 0, 2, 1, 0, 0, 0], "1/16"],
                [[2, 1, 0, 2, 0, 0, 2, 0], "1/32"],
                [[2, 1, 0, 0, 2, 0, 2, 0], "1/4"],
            ],
        ],
        [
            "55/96",
            ["572/3", "-35/6", "-25/3", "-59/6", "-16/3"],
            [
                [[2, 2, 2, 0, 0, 1, 0, 0], "3/8"],
                [[2, 1, 2, 0, 0, 2, 0, 0], "7/24"],
                [[2, 1, 1, 1, 2, 0, 0, 0], "1/12"],
                [[2, 0, 2, 0, 1, 1, 1, 0], "5/24"],
                [[2, 0, 1, 1, 1, 1, 1, 0], "1/24"],
            ],
        ],
    ],
    9: [
        [
            "16459/22599",
            ["7659/31", "-120/31", "-224/31", "-277/31", "-316/31"],
            [
                [[3, 1, 1, 1, 0, 0, 1, 1, 0], "145/279"],
                [[3, 1, 1, 1, 0, 0, 0, 2, 0], "16/279"],
                [[3, 1, 0, 0, 1, 3, 0, 0, 0], "43/279"],
                [[2, 1, 1, 1, 0, 0, 1, 1, 1], "13/93"],
                [[2, 1, 1, 0, 0, 1, 1, 2, 0], "4/31"],
            ],
        ],
        [
            "56/81",
            ["168", "-1", "-4", "-6", "-7"],
            [
                [[2, 2, 2, 0, 1, 0, 0, 1, 0], "7/36"],
                [[2, 2, 2, 0, 0, 2, 0, 0, 0], "1/36"],
                [[2, 2, 1, 1, 0, 0, 2, 0, 0], "1/3"],
                [[2, 2, 0, 2, 2, 0, 0, 0, 0], "1/12"],
                [[2, 1, 0, 0, 1, 2, 0, 2, 0], "13/36"],
            ],
        ],
        [
            "436/729",
            ["1524/5", "-36/5", "-10", "-58/5", "-62/5"],
            [
                [[2, 2, 2, 2, 0, 0, 0, 0, 0], "11/63"],
                [[2, 2, 0, 1, 1, 2, 0, 0, 0], "22/63"],
                [[2, 1, 1, 2, 0, 0, 2, 0, 0], "17/63"],
                [[2, 0, 2, 0, 2, 0, 1, 1, 0], "1/7"],
                [[2, 0, 2, 0, 1, 1, 1, 1, 0], "4/63"],
            ],
        ],
    ],
    10: [
        [
            "2039/2575",
            ["40682/103", "-462/103", "-865/103", "-1163/103", "-1334/103", "-1387/206"],
            [
                [[3, 1, 1, 1, 0, 0, 1, 1, 1, 0], "67/103"],
                [[3, 1, 1, 1, 0, 0, 1, 1, 0, 1], "9/1030"],
                [[3, 1, 1, 0, 0, 2, 0, 0, 1, 1], "107/515"],
                [[3, 1, 1, 0, 0, 1, 2, 0, 0, 1], "9/1030"],
                [[3, 1, 1, 0, 0, 0, 3, 0, 0, 1], "117/1030"],
                [[3, 1, 0, 0, 2, 0, 0, 3, 0, 0], "11/1030"],
            ],
        ],
        [
            "1863/2500",
            ["1161/5", "-2/5", "-18/5", "-31/5", "-38/5", "-41/10"],
            [
                [[2, 2, 2, 0, 2, 0, 0, 0, 1, 0], "1/25"],
                [[2, 2, 1, 1, 1, 0, 0, 0, 2, 0], "2/5"],
                [[2, 2, 1, 0, 0, 2, 0, 2, 0, 0], "16/75"],
                [[2, 2, 1, 0, 0, 0, 2, 2, 0, 0], "2/25"],
                [[2, 2, 0, 2, 1, 0, 0, 2, 0, 0], "7/75"],
                [[2, 2, 0, 2, 0, 2, 1, 0, 0, 0], "13/75"],
            ],
        ],
        [
            "5741/9000",
            ["4067/9", "-143/18", "-67/6", "-118/9", "-43/3", "-529/72"],
            [
                [[2, 2, 1, 2, 2, 0, 0, 0, 0, 0], "47/180"],
                [[2, 2, 0, 1, 2, 0, 0, 2, 0, 0], "19/180"],
                [[2, 2, 0, 1, 1, 1, 2, 0, 0, 0], "7/30"],
                [[2, 2, 0, 1, 0, 2, 2, 0, 0, 0], "3/40"],
                [[2, 1, 2, 0, 0, 2, 0, 2, 0, 0], "19/120"],
                [[2, 0, 2, 0, 2, 0, 1, 1, 1, 0], "1/6"],
            ],
        ],
    ],
    11: [
        [
            "248492/302137",
            ["124462/227", "-1103/227", "-2047/227", "-2732/227", "-3139/227", "-3430/227"],
            [
                [[3, 1, 1, 1, 1, 0, 0, 1, 1, 1, 0], "1225/2497"],
                [[3, 1, 1, 1, 1, 0, 0, 0, 1, 1, 1], "872/7491"],
                [[3, 1, 1, 1, 0, 0, 1, 0, 3, 0, 0], "812/7491"],
                [[3, 1, 1, 0, 0, 3, 0, 0, 0, 1, 1], "1541/7491"],
                [[3, 1, 1, 0, 0, 1, 3, 0, 0, 0, 1], "153/2497"],
                [[2, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1], "4/227"],
            ],
        ],
        [
            "1030/1331",
            ["380", "-1", "-5", "-8", "-10", "-11"],
            [
                [[2, 2, 2, 0, 2, 0, 0, 0, 2, 0, 0], "10/143"],
                [[2, 2, 1, 0, 2, 0, 0, 0, 2, 0, 1], "75/286"],
                [[2, 2, 1, 0, 0, 1, 2, 2, 0, 0, 0], "51/286"],
                [[2, 2, 0, 2, 2, 0, 1, 0, 0, 1, 0], "3/143"],
                [[2, 2, 0, 2, 1, 1, 0, 0, 0, 2, 0], "64/143"],
                [[2, 2, 0, 2, 0, 0, 2, 0, 0, 2, 0], "3/143"],
            ],
        ],
        [
            "147876/224939",
            ["108696/169", "-1526/169", "-2108/169", "-2468/169", "-2712/169", "-2828/169"],
            [
                [[2, 2, 2, 2, 2, 0, 0, 0, 0, 0, 0], "711/3718"],
                [[2, 2, 0, 1, 1, 0, 2, 2, 0, 0, 0], "58/169"],
                [[2, 2, 0, 0, 2, 2, 0, 0, 2, 0, 0], "17/286"],
                [[2, 2, 0, 0, 2, 0, 2, 0, 2, 0, 0], "95/1859"],
                [[2, 1, 1, 2, 0, 0, 2, 0, 2, 0, 0], "268/1859"],
                [[2, 0, 2, 0, 2, 0, 1, 1, 1, 1, 0], "392/1859"],
            ],
        ],
    ],
    12: [
        [
            "173429/195912",
            [
                "739906/907",
                "-4916/907",
                "-9524/907",
                "-12794/907",
                "-15368/907",
                "-16830/907",
                "-8672/907",
            ],
            [
                [[3, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 0], "597/3628"],
                [[3, 1, 1, 1, 1, 0, 0, 1, 1, 0, 2, 0], "451/5442"],
                [[3, 1, 1, 1, 1, 0, 0, 1, 1, 0, 1, 1], "713/5442"],
                [[3, 1, 1, 1, 0, 0, 2, 0, 0, 1, 1, 1], "991/5442"],
                [[3, 1, 1, 1, 0, 0, 1, 0, 3, 0, 0, 1], "418/2721"],
                [[3, 1, 1, 1, 0, 0, 0, 3, 0, 0, 1, 1], "961/3628"],
                [[3, 1, 1, 0, 0, 1, 3, 0, 0, 0, 1, 1], "19/907"],
            ],
        ],
        [
            "593/720",
            ["140604/265", "-189/265", "-278/53", "-457/53", "-2964/265", "-3336/265", "-1746/265"],
            [
                [[2, 2, 2, 0, 2, 0, 1, 0, 0, 0, 2, 0], "1/15"],
                [[2, 2, 2, 0, 1, 0, 0, 0, 2, 2, 0, 0], "19/120"],
                [[2, 2, 2, 0, 0, 0, 2, 2, 1, 0, 0, 0], "1/60"],
                [[2, 2, 1, 1, 1, 0, 0, 0, 2, 2, 0, 0], "23/120"],
                [[2, 2, 0, 2, 2, 0, 2, 0, 0, 0, 1, 0], "7/40"],
                [[2, 2, 0, 2, 1, 1, 1, 0, 0, 0, 2, 0], "9/40"],
                [[2, 2, 0, 2, 0, 2, 0, 2, 1, 0, 0, 0], "1/6"],
            ],
        ],
        [
            "9623/13824",
            [
                "64871/72",
                "-1913/192",
                "-499/36",
                "-18959/1152",
                "-21107/1152",
                "-3673/192",
                "-1847/192",
            ],
            [
                [[2, 2, 2, 2, 2, 0, 0, 0, 1, 0, 0, 0], "49/192"],
                [[2, 2, 2, 0, 0, 0, 2, 1, 2, 0, 0, 0], "3/64"],
                [[2, 2, 0, 1, 1, 1, 0, 2, 2, 0, 0, 0], "29/192"],
                [[2, 2, 0, 1, 1, 0, 2, 1, 0, 2, 0, 0], "5/24"],
                [[2, 2, 0, 1, 0, 2, 2, 0, 0, 2, 0, 0], "5/64"],
                [[2, 1, 2, 0, 0, 2, 0, 2, 0, 2, 0, 0], "13/64"],
                [[2, 0, 2, 0, 2, 0, 2, 0, 1, 1, 1, 0], "11/192"],
            ],
        ],
    ],
    13: [
        [
            "2006/2197",
            ["1058", "-17/3", "-32/3", "-44/3", "-53/3", "-59/3", "-62/3"],
            [
                [[4, 0, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 0], "43/218"],
                [[3, 1, 1, 1, 1, 1, 0, 0, 1, 1, 0, 1, 1], "366/1417"],
                [[3, 1, 1, 1, 1, 1, 0, 0, 0, 1, 1, 1, 1], "70/1417"],
                [[3, 1, 1, 1, 0, 0, 3, 0, 0, 0, 1, 1, 1], "556/1417"],
                [[3, 1, 1, 1, 0, 0, 1, 1, 3, 0, 0, 0, 1], "45/2834"],
                [[3, 1, 1, 1, 0, 0, 0, 1, 1, 3, 0, 0, 1], "11/218"],
                [[3, 1, 1, 0, 0, 1, 1, 3, 1, 0, 0, 0, 1], "103/2834"],
            ],
        ],
        [
            "1880/2197",
            ["764", "-1", "-6", "-10", "-13", "-15", "-16"],
            [
                [[2, 2, 2, 0, 2, 0, 1, 0, 0, 1, 0, 2, 0], "186/871"],
                [[2, 2, 2, 0, 0, 0, 2, 2, 2, 0, 0, 0, 0], "1/13"],
                [[2, 2, 2, 0, 0, 0, 2, 2, 1, 1, 0, 0, 0], "64/871"],
                [[2, 2, 1, 0, 2, 1, 0, 0, 0, 2, 2, 0, 0], "180/871"],
                [[2, 2, 0, 2, 2, 0, 2, 0, 0, 0, 1, 1, 0], "21/67"],
                [[2, 2, 0, 2, 1, 1, 0, 2, 0, 0, 0, 2, 0], "22/871"],
                [[2, 2, 0, 2, 0, 2, 1, 1, 0, 0, 0, 2, 0], "79/871"],
            ],
        ],
        [
            "701956/990847",
            [
                "537307/451",
                "-4912/451",
                "-27271/1804",
                "-16179/902",
                "-35507/1804",
                "-37419/1804",
                "-868/41",
            ],
            [
                [[2, 2, 2, 2, 2, 2, 0, 0, 0, 0, 0, 0, 0], "991/5863"],
                [[2, 2, 2, 0, 0, 0, 2, 1, 1, 2, 0, 0, 0], "1/13"],
                [[2, 2, 0, 2, 0, 1, 1, 0, 2, 2, 0, 0, 0], "178/451"],
                [[2, 2, 0, 1, 1, 1, 1, 0, 2, 2, 0, 0, 0], "42/5863"],
                [[2, 2, 0, 1, 1, 0, 2, 2, 0, 0, 2, 0, 0], "1015/5863"],
                [[2, 2, 0, 0, 2, 0, 2, 0, 2, 0, 2, 0, 0], "276/5863"],
                [[2, 0, 2, 0, 2, 0, 2, 0, 1, 1, 1, 1, 0], "774/5863"],
            ],
        ],
    ],
    14: [
        [
            "587998/601965",
            [
                "527831/351",
                "-33367/5265",
                "-65098/5265",
                "-88919/5265",
                "-109838/5265",
                "-13711/585",
                "-131992/5265",
                "-26987/2106",
            ],
            [
                [[4, 0, 1, 0, 0, 1, 1, 3, 1, 1, 0, 0, 1, 0], "373/24570"],
                [[4, 0, 0, 0, 1, 1, 1, 3, 1, 1, 1, 0, 0, 0], "22/455"],
                [[3, 1, 1, 1, 1, 1, 0, 0, 1, 0, 2, 0, 1, 1], "551/12285"],
                [[3, 1, 1, 1, 1, 1, 0, 0, 0, 1, 1, 1, 1, 1], "7477/73710"],
                [[3, 1, 1, 1, 1, 0, 0, 2, 0, 0, 1, 1, 1, 1], "461/4095"],
                [[3, 1, 1, 1, 1, 0, 0, 1, 0, 3, 0, 0, 1, 1], "2993/12285"],
                [[3, 1, 1, 1, 1, 0, 0, 0, 3, 0, 0, 1, 1, 1], "14824/36855"],
                [[3, 1, 1, 1, 0, 0, 1, 1, 3, 0, 0, 0, 1, 1], "2/63"],
            ],
        ],
        [
            "733871/814282",
            [
                "1186321/1187",
                "-1247/1187",
                "-7188/1187",
                "-12413/1187",
                "-16180/1187",
                "-19163/1187",
                "-20756/1187",
                "-21401/2374",
            ],
            [
                [[2, 2, 2, 0, 2, 0, 2, 0, 0, 0, 1, 1, 1, 0], "1119/8309"],
                [[2, 2, 2, 0, 2, 0, 2, 0, 0, 0, 0, 2, 1, 0], "315/2374"],
                [[2, 2, 2, 0, 0, 2, 2, 0, 0, 0, 1, 2, 0, 0], "941/49854"],
                [[2, 2, 2, 0, 0, 0, 1, 2, 2, 1, 1, 0, 0, 0], "1179/8309"],
                [[2, 2, 1, 2, 0, 1, 1, 0, 0, 0, 2, 0, 2, 0], "1263/8309"],
                [[2, 2, 0, 2, 2, 0, 2, 0, 0, 2, 0, 0, 1, 0], "5083/49854"],
                [[2, 2, 0, 2, 2, 0, 1, 0, 0, 0, 2, 2, 0, 0], "2214/8309"],
                [[2, 2, 0, 2, 0, 2, 2, 0, 2, 0, 0, 0, 1, 0], "855/16618"],
            ],
        ],
        [
            "9426/12691",
            [
                "4759/3",
                "-3979/333",
                "-5500/333",
                "-6547/333",
                "-7352/333",
                "-7745/333",
                "-7922/333",
                "-8023/666",
            ],
            [
                [[2, 2, 2, 2, 2, 2, 1, 0, 0, 0, 0, 0, 0, 0], "41/2331"],
                [[2, 2, 2, 2, 0, 0, 1, 0, 2, 2, 0, 0, 0, 0], "41/1554"],
                [[2, 2, 2, 1, 2, 2, 2, 0, 0, 0, 0, 0, 0, 0], "183/1036"],
                [[2, 2, 0, 2, 0, 1, 1, 1, 0, 2, 2, 0, 0, 0], "61/259"],
                [[2, 2, 0, 2, 0, 1, 0, 2, 0, 2, 2, 0, 0, 0], "1039/3108"],
                [[2, 2, 0, 2, 0, 0, 2, 1, 0, 2, 2, 0, 0, 0], "11/666"],
                [[2, 2, 0, 1, 1, 1, 0, 2, 2, 0, 0, 2, 0, 0], "22/259"],
                [[2, 1, 1, 2, 0, 0, 2, 0, 2, 1, 0, 2, 0, 0], "4/37"],
            ],
        ],
    ],
}


def run(full):
    for n in range(2, 9 if full else 6):
        rooks(n)
    print("sites, rotation classes, capped min, capped max, unrestricted max")
    for m in range(3, 15 if full else 10):
        certify(m)
    for n in range(2, 15 if full else 11, 2):
        print("EE-598 balanced signs", n, "prefix cost", check_balanced(n))
    for k in range(1, 8 if full else 6):
        check_waves(2**k)
    for m in (1024, 1037, 1087, 4095, 4096, 6821, 16383):
        check_rounding(m)
    print("EE-599/600 checked wave covariance and rounding examples")


def examples():
    return {
        597: [
            (
                "Rooks on a diagonal",
                ["grid", ["O...", ".O..", "..O.", "...O"]],
                "Each rook has four units. Each square must receive one.",
            ),
            (
                "A shipment costing 16",
                ["grid", ["0012", "0012", "1123", "3233"]],
                "A digit gives the row of the supplying rook, counting from zero. Each appears four times.",
            ),
            (
                "Swap the middle rooks",
                ["grid", ["O...", "..O.", ".O..", "...O"]],
                "Each rook can now serve the two by two square containing it.",
            ),
            (
                "A shipment costing 12",
                ["grid", ["0011", "0011", "2233", "2233"]],
                "The four rooks each make three deliveries one king step away. All twelve squares without a rook must receive at least one step of work.",
            ),
        ],
        598: [
            (
                "Two singletons and a pair",
                ["flow", [2, 0, 1, 1, 0], 0],
                "Choose a site to close its incoming edge. The numbers show tokens. Can you bring the cost down to 8/25?",
            ),
            (
                "Two adjacent pairs",
                ["flow", [2, 2, 0, 0, 0], 1],
                "Each colored arrow moves mass to balance the sites. The cheapest shipment costs 16/25 per edge.",
            ),
            (
                "One vacancy",
                ["flow", [1, 1, 1, 1, 0], 2],
                "One token everywhere but the last site. Each occupied site can spare one fifth of a unit.",
            ),
            (
                "Removing the cap",
                ["flow", [4, 0, 0, 0, 0], 3],
                "Four tokens at one site cost 24/25 per edge. Mixing this row with the previous one can reduce the expected cost.",
            ),
        ],
        599: [
            (
                "A crowd of five",
                ["flow", [2, 2, 1, 0, 0, 0], 1],
                "Choose a site to close its incoming edge. For six sites two choices can minimize the work.",
            ),
            (
                "Four occupied sites in a row",
                ["flow", [2, 1, 1, 0, 0, 1], 2],
                "The last and first sites are neighbors. No site starts with more than two tokens.",
            ),
            (
                "The pairs move apart",
                ["flow", [2, 1, 0, 2, 0, 0], 5],
                "After balancing, every site will hold five sixths. The best cost here is 17/36 per edge.",
            ),
            (
                "Changing the last gap",
                ["flow", [2, 1, 0, 0, 2, 0], 3],
                "This placement alone receives half the probability in the maximizing six-site lottery.",
            ),
        ],
        600: [
            (
                "Where should the flow stop?",
                ["flow", [2, 1, 0, 0, 1], 0],
                "Choose a site to close its incoming edge. The numbers show tokens. Try to reach 14/25 per edge. This row has weight 12/25.",
            ),
            (
                "Two separated pairs",
                ["flow", [2, 0, 2, 0, 0], 4],
                "This row has weight 9/25. Choose a different cut and watch the flow change.",
            ),
            (
                "One empty site",
                ["flow", [1, 1, 1, 1, 0], 2],
                "This row has weight 4/25. The three best costs average to 12/25 with the indicated weights.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    run(parser.parse_args().large)
