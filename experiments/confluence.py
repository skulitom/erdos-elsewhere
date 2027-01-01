"""EE-397 to EE-400. Use --large for all lattice, branching and circle results.
Use --petals 13 with NumPy for the largest knot counts (takes several minutes).
"""
import argparse
from fractions import Fraction as F
from functools import cache
from itertools import combinations, combinations_with_replacement, islice
from math import log2, lcm, tan, pi


# EE-397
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


KNOT_DATA = {
    5: (91, 8),
    7: (1938, 417),
    9: (49335, 18231),
    11: (1402440, 764662),
    13: (42975796, 31750097),
}


def decks(n):
    if n == 0:
        yield ()
        return
    for v in decks(n - 1):
        # Inserting zero inserts it in the first output after the pops so far.
        # In the second output it is first iff this prefix is strictly decreasing.
        u = tuple(x + 1 for x in v)
        stack = []
        prior = n
        for i, x in enumerate(u):
            yield u[:i] + (0,) + u[i:]
            while stack and stack[-1] < x:
                y = stack.pop()
                if y > prior:
                    break
                prior = y
            else:
                stack.append(x)
                continue
            break
        else:
            yield u + (0,)


def knot(n):
    pop = total = 0
    stream = decks(n)
    if n <= 9:
        for v in stream:
            pop += 1
            total += c(v)
    else:
        # Optional acceleration of the same signed crossing sum.
        import numpy as np

        while batch := list(islice(stream, 49152)):
            pop += len(batch)
            x = np.array(batch, dtype=np.int8).T.copy()
            wins = {(i, j): x[i] < x[j] for i in range(n) for j in range(n) if i != j}
            for i, j, k, l, w in terms(n):
                total += w * int(np.count_nonzero(wins[i, k] & wins[l, j]))
    assert (pop, total) == KNOT_DATA[n], (n, pop, total)
    print("EE-397", n, pop, total, round(total / pop / ((n - 1) / 2) ** 1.5, 5))


