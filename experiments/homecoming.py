"""Homecoming, EE-197 to EE-200. Use --large to enumerate networks through 14 leaves."""
import argparse
from fractions import Fraction
from functools import cache
from itertools import combinations, combinations_with_replacement, product
from math import comb


# EE-197. True if person i accepts all prefixes of ranking p.
def fair(a, p, i):
    c = [0, 0, 0]
    for j in p:
        c[a[j]] += 1
        if c[a[j]] > c[i] + 1:
            return False
    return True


ORIGINAL = (0, 0, 0, 1, 1, 1, 2, 2, 2)
BEFORE = ((4, 7, 2, 8, 0, 5, 1, 6, 3), (4, 8, 6, 1, 3, 5, 0, 7, 2), (7, 4, 5, 8, 3, 1, 2, 0, 6))
AFTER = ((4, 7, 8, 2, 0, 5, 1, 6, 3),) + BEFORE[1:]


def accepts(a, orders):
    return all(fair(a, p, i) for i, p in enumerate(orders))


def exchange(a, i, j):
    b = list(a)
    b[i], b[j] = b[j], b[i]
    return tuple(b)


REPAIRED = exchange(exchange(ORIGINAL, 0, 3), 1, 8)


# EE-198. The bitset for each speed records which starting sites were caught.
def detect(n, length):
    # Add an affine function of time to normalize the first two observations.
    @cache
    def rec(t, seen):
        if t == length:
            return ()
        for x in range(1 if t < 2 else n):
            a = tuple(bits | (1 << ((x - v * t) % n)) for v, bits in enumerate(seen))
            if min(z.bit_count() for z in a) < n - (length - t - 1):
                continue
            y = rec(t + 1, a)
            if y is not None:
                return (x,) + y

    answer = rec(0, (0,) * n)
    rec.cache_clear()
    return answer


QUICK = (0,) * 6 + (1, 2, 3, 4, 5)
FILM = (0, 0, 0, 1, 0, 2, 3, 4, 3, 5)


def caught(n, seq, a, v):
    return any((a + t * v) % n == x for t, x in enumerate(seq))


# EE-199. Polynomials have coefficients in increasing order of degree.
# Each operation is increasing in both conductances, so only extrema are needed.
def plus(p, q):
    return tuple(a + b for a, b in zip(p + (0,) * len(q), q + (0,) * len(p)))[: max(len(p), len(q))]


def mul(p, q):
    v = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            v[i + j] += a * b
    return tuple(v)


def gate(p, q, k):
    if k == "&":
        return mul(p, q)
    return plus(plus(p, q), tuple(-x for x in mul(p, q)))


