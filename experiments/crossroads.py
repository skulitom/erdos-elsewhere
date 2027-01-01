"""EE-297–300. The default run uses only the Python standard library.
Add --large to repeat the longest searches. For EE-299 at levels 4–6 that
option requires NumPy and SciPy. Only integer tests certify the voltage signs.
"""
import argparse
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
from math import sqrt
from fractions import Fraction


@lru_cache(None)
def best(xs):
    if len(xs) == 2:
        return (xs[1] - xs[0], xs[::-1])
    n = len(xs) // 2
    ans = 0, ()
    # one side contains the maximum
    for k in combinations(xs[:-1], n - 1):
        a = k + xs[-1:]
        b = tuple(i for i in xs if i not in a)
        d = sum(a) - sum(b)
        if d < 0:
            a, b, d = b, a, -d
        if d <= ans[0]:
            continue
        if 4 * best(a)[0] > d and 4 * best(b)[0] > d:
            ans = (d, best(a)[1] + best(b)[1])
    return ans


def balanced(m):
    for k in combinations(range(2 * m), m):
        yield "".join("1" if i in k else "0" for i in range(2 * m))


def overlap(x, y):
    return sum(1 << i for i in range(1, len(x) + 1) if x[-i:] == y[:i])


def coin(x, y):  # y over x
    a = overlap(x, x) - overlap(x, y)
    b = overlap(y, y) - overlap(y, x)
    return Fraction(a, a + b)


def comp(w):
    return w.translate(str.maketrans("01", "10"))


def reward(x, y):
    # Symmetrized win minus loss. Equal or complementary words split fairly.
    if x == y:
        return Fraction(0)
    return coin(y, x) + coin(comp(y), x) - 1


def population(m):
    s = [x for x in balanced(m) if x[0] == "0"]
    # The proposed supports are indices into this exact combinations order.
    # All zero, sign, normalization and uniqueness tests are independent
    # of how the supports were found.
    supports = [
        [2],
        [0, 3, 5, 7, 8],
        [0, 1, 2, 3, 5, 8, 10, 17, 18, 19, 20, 21, 23, 24, 27, 28, 31],
        [
            0,
            1,
            2,
            3,
            4,
            5,
            6,
            7,
            8,
            9,
            10,
            12,
            13,
            15,
            16,
            17,
            19,
            23,
            25,
            29,
            32,
            34,
            35,
            36,
            37,
            38,
            39,
            40,
            44,
            45,
            46,
            53,
            54,
            55,
            58,
            59,
            60,
            62,
            63,
            64,
            65,
            67,
            68,
            69,
            70,
            71,
            75,
            77,
            78,
            80,
            81,
            84,
            86,
            87,
            88,
            89,
            91,
            94,
            95,
            97,
            98,
            99,
            101,
            104,
            106,
            107,
            109,
            112,
            113,
            114,
            116,
            118,
            121,
            122,
            123,
        ],
    ]
    ids = supports[m - 2]
    return s, ids


def verify_strategy(m):
    s, ids = population(m)
    n = len(ids)
    a = [[reward(x, s[i]) for i in ids] for x in s]
    # A kernel vector comes from all but one tight equation plus normalization.
    r = [a[i][:] + [Fraction(0)] for i in ids[:-1]] + [[Fraction(1)] * (n + 1)]
    for j in range(n):
        k = next(q for q in range(j, n) if r[q][j])
        r[k], r[j] = r[j], r[k]
        for i in range(j + 1, n):
            if r[i][j] == 0:
                continue
            f = r[i][j] / r[j][j]
            for c in range(j, n + 1):
                r[i][c] -= f * r[j][c]
    w = [None] * n
    for i in reversed(range(n)):
        w[i] = (r[i][-1] - sum(r[i][j] * w[j] for j in range(i + 1, n))) / r[i][i]
    assert min(w) > 0 and sum(w) == 1
    for i, row in enumerate(a):
        v = sum(x * y for x, y in zip(row, w))
        assert v == 0 if i in ids else v < 0
    return len(ids), len(s), float(min(w)), float(max(w))


def keep(i, j):
    while i and j:
        if i % 3 == j % 3 == 1:
            return False
        i //= 3
        j //= 3
    return True