# EE-398. Use bit sets with one bit per cell.
def square(r, c):
    return [
        sum(1 << j for j in range(r * c) if abs(j // c - i // c) + abs(i % c - j % c) == 1)
        for i in range(r * c)
    ]


def compare(A):
    n = len(A)
    U = (1 << n) - 1

    @cache
    def ways(S):
        if not S:
            return 1
        t = S & -S
        return ways(S ^ t) + ways(S & ~(A[t.bit_length() - 1] | t))

    @cache
    def dp(S):
        if not S:
            return 0
        return ways(S) + min(
            dp(S ^ (1 << i)) + dp((S ^ (1 << i)) & ~a) for i, a in enumerate(A) if S >> i & 1
        )

    @cache
    def prior(S):
        if not S:
            return 0
        return min(prior(S ^ (1 << i)) + ways(U & ~(S & a)) for i, a in enumerate(A) if S >> i & 1)

    W = ways(U)
    D = dp(U)
    P = prior(U)
    return W, D, P, round((P - D) / W, 5), round(D / W / n, 5), round(log2(W) / n, 5)


# EE-399


def words(m):
    for v in combinations(range(1, 2 * m), m - 1):
        x = [3] * (2 * m)
        x[0] = 2
        for i in v:
            x[i] = 2
        if x == min(x[i:] + x[:i] for i in range(2 * m)):
            yield tuple(x)


def bounds(w, steps):
    D = 10**20
    a = b = [D] * len(w)

    def evaluate(v, up):
        out = []
        for x, y, k in zip(v[-1:] + v[:-1], v[1:] + v[:1], w):
            # scale [1-(1-(x+y)/2D)^k] / k by D
            p = (2 * D) ** k - (2 * D - x - y) ** k
            q = 2 * k * (2 * D) ** (k - 1)
            out.append((p + (q - 1 if up else 0)) // q)
        return out

    for t in range(steps):
        a, b = evaluate(a, False), evaluate(b, True)
        yield sum(a), sum(b)


def habitats(m):
    w1 = (2,) * m + (3,) * m
    w2 = (2, 3) * m
    H = list(bounds(w1, 4 * m))
    L = list(bounds(w2, 4 * m))
    assert all(L[t][1] < H[t][0] for t in range(1, 4 * m))
    k = 0
    for w in words(m):
        if w in (w1, w2):
            continue
        k += 1
        for t, (x, y) in enumerate(bounds(w, 4 * m)):
            if t >= 1:
                assert L[t][1] < x <= y < H[t][0], (m, w, t + 1, L[t], (x, y), H[t])
    print(
        "EE-399",
        m,
        k + 2,
        "necklaces, survival range at 2m",
        [Q[2 * m - 1][0] / (2 * m * 10**20) for Q in [L, H]],
    )


# EE-400. Keep reflected configurations separate.
def configs(m):
    for v in combinations_with_replacement(range(m), m - 1):
        if v[0]:
            break
        a = [0] * m
        for x in v:
            a[x] += 1
        if any(a < x[i:] + x[:i] for x in (a,) for i in range(m)):
            continue
        yield a


def features(a):
    m = len(a)
    return [1] + [sum(a[i] * a[i - d] for i in range(m)) for d in range(1, m // 2 + 1)]


def iso(v, L):
    s = []
    for x in v:
        a, b = x, 1
        while s and a * s[-1][1] >= b * s[-1][0]:
            c, d = s.pop()
            a += c
            b += d
        s.append((a, b))
    return sum(a * a * (L // b) for a, b in s)


def energy(v):
    n = len(v)
    L = lcm(*range(1, n + 1))
    return F(sum(iso(v[i:] + v[:i], L) for i in range(n)) - (n - 1) ** 2 * L, L * n)


certs = {
    "3": ["5/9", ["10/9", "-5/6"], [["200", "1/3"], ["110", "2/3"]]],
    "4": [
        "29/32",
        ["45/16", "-37/48", "-1/2"],
        [["2010", "1/4"], ["2001", "1/2"], ["1110", "1/4"]],
    ],
    "5": [
        "127/100",
        ["479/100", "-7/12", "-53/60"],
        [["30010", "1/10"], ["20110", "3/20"], ["20011", "3/4"]],
    ],
    "6": [
        "5639/3600",
        ["9559/1350", "-1069/2160", "-2071/2700", "-113/288"],
        [["300110", "2/15"], ["300011", "1/6"], ["202010", "1/15"], ["200111", "19/30"]],
    ],
    "7": [
        "16367/8820",
        ["90977/8820", "-289/630", "-919/1260", "-11/14"],
        [["3001110", "5/42"], ["3001020", "1/14"], ["3000111", "29/84"], ["2001111", "13/28"]],
    ],
    "8": [
        "345871/161280",
        ["142867/10080", "-2153/5040", "-6977/10080", "-431/560", "-16217/40320"],
        [
            ["30011110", "7/48"],
            ["30010111", "3/16"],
            ["30001111", "23/48"],
            ["20101111", "1/8"],
            ["20011111", "1/16"],
        ],
    ],
    "9": [
        "5212661/2143260",
        ["1375571/79380", "-28271/79380", "-144947/238140", "-54713/79380", "-117493/158760"],
        [
            ["400011110", "1/81"],
            ["300111020", "2/63"],
            ["300102020", "4/189"],
            ["300101111", "239/567"],
            ["300011111", "97/189"],
        ],
    ],
    "10": [
        "12568279/4725000",
        [
            "38663881/1890000",
            "-1264343/3780000",
            "-265501/472500",
            "-763127/1260000",
            "-6919/10800",
            "-2488219/7560000",
        ],
        [
            ["4000111020", "1/125"],
            ["4000102020", "3/125"],
            ["4000101111", "38/375"],
            ["4000011111", "6/125"],
            ["3001011111", "172/375"],
            ["3000111111", "9/25"],
        ],
    ],
    "11": [
        "126359099/43908480",
        [
            "1126680479/43908480",
            "-93241/266112",
            "-253739/443520",
            "-2366989/3991680",
            "-4727/7560",
            "-2569571/3991680",
        ],
        [
            ["40001011120", "7/176"],
            ["40001011111", "119/528"],
            ["40000111111", "131/1584"],
            ["30010111111", "13/33"],
            ["30001111111", "397/1584"],
            ["30001011121", "1/132"],
        ],
    ],
    "12": [
        "472365539/153280512",
        [
            "64591477/2128896",
            "-20476307/63866880",
            "-33852307/63866880",
            "-12040507/21288960",
            "-151733/249480",
            "-40841359/63866880",
            "-39567971/127733760",
        ],
        [
            ["400011011120", "1/64"],
            ["400011011111", "1/16"],
            ["400010111111", "175/576"],
            ["400001111111", "23/288"],
            ["400001011121", "35/768"],
            ["300101111111", "7/18"],
            ["300011111111", "239/2304"],
        ],
    ],
    "13": [
        "19481722301/5944858920",
        [
            "203441404757/5944858920",
            "-135904463/457296840",
            "-107129689/228648420",
            "-444611/806520",
            "-64032401/114324210",
            "-269756999/457296840",
            "-12642337/21776040",
        ],
        [
            ["4001010111111", "55/1833"],
            ["4000110111111", "749/5499"],
            ["4000101111111", "5188/16497"],
            ["4000011111111", "553/5499"],
            ["4000010111211", "79/5499"],
            ["4000010111121", "379/5499"],
            ["3001011111111", "5534/16497"],
        ],
    ],
}


def certify(m):
    opt, prices, support = certs[str(m)]
    opt = F(opt)
    target = [F(1)] + [F((m - 1) * (m - 2), m)] * (m // 2)
    lottery = [(list(map(int, w)), F(p)) for w, p in support]
    assert all(len(a) == m and sum(a) == m - 1 and p >= 0 for a, p in lottery)
    assert all(sum(p * features(a)[j] for a, p in lottery) == x for j, x in enumerate(target))
    assert sum(p * energy(a) for a, p in lottery) == opt
    weights = list(map(F, prices))
    assert len(weights) == len(target)
    L = lcm(*(x.denominator for x in weights))
    ints = [int(x * L) for x in weights]

    def bound(x):
        return sum(i * y for i, y in zip(ints, x))

    assert bound(target) == opt * L
    count = 0
    for a in configs(m):
        assert energy(a) * L <= bound(features(a))
        count += 1
    print("EE-400", m, count, "necklaces", opt, round(float(opt), 6))


def profile_check(b):
    # Choose an integer profile. Verify its correction probabilities exactly.
    # The computations below the choice of v do not rely on trigonometric accuracy.
    N = b**4
    L = b**3
    v = [0] * b
    for j in range(1, (b + 1) // 2):
        v[-j] = int(b / tan(pi * j / b))
        v[j] = -v[-j]
    assert sum(v) == 0 and min(v) >= -L and max(v) <= L
    # Residual covariance by offset. The profile branch has mass one quarter.
    R = [
        F(N, b) * (d == 0) - F(N, b * b) - F(sum(v[i] * v[i - d] for i in range(b)), 4 * b)
        for d in range(b)
    ]
    assert sum(R) == 0 and all(y <= 0 for y in R[1:])
    # For unordered {i,j} split -R[j-i]/L^2 equally between the two signs.
    correction = -b * sum(R[1:]) / (2 * L * L)
    assert 0 <= correction <= F(3, 4)
    # Rebuild the two-site factorial moments, including offset zero.
    for d, r in enumerate(R):
        repaired = (r if d else -sum(R[1:])) + F(sum(v[i] * v[i - d] for i in range(b)), 4 * b)
        assert repaired + L * L - (L if d == 0 else 0) == F(N * (N - 1), b * b)
    # m=b^4+b, exactly B sites per bin. Lower bounds via partial blocks.
    B = L + 1
    P = 0
    E = F(0)
    D = F(0)
    for s in range(1, b // 4):
        P += v[-s]
        assert v[-s - 1] >= 0
        E += F(P**2, 4 * b * (s + 1) * B)
        D += F(B * max(0, P - 1), 4)
    print(
        "profile",
        b,
        "correction mass",
        round(float(correction), 10),
        "energy lower",
        round(float(E), 8),
        "parking lower",
        D,
    )


def process(v):
    stack = []
    out = []
    for x in v:
        while stack and stack[-1] < x:
            out.append(stack.pop())
        stack.append(x)
    return out + stack[::-1]


def examples():
    def passes(word):
        v = list(map(int, word))
        u = process(v)
        return ["ribbon", [word, "".join(map(str, u)), "".join(map(str, process(u)))]]

    def ring(word):
        return [
            "circle",
            list(word),
            [[i, (i + 1) % len(word)] for i in range(len(word))],
            [{"0": 3, "1": 0, "2": 1, "3": 2}[x] for x in word],
        ]

    pts = [[3 * i, x] for i, x in enumerate([0, 11, 7, 3, 4, 0])]
    edges = [[i, i + 1, 0] for i in range(5)] + [[0, 1, 1], [1, 4, 1], [4, 5, 1]]
    p = [round(t[1] / t[0] / ((k - 1) / 2) ** 1.5, 5) for k, t in KNOT_DATA.items()]
    return {
        397: [
            (
                "Five from seven petals",
                passes("2514036"),
                "The top row gives the heights in traversal order. The next two are successive stack outputs. The original knot has C = 5.",
            ),
            (
                "A negative example",
                passes("1420536"),
                "This deck also sorts in two passes, but the original diagram gives C = −1.",
            ),
            (
                "Mean divided by n to the power 3/2",
                ["bars", p, [str(j) for j in KNOT_DATA]],
                "The labels give the petal counts. At 13 petals the average covers 42,975,796 decks.",
            ),
        ],
        398: [
            (
                "Start at a corner",
                ["grid", ["+##", "###", "###"]],
                "Query the gold corner. Of 63 configurations, 21 contain a particle there.",
            ),
            (
                "If it is occupied",
                ["grid", ["*-#", "-##", "###"]],
                "Two neighbors are forced empty. The six undecided cells cost 95 further queries over 21 boards.",
            ),
            (
                "If it is empty",
                ["grid", ["-##", "###", "###"]],
                "Eight undecided cells cost 240 more queries over the other 42 boards.",
            ),
            (
                "A fixed scan",
                ["bars", [63, 42, 50, 42, 42, 34, 50, 34, 42], list("123456789")],
                "Query counts at each cell across all 63 boards in row order. The total of 399 loses by one.",
            ),
        ],
        399: [
            (
                "Clustered",
                ring("222333"),
                "Each label is the number of children on success. Each child then picks one of the two neighboring sites.",
            ),
            (
                "Alternating",
                ring("232323"),
                "The local mean remains one everywhere, but children always move to the other type.",
            ),
            (
                "Six generations",
                ["bars", [0.1509593, 0.1435835], ["blocks", "alternating"], [0]],
                "Start uniformly on six sites. The choice of arrangement changes the chance of survival.",
            ),
        ],
        400: [
            (
                "Four tokens, five sites",
                ring("30010"),
                "Read clockwise from the top. This row receives probability 1/10 in an optimal lottery. Choose the cut uniformly.",
            ),
            (
                "A string over the crowd",
                ["graph", pts, edges, ["0", "11", "7", "3", "4", "0"], [1, 1, 0, 0, 1, 1]],
                "Subtract 4/5 per site. Heights are multiplied by five. The gold string touches the walk at times 0, 1, 4 and 5.",
            ),
            (
                "All five cuts",
                ["bars", [92 / 15, 0, 4 / 5, 32 / 15, 49 / 30], list("01234")],
                "The five unscaled scores of 30010 average to 107/50.",
            ),
            (
                "The complete lottery",
                ["bars", [0.1, 0.15, 0.75], ["30010", "20110", "20011"], [2]],
                "After rotation and random assignment of labels, the pairwise conditions hold and the mean score is 127/100.",
            ),
            (
                "What a reflection changes",
                ["bars", [191 / 150, 227 / 300], ["20011", "21100"]],
                "These two rows agree at every pair distance. The clockwise scores are different.",
            ),
            (
                "Exact optima",
                ["bars", [float(F(q[0])) for q in certs.values()], list(certs)],
                "From three sites to thirteen. Each maximum has an attaining lottery and a matching upper bound.",
            ),
        ],
    }


def run(large, petals):
    for n in KNOT_DATA:
        if n <= petals:
            knot(n)
    for n, expected in [(2, (7, 21, 21)), (3, (63, 398, 399)), (4, (1234, 13457, 13486))]:
        if n == 4 and not large:
            break
        result = compare(square(n, n))
        assert result[:3] == expected
        print(
            "EE-398",
            n,
            "configurations, adaptive total, fixed total, mean saving, adaptive cost and entropy per cell",
            result,
        )
    for m in range(2, 10 if large else 6):
        habitats(m)
    for m in range(3, 14 if large else 9):
        certify(m)
    for b in (9, 17, 33, 65, 129, 257, 513, 1025) if large else (9, 17, 33):
        profile_check(b)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    parser.add_argument(
        "--petals",
        type=int,
        choices=list(KNOT_DATA),
        help="maximum petal count (11 and 13 need NumPy)",
    )
    args = parser.parse_args()
    run(args.large, args.petals or (9 if args.large else 7))
