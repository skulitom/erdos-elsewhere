"""Reproduce EE-096 through EE-100 with integers and rational arithmetic.

The optional --large flag adds the exhaustive strip test at 18 panels and
the last two bridge sizes. Only the Python standard library is needed.
"""
from collections import Counter
from fractions import Fraction as Q
from functools import cache
from itertools import combinations, combinations_with_replacement, permutations, product
from math import comb, isqrt, prod
import sys

# EE-096. Each minimal-item choice fixes one more entry of a linear extension.
ROTATIONS = [(0, 1, 2), (1, 2, 0), (2, 0, 1), (0, 2, 1), (2, 1, 0), (1, 0, 2)]
RELATIONS = (
    [(3 + i, i) for i in range(3)]
    + [(3 + i, 6 + i) for i in range(3)]
    + [((i + 1) % 3, 6 + i) for i in range(3)]
)


def rankings(n, relations):
    C = Counter()

    def rec(left, p):
        if not left:
            C[p] += 1
            return
        for i in left:
            if not any(u in left and i == v for u, v in relations):
                rec(left - {i}, p + (i,) if i < 3 else p)

    rec(set(range(n)), ())
    return C


def cyclic(C):
    def majority(orders, i, j):
        return sum(w.index(i) < w.index(j) for w in orders) >= 2

    def cycle(orders):
        return majority(orders, 0, 1) == majority(orders, 1, 2) == majority(orders, 2, 0)

    total = sum(prod(C[w] for w in q) for q in product(ROTATIONS, repeat=3) if cycle(q))
    a, b, c, d, e, f = [C[w] for w in ROTATIONS]
    assert total == 6 * (a * b * c + d * e * f)
    return Q(total, sum(C.values()) ** 3)


def votes():
    assert cyclic(rankings(3, [])) == Q(1, 18)
    C = rankings(9, RELATIONS)
    assert [C[w] for w in ROTATIONS] == [234] * 3 + [243] * 3
    assert cyclic(C) == Q(1, 18) + Q(1, 16854) == Q(1406, 25281)
    assert cyclic(C) < Q(1, 16)
    print("EE-096", C, cyclic(C))