def circuit(r, direct=False):
    n = 3**r
    free = [(x, y) for x in range(1, n - 1) for y in range(n) if keep(x, y)]
    idx = {p: i for i, p in enumerate(free)}
    count = len(free)
    links = []
    degree = []
    right = []
    for x, y in free:
        neigh = [
            z
            for z in ((x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1))
            if 0 <= z[1] < n and keep(*z)
        ]
        degree.append(len(neigh))
        links.append([idx[z] for z in neigh if z in idx])
        right.append(int(x == n - 2))
    if direct:
        import numpy as np
        from scipy.sparse import coo_matrix
        from scipy.sparse.linalg import factorized

        rows = []
        cols = []
        data = []
        for i, ns in enumerate(links):
            rows.extend([i] * (1 + len(ns)))
            cols.extend([i] + ns)
            data.extend([degree[i]] + [-1] * len(ns))
        lu = factorized(coo_matrix((data, (rows, cols)), shape=(count, count), dtype=float).tocsc())

        def correct(b):
            return lu(np.asarray(b, dtype=float))

    else:

        def correct(b):
            # Relative tolerance only controls speed. An exact integer test
            # below has to certify all signs before a count is returned.
            z = [0.0] * count
            err = list(map(float, b))
            d = err[:]
            start = old = sum(x * x for x in err)
            if start == 0:
                return z
            for _ in range(count + 5):
                u = [degree[i] * d[i] - sum(d[j] for j in v) for i, v in enumerate(links)]
                step = old / sum(x * y for x, y in zip(u, d))
                z = [x + step * y for x, y in zip(z, d)]
                err = [x - step * y for x, y in zip(err, u)]
                new = sum(x * x for x in err)
                if new < start * 1.0e-23:
                    break
                d = [x + (new / old) * y for x, y in zip(err, d)]
                old = new
            return z

    scale = 10**29
    volts = [0] * count
    residual = [scale * b for b in right]
    for tries in range(4):
        volts = [z + round(v) for z, v in zip(volts, correct(residual))]
        residual = [
            scale * right[i] + sum(volts[j] for j in ns) - degree[i] * volts[i]
            for i, ns in enumerate(links)
        ]
        err = 2 * count * sum(map(abs, residual))

        # Free-to-free edges plus either Dirichlet boundary.
        def value(x, y):
            if x == 0:
                return 0
            if x == n - 1:
                return scale
            return volts[idx[x, y]]

        low = scale
        bad = total = 0
        witness = []
        for x in range(n - 1):
            for y in range(n):
                if keep(x, y) and keep(x + 1, y):
                    total += 1
                    diff = value(x + 1, y) - value(x, y)
                    low = min(low, abs(diff))
                    if diff < 0:
                        bad += 1
                        if len(witness) < 8:
                            witness.append((x, y))
        if low > err:
            return bad, total, witness, low / scale, err / scale
    raise ArithmeticError("uncertified voltage difference")