@cache
def bounds(n):
    if n == 1:
        return {(0, 1): (Fraction(1), Fraction(1))}
    D = {}
    for i in range(1, n // 2 + 1):
        for a, (x, y) in bounds(i).items():
            for b, (u, v) in bounds(n - i).items():
                for p, l, h in [
                    (gate(a, b, "&"), x * u / (x + u), y * v / (y + v)),
                    (gate(a, b, "|"), x + u, y + v),
                ]:
                    lo, hi = D.get(p, (l, h))
                    D[p] = min(lo, l), max(hi, h)
    return D


def maxima(n):
    return max(hi / lo for lo, hi in bounds(n).values())


def pair():
    x = ((0, 1), Fraction(1))

    def S(a, b):
        return gate(a[0], b[0], "&"), a[1] * b[1] / (a[1] + b[1])

    def P(a, b):
        return gate(a[0], b[0], "|"), a[1] + b[1]

    D = S(x, x)
    Y = P(x, D)
    Z = P(x, Y)
    H = P(x, Z)
    A = S(x, P(x, x))
    B = S(x, P(x, P(x, x)))
    return S(H, P(x, S(Y, Z))), P(D, P(A, S(x, P(A, B))))


# EE-200. There are m-1 requests. A shorter repeating block would have a
# repeat count dividing both m and m-1, so each rotation orbit has size m.
def types(m):
    for w in combinations_with_replacement(range(m), m - 1):
        if w[0]:
            break
        a = tuple(w.count(i) for i in range(m))
        if a == max(a[j:] + a[:j] for j in range(m)):
            yield a


def corr(a):
    m = len(a)
    return tuple(sum(x * (a[(i + j) % m] - (j == 0)) for i, x in enumerate(a)) for j in range(m))


def park(m, starts):
    used = set()
    steps = 0
    for p in starts:
        while p in used:
            p = (p + 1) % m
            steps += 1
        used.add(p)
    return steps


def drive(a):
    return park(len(a), (i for i, x in enumerate(a) for _ in range(x)))


# m -> [optimum, [intercept, coefficients of A_0, A_1, ...], mixture].
# Each mixture row is rotated and then the labels are randomly permuted.
CERT = {
    "3": ["1/3", ["0", "1/2"], [["200", "1/3"], ["110", "2/3"]]],
    "4": ["5/4", ["-1", "1", "1/2"], [["2100", "1/2"], ["2010", "1/4"], ["1110", "1/4"]]],
    "5": ["14/5", ["-2", "1", "1"], [["21100", "4/5"], ["20200", "1/5"]]],
    "6": [
        "247/54",
        ["-1/3", "3/4", "2/3", "1/18"],
        [["311000", "5/54"], ["302000", "1/9"], ["301100", "2/27"], ["211100", "13/18"]],
    ],
    "7": [
        "93/14",
        ["-3", "1", "1", "1/4"],
        [["3111000", "3/28"], ["3110100", "5/14"], ["3020100", "1/14"], ["2111100", "13/28"]],
    ],
    "8": [
        "83/9",
        ["-85/9", "4/3", "3/2", "5/9", "1/6"],
        [
            ["31111000", "65/144"],
            ["31110100", "3/16"],
            ["30201100", "1/12"],
            ["30111100", "7/144"],
            ["21111100", "11/48"],
        ],
    ],
    "9": [
        "7031/567",
        ["-311/21", "59/42", "13/7", "52/63", "2/7"],
        [
            ["401111000", "1/81"],
            ["311111000", "97/189"],
            ["311110100", "239/567"],
            ["302020100", "4/189"],
            ["302011100", "2/63"],
        ],
    ],
    "10": [
        "2007/130",
        ["-72/13", "107/104", "16/13", "25/52", "3/26", "3/52"],
        [
            ["4111110000", "3/65"],
            ["4111101000", "4/65"],
            ["4021101000", "7/130"],
            ["4012011000", "1/65"],
            ["3111111000", "28/65"],
            ["3111110100", "51/130"],
        ],
    ],
    "11": [
        "14863/792",
        ["-341/36", "175/144", "25/18", "5/9", "7/36", "7/72"],
        [
            ["41111110000", "131/1584"],
            ["41111101000", "119/528"],
            ["40211101000", "7/176"],
            ["31211101000", "1/132"],
            ["31111111000", "397/1584"],
            ["31111110100", "13/33"],
        ],
    ],
}


def verify_optimum(m):
    optimum, coef, support = CERT[str(m)]
    optimum = Fraction(optimum)
    intercept, *slopes = map(Fraction, coef)
    mix = [(tuple(map(int, z)), Fraction(w)) for z, w in support]
    required = Fraction((m - 1) * (m - 2), m)
    assert all(len(a) == m and sum(a) == m - 1 and w > 0 for a, w in mix)
    assert sum(w for a, w in mix) == 1
    assert all(sum(w * corr(a)[j] for a, w in mix) == required for j in range(m))
    assert sum(w * drive(a) for a, w in mix) == optimum
    assert intercept + required * sum(slopes) == optimum
    # Clear denominators once to keep the exhaustive test integral.
    from math import lcm

    scale = lcm(*(x.denominator for x in [intercept, *slopes]))
    b, *c = [int(x * scale) for x in [intercept, *slopes]]
    assert len(c) <= m
    count = 0
    for a in types(m):
        assert drive(a) * scale <= b + sum(x * y for x, y in zip(c, corr(a)))
        count += 1
    assert count * m == comb(2 * m - 2, m - 1)
    return optimum, count


# A second optimizer. The digits give labeled choices, not counts.
SEEDS = "0012 0021 0102 0144 0201 0220 0330 0343 0414 0433".split()


def examples():
    def rankings(a, orders):
        return ["ribbon", ["".join("ABC"[a[j]] for j in p) for p in orders]]

    def film(seq):
        return [
            "grid",
            [
                "".join(
                    "O"
                    if y == x == (2 + 3 * t) % 6
                    else "+"
                    if y == x
                    else "*"
                    if y == (2 + 3 * t) % 6
                    else "."
                    for t, x in enumerate(seq)
                )
                for y in range(6)
            ],
        ]

    (coeff, lo), (_, hi) = pair()
    curve = [float(sum(c * Fraction(i, 20) ** k for k, c in enumerate(coeff))) for i in range(21)]
    parking = []
    for digits, w in CERT["5"][2]:
        a = tuple(map(int, digits))
        traffic = [
            max(sum(a[(i - j) % 5] - 1 for j in range(k)) for k in range(6)) for i in range(5)
        ]
        assert sum(traffic) == drive(a)
        vacant = [i for i in range(5) if not a[i] and not traffic[i - 1]]
        assert len(vacant) == 1
        parking.append(
            (
                "Weight " + w,
                ["parking", list(a), traffic, vacant[0]],
                "Numbers count requests, starting at the top. Each arrow costs one step. "
                + (
                    "One queue travels three steps, leaving the last space free."
                    if digits == "21100"
                    else "Two queues each travel one step. The last space stays free."
                ),
            )
        )
    parking.append(
        (
            "Ten starting lists",
            ["ribbon", [" ".join(SEEDS[i : i + 2]) for i in range(0, 10, 2)]],
            "Each group gives four drivers’ choices. Pick one group uniformly and rotate all four choices together. Each pair of drivers sees every ordered pair of spaces twice in fifty outcomes.",
        )
    )
    parking.append(
        (
            "Exact optima",
            [
                "bars",
                [float(Fraction(CERT[str(m)][0])) for m in range(3, 12)],
                list(range(3, 12)),
                [2],
            ],
            "Greatest expected cost for each circle size. At five spaces the two weighted patterns give 14/5 in expectation. At eleven the optimum is 14863/792.",
        )
    )
    return {
        197: [
            (
                "Before",
                rankings(ORIGINAL, BEFORE),
                "Rows show the rankings of A, B and C. Read each from left to right. A sees B, C, A in the first three places.",
            ),
            (
                "One edit",
                rankings(ORIGINAL, AFTER),
                "A reverses positions three and four. The first three gifts now belong to B, C, C. No single exchange repairs all three rankings.",
            ),
            (
                "Two exchanges",
                rankings(REPAIRED, AFTER),
                "Swap owners of gifts 0 and 3, then 1 and 8. The order of each ranking stays fixed. All three prefix tests now pass.",
            ),
        ],
        198: [
            (
                "A missed runner",
                film(QUICK),
                "Time runs to the right. Gold flashes never meet this teal runner, who starts at site 2 and moves three sites per tick on a ring of six.",
            ),
            (
                "Caught at the last tick",
                film(FILM),
                "The same runner meets the tenth flash at site 5, marked with a gold dot. These ten flashes also catch all other starts and speeds.",
            ),
            (
                "Shortest films",
                ["bars", [3, 5, 7, 9, 10], list(range(2, 7)), [4]],
                "The first four rings need exactly twice their size minus one. The six-site ring saves a tick.",
            ),
        ],
        199: [
            (
                "One curve",
                ["plot", [curve], ["Closing probability from 0 to 1"]],
                "Both networks have this connection probability, sampled here in twentieths. Their polynomial coefficients agree exactly.",
            ),
            (
                "Different currents",
                ["bars", [float(lo), float(hi)], ["L", "U"], [1]],
                "Replace the switches by unit resistors. At one volt the two currents are 217/174 and 305/174. The eighth power of their ratio exceeds thirteen.",
            ),
        ],
        200: parking,
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true", help="extend EE-199 from 10 to 14 leaves")
    args = parser.parse_args()
    assert accepts(ORIGINAL, BEFORE) and not accepts(ORIGINAL, AFTER)
    assert not any(accepts(exchange(ORIGINAL, i, j), AFTER) for i, j in combinations(range(9), 2))
    assert REPAIRED == (1, 2, 0, 0, 1, 1, 2, 2, 0) and accepts(REPAIRED, AFTER)
    print("EE-197 minimum exchanges", 2)

    for n, goal in enumerate([3, 5, 7, 9, 10], start=2):
        seq = detect(n, goal)
        # Any shorter film could be padded to length goal - 1.
        assert detect(n, goal - 1) is None
        assert seq is not None and all(caught(n, seq, a, v) for a, v in product(range(n), repeat=2))
        print("EE-198", n, len(seq), seq)
    assert not caught(6, QUICK, 2, 3)
    assert all(caught(6, FILM, a, v) for a, v in product(range(6), repeat=2))

    (p, l), (q, h) = pair()
    assert p == q and len(p) == 14 and p[:5] == (0, 0, 3, 4, -6)
    assert (l, h) == (Fraction(217, 174), Fraction(305, 174)) and (h / l) ** 8 > 13
    ratios = "1 1 1 1 1 6/5 6/5 63/52 46/35 952/715 39/31 15/11 305/217 556/385".split()
    for n in range(1, 15 if args.large else 11):
        ratio = maxima(n)
        assert ratio == Fraction(ratios[n - 1]) and ratio ** 6 <= n
        print("EE-199", n, len(bounds(n)), ratio)
    bounds.cache_clear()

    fifty = [tuple((int(x) + r) % 5 for x in s) for s in SEEDS for r in range(5)]
    assert len(set(fifty)) == 50
    for i, j in combinations(range(4), 2):
        assert all(
            sum(w[i] == x and w[j] == y for w in fifty) == 2 for x, y in product(range(5), repeat=2)
        )
    assert sum(park(5, w) for w in fifty) == 140
    print("EE-200 fifty equiprobable labeled outcomes, mean 14/5")

    for starts in product(range(5), repeat=4):
        a = tuple(starts.count(i) for i in range(5))
        assert park(5, starts) == drive(a)
        assert drive(a) + 2 <= sum(corr(a)[:2])
    for m in range(3, 12):
        objective, orbits = verify_optimum(m)
        print("EE-200", m, orbits, "orbits, maximum", objective)
    examples()