# EE-097. Bit zero represents the leftmost panel when displaying a pattern.
@cache
def patterns(n):
    """A one-bit word or a reversed extension on one side."""
    out = {1 << k for k in range(n)}
    for d in range(1, n // 2 + 1):
        for s in patterns(n - d):
            w = bin(s)[2:].zfill(n - d)
            out.add(int(w[:d][::-1] + w, 2))
            out.add(int(w + w[-d:][::-1], 2))
    return out


def punches(n):
    return sorted(p for p in patterns(n) if p.bit_count() == n // 2)


def bisections(row):
    return [
        p
        for p in punches(len(row))
        if all(
            2 * sum((p >> k) & 1 for k, t in enumerate(row) if t == c) == row.count(c)
            for c in set(row)
        )
    ]


def ribbons(n):
    """Rename the colors so the two smallest have sizes i <= j."""
    masks = punches(n)
    trials = 0
    for i in range(0, n // 3 + 1, 2):
        for A in combinations(range(n), i):
            a = sum(1 << k for k in A)
            good = [v for v in masks if (v & a).bit_count() == i // 2]
            rest = [1 << k for k in range(n) if k not in A]
            for j in range(i, (n - i) // 2 + 1, 2):
                for B in combinations(rest, j):
                    b = sum(B)
                    trials += 1
                    assert any((v & b).bit_count() == j // 2 for v in good), (n, a, b)
    return len(masks), trials


def check_folds(large):
    assert sorted(bisections("AABBCC")) == sorted([int("100110"[::-1], 2), int("011001"[::-1], 2)])
    assert not bisections("AABCBDDC")
    allowed = []
    for a, b, c, d in product((0, 1), repeat=4):
        w = "".join(map(str, (a, 1 - a, b, c, 1 - b, d, 1 - d, 1 - c)))
        if all(len(z) % 2 == 0 for z in w.strip("0").split("1")):
            allowed.append(w)
    assert set(allowed) == {"01110010", "10011100"}
    counts = [2, 4, 6, 16, 26, 72, 120, 334, 558]
    for n in range(2, 19 if large else 17, 2):
        total, trials = ribbons(n)
        assert total == counts[n // 2 - 1]
        if n == 18:
            assert trials == 32962066
        print("EE-097", n, total, "balanced masks", trials, "placements")


# EE-098. Compare conditional totals before dividing by the number of walks.
@cache
def ways(length, delta):
    return (
        comb(length, (length + delta) // 2)
        if abs(delta) <= length and (length + delta) % 2 == 0
        else 0
    )


def bridge(n):
    N = 2 * n
    best = []
    flat = []
    for t in range(1, N - 1):
        scores = [0] * (N - t - 1)
        v = 0
        for h in range(-min(t, N - t), min(t, N - t) + 1, 2):
            now = h * ways(N - t, -h)
            gains = [
                sum(
                    x * ways(k, x - h) * ways(N - t - k, -x)
                    for x in range(2 - (h + k) % 2, N - t - k + 1, 2)
                )
                for k in range(1, N - t)
            ]
            v += ways(t, h) * max(now, max(gains))
            for i, g in enumerate(gains):
                scores[i] += ways(t, h) * max(now, g)
        best.append(v)
        flat.append(max(scores))
    return (
        max(best),
        max(flat),
        [t + 1 for t, v in enumerate(best) if v == max(best)],
        [t + 1 for t, v in enumerate(flat) if v == max(flat)],
    )


def direct(n):
    """Independently list the bridges, grouped by the observed first height."""
    walks = []
    for rises in combinations(range(2 * n), n):
        h = [0]
        for j in range(2 * n):
            h.append(h[-1] + (1 if j in rises else -1))
        walks.append(h)
    adaptive = fixed = 0
    for t in range(1, 2 * n - 1):
        groups = {}
        for w in walks:
            groups.setdefault(w[t], []).append(w)
        value = 0
        totals = Counter()
        for h, group in groups.items():
            got = {}
            for u in range(t + 1, 2 * n):
                got[u] = max(h * len(group), sum(max(0, w[u]) for w in group))
                totals[u] += got[u]
            value += max(got.values())
        adaptive = max(adaptive, value)
        fixed = max(fixed, max(totals.values()))
    return adaptive, fixed


def check_stopping(large):
    gains = {}
    for n in list(range(2, 25)) + [30, 40] + ([60, 80] if large else []):
        A, F, ta, tf = bridge(n)
        if n <= 6:
            assert (A, F) == direct(n)
        if n == 4:
            assert (A, F, ta, tf) == (59, 58, [2], [3, 4])
        if n < 4:
            assert A == F
        else:
            assert 60 * A >= 61 * F
            gains[n] = Q(A, F)
    assert min(gains, key=gains.get) == 17
    print(
        "EE-098 smallest tested ratio at n=17",
        gains[17],
        "through 24 and at",
        [n for n in gains if n > 24],
    )


# EE-099. All arrows in GRID are in units of one fifth.
def sq(x, y):
    return x * x + y * y


GRID = tuple(
    (x, y)
    for x in range(-5, 6)
    for y in range(-5, 6)
    if sq(x, y) == 25 or (y == 0 and abs(x) in (1, 3))
)


def samples(n):
    for a in combinations_with_replacement(GRID, n):
        if all(sum(t) == 0 for t in zip(*a)):
            yield a


@cache
def cost(w):
    """Minimum possible largest squared block sum in units of 1/25."""
    root = sq(*map(sum, zip(*w)))
    if len(w) == 1:
        return root
    h = len(w) // 2
    return max(
        root,
        min(
            max(
                cost(tuple(w[i] for i in left)),
                cost(tuple(w[i] for i in range(len(w)) if i not in left)),
            )
            for rest in combinations(range(1, len(w)), h - 1)
            for left in [(0,) + rest]
        ),
    )


def populations(n):
    v = list(samples(n))
    hi, ex = max((cost(a), a) for a in v)
    assert hi <= 100
    return len(v), hi, ex


# Units of one twentieth for the next eight arrows.
A, P, R, L = (8, 0), (13, 15), (13, -15), (-20, 0)
PLANAR = (A, P, L, R, L, P, L, R)


def level(w, span):
    return [sq(*map(sum, zip(*w[i : i + span]))) for i in range(0, len(w), span)]


def check_tree():
    for n in (2, 4, 8):
        size, hi, ex = populations(n)
        assert (size, hi) == {2: (8, 25), 4: (48, 25), 8: (1484, 36)}[n]
        print("EE-099", n, size, "multisets, largest optimal squared load", Q(hi, 25))
    assert all(sq(*v) <= 400 for v in PLANAR)
    assert level(PLANAR, 8) == [0]
    assert cost(tuple(sorted(PLANAR))) == max(max(level(PLANAR, b)) for b in (1, 2, 4, 8)) == 666


# EE-100. Each profile maps occupancy to the number of arcs at that occupancy.
def fall(n, r):
    return prod(n - j for j in range(r))


def feat(C):
    k2 = sum(fall(x, 2) * c for x, c in C.items())
    return [
        1,
        k2,
        sum(fall(x, 3) * c for x, c in C.items()),
        sum(fall(x, 4) * c for x, c in C.items()),
        k2 * k2 - sum(fall(x, 2) ** 2 * c for x, c in C.items()),
    ]


def target(m, n):
    return [
        Q(1),
        Q(fall(n, 2), m),
        Q(fall(n, 3), m**2),
        Q(fall(n, 4), m**3),
        Q(fall(n, 4) * (m - 1), m**3),
    ]


def weights(L, m, n):
    """Solve the five profile equations by rational elimination."""
    K = [list(map(Q, r)) + [b] for r, b in zip(zip(*(feat(c) for c in L)), target(m, n))]
    for i in range(5):
        h = next(j for j in range(i, 5) if K[j][i])
        K[i], K[h] = K[h], K[i]
        K[i] = [x / K[i][i] for x in K[i]]
        for j in range(5):
            if j != i:
                K[j] = [x - K[j][i] * y for x, y in zip(K[j], K[i])]
    return [r[-1] for r in K]


def int_bound(m):
    b = m - 1
    return (isqrt((2 * b - 1) ** 2 + 8 * b**3) - (2 * b - 1)) // 2


def smooth_numerator(m, n, a, b):
    # ∏(X-c) c=a,a+1,b,b+1 in falling factorials
    poly = [1]
    for k in (a, a + 1, b, b + 1):
        poly = [(j - k) * v + (poly[j - 1] if j else 0) for j, v in enumerate(poly)] + [poly[-1]]
    return sum(z * fall(n, j) * m ** (4 - j) for j, z in enumerate(poly)) - m**3 * poly[0]


def obstruction(m, n):
    # sufficient to rule out this n when the result is negative
    top = min(n - 1, (n // m) * 2 + 10)
    return min(
        (smooth_numerator(m, n, a, b), a, b)
        for a in range(1, top - 1)
        for b in range(a + 2, top + 1)
    )


def candidates(m):
    """Discard sizes only with an explicit negative integer-polynomial test."""
    n = int_bound(m)
    ev = []
    while n >= 4:
        v = obstruction(m, n)
        if v[0] >= 0:
            break
        ev.append(v)
        n -= 1
    return n, ev


def parts(n, m, x=1):
    if m == 1:
        if n >= x:
            yield (n,)
        return
    for a in range(x, n // m + 1):
        for b in parts(n - a, m - 1, a):
            yield (a,) + b


def mean_pair(h, step=1, parity=0):
    """Use the two adjacent integers on a lattice to get mean h."""
    low = parity + step * ((h - parity) // step)
    p = Q(h - low, step)
    return [(low, 1 - p), (low + step, p)]


def sparse_law(m):
    """Construct the large-m example as a mixture of at most 16 profiles."""
    t = isqrt(isqrt(2 * m)) - 1
    n = m * t * t
    q = Q(m - 1, m)
    M3 = n * q * (1 - Q(2, m))
    M4 = m * (3 * t**4 * q * q + t * t * q * (1 - 6 * q / m))
    meanL = m - 1 - t * t
    varL = 2 * (m - 1) * (1 - Q(1, n))
    meanJ = (M3 + t**6 - t**4) / (6 * t**3)
    meanB = (M4 / t**4 - t**4 - meanL) / 12
    r = isqrt(int(varL))
    r -= (r + meanL - t) % 2
    assert r >= 0
    p = (varL - r * r) / (4 * r + 4)
    assert 0 <= p <= 1
    for dev, v in [(r, 1 - p), (r + 2, p)]:
        for L in [meanL - dev, meanL + dev]:
            for B, w in mean_pair(meanB):
                for J, u in mean_pair(meanJ, 2, B % 2):
                    A = L - 4 * B
                    I = t - 2 * J
                    assert ((A + I) % 2, (B + J) % 2) == (0, 0)
                    c = {
                        0: 1,
                        t * t: m - 1 - A - B,
                        t * t + t: (A + I) // 2,
                        t * t - t: (A - I) // 2,
                        t * t + 2 * t: (B + J) // 2,
                        t * t - 2 * t: (B - J) // 2,
                    }
                    if v * w * u:
                        yield c, v * w * u / 2


def certify(m, n, law):
    total = [0] * 5
    for c, w in law:
        assert c[0] == 1 and sum(c.values()) == m and min(c) >= 0 and min(c.values()) >= 0, (
            m,
            n,
            c,
        )
        assert sum(x * count for x, count in c.items()) == n and w > 0
        total = [x + w * y for x, y in zip(total, feat(c))]
    assert total == target(m, n), (m, n, total, target(m, n))


SMALL = [
    [
        7,
        14,
        [
            {0: 1, 1: 4, 5: 2},
            {0: 1, 1: 2, 2: 3, 6: 1},
            {0: 1, 1: 2, 3: 4},
            {0: 1, 1: 1, 2: 4, 5: 1},
            {0: 1, 2: 5, 4: 1},
        ],
    ],
    [
        8,
        18,
        [
            {0: 1, 1: 5, 6: 1, 7: 1},
            {0: 1, 1: 4, 2: 1, 6: 2},
            {0: 1, 1: 4, 4: 1, 5: 2},
            {0: 1, 2: 6, 6: 1},
            {0: 1, 2: 5, 4: 2},
        ],
    ],
    [
        9,
        23,
        [
            {0: 1, 1: 5, 6: 3},
            {0: 1, 1: 3, 4: 5},
            {0: 1, 2: 6, 5: 1, 6: 1},
            {0: 1, 2: 5, 3: 1, 5: 2},
            {0: 1, 2: 1, 3: 7},
        ],
    ],
    [
        10,
        28,
        [
            {0: 1, 2: 7, 7: 2},
            {0: 1, 2: 6, 4: 1, 6: 2},
            {0: 1, 2: 6, 5: 2, 6: 1},
            {0: 1, 2: 5, 3: 2, 6: 2},
            {0: 1, 3: 8, 4: 1},
        ],
    ],
    [
        11,
        33,
        [
            {0: 1, 1: 3, 3: 4, 6: 3},
            {0: 1, 2: 7, 6: 2, 7: 1},
            {0: 1, 2: 6, 3: 1, 6: 3},
            {0: 1, 2: 5, 3: 3, 7: 2},
            {0: 1, 3: 9, 6: 1},
        ],
    ],
    [
        12,
        39,
        [
            {0: 1, 1: 4, 5: 7},
            {0: 1, 2: 7, 6: 3, 7: 1},
            {0: 1, 2: 6, 3: 2, 7: 3},
            {0: 1, 3: 10, 9: 1},
            {0: 1, 3: 9, 6: 2},
        ],
    ],
]

# A hyperplane rules out one more point after the quartic tests.
# Each line gives coefficients of F_2,F_3,F_4,H and their upper bound.
SEPARATORS = {
    7: ((-210, 44, -5, 1), -3780),
    8: ((-380, 68, -6, 1), -9912),
    12: ((-92136, 14752, -1188, 45), -6790008),
}


def check_seven_arcs():
    """Count the outcomes for four named points without using the moment equations."""
    labels = list(product(range(7), repeat=4))
    totals = [0] * len(labels)
    # Use the integer weights in the note, before normalization.
    tickets = [911, 70, 713, 492, 3253]
    for c, w in zip(SMALL[0][2], tickets, strict=True):
        parts = [x for x, count in c.items() for _ in range(count)]
        assert len(parts) == 7 and sum(parts) == 14 and parts.count(0) == 1
        for row, copies in Counter(permutations(parts)).items():
            # Sample four different slots without replacement. A later draw
            # loses one available slot per previous draw from the same arc.
            for j, (a, b, u, v) in enumerate(labels):
                count = row[a] * (row[b] - (a == b))
                count *= row[u] - (u == a) - (u == b)
                count *= row[v] - (v == a) - (v == b) - (v == u)
                totals[j] += w * copies * count
    denominator = sum(tickets) * 5040 * 14 * 13 * 12 * 11
    assert sum(totals) == denominator
    assert all(t * 7**4 == denominator for t in totals)
    print("EE-100 each of the", len(labels), "ordered arc quadruples has probability 1/2401")


def check_arc():
    check_seven_arcs()
    one = [49, 20, 200, 15, 25, 34]
    assert one[0] * 7 == sum(one) == 343
    for k in range(1, 5):
        assert sum(w * fall(x, k) for x, w in enumerate(one)) * 7**k == 343 * fall(15, k)
    assert smooth_numerator(7, 16, 2, 5) == -1400
    for m, n, profiles in SMALL:
        W = weights(profiles, m, n)
        certify(m, n, zip(profiles, W))
        # All larger sizes up to the quadratic bound have either a quartic
        # witness or, for just the next size, a separating hyperplane.
        upper, ruled_out = candidates(m)
        assert upper == n + (m in SEPARATORS)
        if upper > n:
            coefficients, bound = SEPARATORS[m]

            def dot(z):
                return sum(a * b for a, b in zip(z[1:], coefficients))

            all_scores = [dot(feat(Counter((0,) + p))) for p in parts(upper, m - 1)]
            assert max(all_scores) == bound < dot(target(m, upper))
            if m == 7:
                assert len(all_scores) == 26 and dot(target(m, upper)) == Q(-183900, 49)
        print("EE-100 exact maximum", m, n, "quartic exclusions", len(ruled_out), "weights", W)
    # Verify the sign of the integer obstruction along the indicated subsequence.
    for q in [4, 6, 10, 20, 40, 100, 200, 1000, 10000]:
        s = q * q
        m = s * (2 * s + 1) // 4
        for h in (Q(1, 10), Q(1, 5)):
            n = m * (s - 1) + int(h * m)
            delta = Q(smooth_numerator(m, n, s - q, s + q), m**4)
            assert delta < 0 and abs(delta - 4 * s * h * (h - 1)) < 15
    for m in [128, 313, 648, 1000, 5000, 10**4, 10**6, 10**8, 10**12]:
        t = isqrt(isqrt(2 * m)) - 1
        n = m * t * t
        law = list(sparse_law(m))
        assert len(law) <= 16
        certify(m, n, law)
        print("EE-100 construction", m, "arcs", n, "points", len(law), "profiles")


def examples():
    labels = ["".join(map(str, w)) for w in ROTATIONS]
    counts = [234] * 3 + [243] * 3
    # Coordinates in three levels. Edges point up in the order diagram.
    levels = [[1, 1], [3, 1], [5, 1], [1, 0], [3, 0], [5, 0], [2, 2], [4, 2], [0, 2]]
    ratio = []
    for n in range(4, 25):
        a, f, _, _ = bridge(n)
        ratio.append(float(100 * Q(a - f, f)))
    seven = SMALL[0]
    W = weights(seven[2], 7, 14)
    mixture = []
    roman = ["I", "II", "III", "IV", "V"]
    for i, (profile, weight) in enumerate(zip(seven[2], W)):
        values = sorted(x for x, count in profile.items() for _ in range(count))
        assert len(values) == 7 and sum(values) == 14 and values.count(0) == 1
        caption = (
            "Fourteen points occupy six of seven arcs. The five profiles and their weights "
            "give one way to do this. Shuffle the arcs and point names, then scatter points uniformly within their arcs."
            if i == 0
            else f"Choose profile {roman[i]} with probability {weight}. The arc counts give "
            f"{feat(profile)[1] // 2} unordered pairs sharing an arc. The dots illustrate the counts."
        )
        mixture.append(
            (f"Profile {roman[i]} of five", ["sectors", values[-i:] + values[:-i]], caption)
        )
    assert [w * 5439 for w in W] == [911, 70, 713, 492, 3253]
    return {
        96: [
            (
                "The common constraints",
                [
                    "graph",
                    levels,
                    [[u, v, 0] for u, v in RELATIONS],
                    ["A0", "A1", "A2", "U0", "U1", "U2", "V0", "V1", "V2"],
                    [1, 1, 1, 0, 0, 0, 4, 4, 4],
                ],
                "Read each edge upward. Every ballot puts the lower item first. Only the relative order of the three gold items counts in the election.",
            ),
            (
                "One of each",
                ["ribbon", ["ABC", "BCA", "CAB"]],
                "The rows are ballots in preference order. Two voters put A ahead of B, two put B ahead of C, and two put C ahead of A.",
            ),
            (
                "A slight imbalance",
                ["bars", counts, labels, [3, 4, 5]],
                "Of 1,431 allowed ballots, 234 put the A indices in order 012. Each reverse rotation has 243. This raises the cycle probability above 1/18.",
            ),
        ],
        97: [
            (
                "The six-panel strip",
                ["ribbon", ["AABBCC", "100110"]],
                "A 1 marks a hole. The three holes hit one A, one B and one C. Fold the first two columns over their neighbors twice and punch on the left.",
            ),
            (
                "Unfold it",
                ["ribbon", ["    10", "  0110", "100110"]],
                "Read downward. Each line adds a reversed copy of the first two bits to the left end.",
            ),
            (
                "Four colors fail",
                ["ribbon", ["AABCBDDC", "01110010", "10011100"]],
                "These are the only fair patterns with every interior zero run even. Both have a forbidden interior triple of ones.",
            ),
        ],
        98: [
            (
                "Starting below zero",
                ["bars", [0, 0, 3, 2, 5], ["3", "4", "5", "6", "7"], [4]],
                "At time 2 of an eight-step bridge, suppose both steps were down. The bars total the payoffs over all continuations at each return time. Wait until 7.",
            ),
            (
                "Starting at zero",
                ["bars", [10, 8, 12, 8, 10], ["3", "4", "5", "6", "7"], [2]],
                "Same first look, now after one rise and one fall. The best second look moves to time 5. Each bar sums over 20 possible continuations.",
            ),
            (
                "The gain in percent",
                ["plot", [ratio, [100 / 60] * len(ratio)], ["Gain", "Threshold"]],
                "For n from 4 to 24, compare the percentage gain from adapting the return time with the proposed 100/60 percent guarantee. The closest approach is at n = 17.",
            ),
        ],
        99: [
            (
                "One forced pair",
                ["ribbon", ["+++++---", "12345678"]],
                "Five steps of length 3/5 point right and three unit steps point left. Any pairing puts two rightward steps together, forcing load at least 6/5.",
            ),
            (
                "The planar example",
                ["ribbon", ["APLRLPLR", "aabbccdd", "11112222"]],
                "A, P and R point right, L points left. Equal letters in row two share a first call. Equal numbers in row three then pool their facts.",
            ),
            (
                "A bottleneck at two",
                ["bars", [max(level(PLANAR, k)) for k in (1, 2, 4, 8)], ["1", "2", "4", "8"], [1]],
                "Largest squared sum at each block size, in units of 1/400. The first pair has squared length 666/400. The two groups of four each drop to 196/400.",
            ),
        ],
        100: [
            *mixture,
            (
                "Mix the profiles",
                ["bars", [float(100 * w) for w in W], roman],
                "Choose one of the five profiles with these probabilities in percent. The first has weight 911/5439. The mixture matches the probabilities of all equality patterns on four names.",
            ),
            (
                "Six exact maxima",
                ["bars", [n for m, n, p in SMALL], [str(m) for m, n, p in SMALL]],
                "For each number of arcs from 7 through 12, the bar gives the most points possible. The experiment checks a mixture and excludes every larger size.",
            ),
        ],
    }


if __name__ == "__main__":
    large = "--large" in sys.argv
    votes()
    check_folds(large)
    check_stopping(large)
    check_tree()
    check_arc()