def stable(a):
    # Recover successive differences of toppling counts from the hole.
    m = len(a)
    hole = (m * (m - 1) // 2 - sum(i * x for i, x in enumerate(a))) % m
    diffs = []
    s = 0
    for i, x in enumerate(a):
        s += 1 - x - (i == hole)
        diffs.append(s)
    assert sum(diffs) % m == 0
    avg = sum(diffs) // m
    u = [0]
    for d in diffs[:-1]:
        u.append(u[-1] + d - avg)
    h = min(u)
    u = [z - h for z in u]
    assert all(a[i] + u[i - 1] + u[(i + 1) % m] - 2 * u[i] == 1 - (i == hole) for i in range(m))
    return sum(u)


def configs(m):
    for v in combinations_with_replacement(range(m), m - 1):
        if v[0]:
            break
        a = [0] * m
        for x in v:
            a[x] += 1
        if any(a < x[i:] + x[:i] for x in (a, a[::-1]) for i in range(m)):
            continue
        yield a


def features(a):
    m = len(a)
    return [1] + [sum(a[i] * a[i - d] for i in range(m)) for d in range(1, m // 2 + 1)]


# For each m store the optimum, dual prices and an attaining mixture.
certs = {
    "3": ["1/3", ["1", "-1"], [["200", "1/3"], ["110", "2/3"]]],
    "4": ["5/4", ["5", "-3/2", "-1"], [["2100", "1/2"], ["2010", "1/4"], ["1110", "1/4"]]],
    "5": ["3", ["15", "-2", "-3"], [["21100", "4/5"], ["20200", "1/5"]]],
    "6": [
        "163/30",
        ["43/5", "-1/10", "-2/5", "-9/20"],
        [["401000", "1/30"], ["211001", "7/15"], ["210200", "1/10"], ["210020", "2/5"]],
    ],
    "7": [
        "196/23",
        ["406/23", "-6/23", "-17/23", "-26/23"],
        [["3111000", "24/161"], ["3030000", "5/161"], ["2110011", "3/23"], ["2100120", "111/161"]],
    ],
    "8": [
        "623/52",
        ["434/13", "-11/26", "-14/13", "-43/26", "-12/13"],
        [
            ["31030000", "1/52"],
            ["31021000", "27/104"],
            ["30211000", "9/52"],
            ["21110011", "33/104"],
            ["21100120", "3/13"],
        ],
    ],
    "9": [
        "346/21",
        ["372/7", "-13/28", "-17/14", "-27/14", "-16/7"],
        [
            ["310211000", "2/7"],
            ["302111000", "8/63"],
            ["220220000", "11/63"],
            ["211100111", "4/63"],
            ["211001120", "22/63"],
        ],
    ],
    "10": [
        "87/4",
        ["165/2", "-19/32", "-23/16", "-71/32", "-89/32", "-45/32"],
        [
            ["3020211000", "1/8"],
            ["3012111000", "1/4"],
            ["2210220000", "3/20"],
            ["2202111000", "9/20"],
            ["2111100111", "1/40"],
        ],
    ],
    "11": [
        "590/21",
        ["715/6", "-23/42", "-59/42", "-205/84", "-137/42", "-73/21"],
        [
            ["30121111000", "107/231"],
            ["30121030000", "1/33"],
            ["22102200010", "5/132"],
            ["22101220000", "43/924"],
            ["22012120000", "233/924"],
            ["21202120000", "157/924"],
        ],
    ],
    "12": [
        "159979/4524",
        ["58427/377", "-415/754", "-510/377", "-1727/754", "-1264/377", "-2751/754", "-699/377"],
        [
            ["401110003010", "83/4524"],
            ["310000212020", "77/754"],
            ["302021200010", "5/1131"],
            ["301121120000", "1853/4524"],
            ["220121120000", "1513/4524"],
            ["220121111000", "1385/13572"],
            ["211211120000", "197/6786"],
        ],
    ],
}


def certify(m):
    # Solve by matching a feasible mixture and a dual upper bound.
    optimum, prices, mixture = certs[str(m)]
    target = [Fraction(1)] + [Fraction((m - 1) * (m - 2), m)] * (m // 2)
    weights = [(list(map(int, w)), Fraction(t)) for w, t in mixture]
    assert all(len(a) == m and sum(a) == m - 1 and p >= 0 for a, p in weights)
    assert [sum(p * features(a)[j] for a, p in weights) for j in range(len(target))] == target
    assert sum(p * stable(a) for a, p in weights) == Fraction(optimum)
    dual = list(map(Fraction, prices))

    def bound(f):
        return sum(x * y for x, y in zip(dual, f))

    assert len(dual) == len(target) and bound(target) == Fraction(optimum)
    cases = 0
    for a in configs(m):
        assert stable(a) <= bound(features(a))
        cases += 1
    return cases, optimum


def examples():
    def ring(w):
        return [
            "circle",
            list(w),
            [[i, (i + 1) % 5] for i in range(5)],
            [1 if z == "2" else 0 if z == "1" else 3 for z in w],
        ]

    def carpet(n, back):
        marks = {z for x, y in back for z in [(x, y), (x + 1, y)]}
        return [
            "grid",
            [
                "".join("-" if (x, y) in marks else "*" if keep(x, y) else "." for x in range(n))
                for y in range(n)
            ],
        ]

    exceptions = [(24, 32), (24, 48), (25, 30), (25, 50), (54, 30), (54, 50), (55, 32), (55, 48)]
    overview = carpet(81, exceptions)
    detail = [row[18:33].replace("--", "+-") for row in overview[1][25:35]]
    assert sum(row.count("+-") for row in detail) == 2
    ratio = [sqrt(m) / 12 - float(Fraction(certs[str(m)][0])) / m**2 for m in range(3, 13)]
    return {
        297: [
            (
                "Eight starting speeds",
                ["bars", [7, 5, 6, 1, 4, 2, 3, 0], [str(i) for i in range(8)]],
                "Pair neighbors first. The two four-particle blocks form at times 4/5 and 4/3.",
            ),
            (
                "Four pairs, two halves, one root",
                [
                    "bars",
                    [1 / 2, 1 / 5, 1 / 2, 1 / 3, 4 / 5, 4 / 3, 8 / 5],
                    ["A", "B", "C", "D", "AB", "CD", "all"],
                    [6],
                ],
                "Each parent forms later than both children. The last meeting occurs at 8/5.",
            ),
        ],
        298: [
            (
                "An optimal pair at four bits",
                ["ribbon", ["0011", "1100"]],
                "Choose this pair, then flip a fair coin to choose the row.",
            ),
            (
                "Five pairs at six bits",
                ["ribbon", ["011100", "010110", "010011", "001101", "001011"]],
                "Each row represents one pair. The other member flips every bit. All five have positive weight.",
            ),
        ],
        299: [
            (
                "No exceptions yet",
                carpet(27, []),
                "On the third carpet all 388 horizontal edges rise toward the right.",
            ),
            (
                "Eight edges reverse",
                overview,
                "On the fourth carpet red marks both endpoints of each reversed edge near the central hole.",
            ),
            (
                "Beside the upper left corner",
                ["grid", detail],
                "The two drops start at (25, 30) and (24, 32). Each gold cell has higher voltage than its red neighbor to the right.",
            ),
            (
                "Reversals per thousand cells",
                [
                    "bars",
                    [0, 0, 0, 8000 / 8**4, 164000 / 8**5, 2972000 / 8**6],
                    list("123456"),
                ],
                "The last three levels have 8, 164 and 2,972 exceptions. The height adjusts for the growth of the carpet.",
            ),
        ],
        300: [
            (
                "The five-site lottery",
                ring("21100"),
                "Give this row probability 4/5 and the row 20200 probability 1/5. Rotate and assign the grain labels uniformly.",
            ),
            (
                "Fire site zero",
                ring("02101"),
                "The top site sends one grain to each neighbor. Read clockwise from the top.",
            ),
            ("Fire site one", ring("10201"), "The active pile moves one step around the ring."),
            (
                "Fire site two",
                ring("11011"),
                "Three topplings leave exactly one empty site. The other lottery row also costs three topplings.",
            ),
            (
                "Beyond the leading term",
                ["plot", [ratio], ["correction for 3 to 12 sites"]],
                "Each point uses matching exact lower and upper bounds. Does this sequence converge?",
            ),
        ],
    }


def run(large):
    for n, t in [(2, 1), (4, 2), (8, Fraction(8, 5)), (16, Fraction(32, 27))]:
        if n > 8 and not large:
            break
        b, w = best(tuple(range(n)))
        assert Fraction(n * n, 4 * b) == t
        print("EE-297", n, t, w)
    for m in range(2, 6 if large else 5):
        sizes = verify_strategy(m)
        assert sizes[0] == [1, 5, 17, 75][m - 2]
        print("EE-298", m, sizes)
    for r in range(1, 7 if large else 4):
        bad, total, sites, low, err = circuit(r, r >= 4)
        assert bad == [0, 0, 0, 8, 164, 2972][r - 1]
        assert low > err
        print(
            "EE-299",
            r,
            bad,
            "of",
            total,
            "first examples",
            sites[:2],
            "min gap",
            low,
            "error bound",
            err,
        )
    for m in range(3, 13 if large else 9):
        print("EE-300", m, certify(m))


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--large", action="store_true")
    run(parser.parse_args().large)
