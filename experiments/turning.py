"""EE-080 to EE-083. Exact witness checks and one numerical balance experiment.
Pass --large to test all words through degree 15 and all binary gaps through 20.
"""
import sys
from math import sin, pi, lcm
from itertools import accumulate, product
from fractions import Fraction


def forces(g):
    x = list(accumulate(g, initial=0))
    for i, (a, b) in enumerate(zip(x, x[1:])):
        yield sum((b - a) / (a + b - 2 * c) for j, c in enumerate(x) if j != i and j != i + 1)


def signs(g):
    # Integer arithmetic. The two endpoints cancel.
    x = list(accumulate(g, initial=0))
    for i, (a, b) in enumerate(zip(x, x[1:])):
        u, v = 0, 1
        for j, c in enumerate(x):
            if j != i and j != i + 1:
                h = a + b - 2 * c
                u, v = u * h + v, v * h
        yield (u * v > 0) - (u * v < 0)


def step(a, b):
    # Partial pivoting on the linear system a x = b.
    for r in range(len(a)):
        s = max(range(r, len(a)), key=lambda j: abs(a[j][r]))
        a[s], a[r] = a[r], a[s]
        b[s], b[r] = b[r], b[s]
        piv = a[r][r]
        if abs(piv) < 1e-12:
            raise ValueError("singular step")
        a[r] = [z / piv for z in a[r]]
        b[r] /= piv
        for j in range(len(a)):
            if j != r:
                f = a[j][r]
                a[j] = [x - f * y for x, y in zip(a[j], a[r])]
                b[j] -= f * b[r]
    return b


def fit(pattern, target=0.0):
    n = len(pattern) + 3

    def diff(g):
        y = list(forces(g))[1:-1]
        return [r - target * s for r, s in zip(y, pattern)]

    g = [sin(k * pi / n) / sin(pi / n) for k in range(1, n)]
    g[0] = g[-1] = 1.0
    for _ in range(35):
        d = diff(g)
        if max(map(abs, d)) < 2e-11:
            return g
        cols = []
        for k in range(1, n - 2):
            h = g[:]
            h[k] += 1e-6 * g[k]
            cols.append([(x - y) / (1e-6 * g[k]) for x, y in zip(diff(h), d)])
        change = step(list(map(list, zip(*cols))), d)
        for l in range(12):
            h = [1.0] + [x - y / (2**l) for x, y in zip(g[1:-1], change)] + [1.0]
            if (
                min(h) > 0.001
                and max(h) < 10000
                and sum(x * x for x in diff(h)) < sum(x * x for x in d)
            ):
                g = h
                break
        else:
            return None
    return None


def certificate(pattern):
    n = len(pattern) + 3
    for target in (0.06, 0.03, 0.015, 0.0075, 0.004, 0.002):
        g = fit(pattern, target)
        if not g:
            continue
        for scale in range(1, int(n**3 / sum(g)) + 2):
            h = [round(x * scale) for x in g]
            if sum(h) <= n**3 and min(h) > 0 and tuple(signs(h)) == (-1,) + pattern + (1,):
                return h
    raise ValueError(pattern)


def binary(n):
    # For fixed n the doubled distances are nonzero integers of magnitude at most 4n.
    base = lcm(*range(1, 4 * n + 1))
    lookup = {i: base // i for i in range(-4 * n, 4 * n + 1) if i}
    top = (-1, None, None)
    for g in product((1, 2), repeat=n - 1):
        if g > g[::-1]:
            continue
        x = list(accumulate(g, initial=0))
        prev = 0
        r = 0
        line = ""
        for a, b in zip(x, x[1:]):
            z = sum(lookup[a + b - 2 * c] for c in x)
            s = (z > 0) - (z < 0)
            r += s * prev < 0
            prev = s
            line += "0RL"[s]
        if r > top[0]:
            top = r, g, line
    return top


# Left half of each symmetric list of integer gaps, including the middle gap.
HALF = {
    2: [1],
    4: [1, 100000000],
    6: [1, 100000000, 50000000],
    8: [1, 100000000, 65413921, 152872659],
    10: [1, 100000000, 71834102, 176239230, 102895979],
    12: [1, 100000000, 75082812, 188378727, 124109263, 220598744],
    14: [1, 100000000, 76945989, 195437691, 136961742, 247960351, 159108410],
    16: [1, 100000000, 78111246, 199888496, 145255457, 265813596, 182937222, 288944435],
    18: [1, 100000000, 78887691, 202869624, 150891353, 278033487, 199666670, 317942517, 216857326],
    20: [
        1,
        100000000,
        79430676,
        204961736,
        154884839,
        286735185,
        211778061,
        339054561,
        242201638,
        357072914,
    ],
    22: [
        1,
        100000000,
        79825130,
        206485351,
        157812894,
        293137882,
        220791834,
        354832184,
        261474290,
        386946118,
        275522091,
    ],
}


def verify_even(n, half):
    gaps = half + half[-2::-1]
    assert len(gaps) == n - 1 and min(gaps) > 0
    x = list(accumulate(gaps, initial=0))
    for a, b in zip(x, x[1:]):
        for s in (1, -1):
            t = Fraction(a + b, 2) + s * Fraction(b - a, 10**6)
            assert s * sum(1 / (t - r) for r in x) < 0


def band(g):
    word = "".join("0RL"[s] for s in signs(g))
    return ["ribbon", ["".join(map(str, g)), word]]


def examples():
    return {
        80: [
            (
                "Four unit gaps",
                band([1, 1, 1, 1]),
                "Gaps above, sides below. Equally spaced roots give LLRR.",
            ),
            ("Stretch two", band([1, 4, 4, 1]), "The roots 0, 1, 5, 9 and 10 give LRLR."),
        ],
        81: [
            (
                "Five roots",
                ["bars", [1, 3.097168, 3.097168, 1]],
                "Two equal inner gaps solve the five-root case.",
            ),
            (
                "Eleven roots",
                ["bars", [1, 3.7444, 6.0303, 7.6995, 8.5793, 8.5793, 7.6995, 6.0303, 3.7444, 1]],
                "Approximate gaps. The shape is symmetric and each outer gap is fixed at one.",
            ),
        ],
        82: [
            (
                "Three changes",
                band([1, 1, 2, 2, 1, 1]),
                "Read gap lengths on top. Count neighboring letters that differ.",
            ),
            (
                "Five changes",
                band([1, 1, 1, 2, 2, 2, 2, 1, 1, 1]),
                "Five of nine comparisons change side, attaining the proposed bound.",
            ),
        ],
        83: [
            (
                "Four sites",
                ["bars", [2, 1, 1, 2], ["0", "1", "1.5", "2.5"]],
                "Weights of the limiting configuration. The two end sites carry double roots.",
            ),
            (
                "Six roots",
                ["bars", [1, 1, 1, 1, 1, 1], ["−.1", ".1", "1", "1.5", "2.4", "2.6"]],
                "Split both double roots. As the split narrows, all five relative positions approach one half.",
            ),
        ],
    }


if __name__ == "__main__":
    for n in range(5, 16 if "--large" in sys.argv else 12, 2):
        spans = [sum(certificate(s)) for s in product((-1, 1), repeat=n - 3)]
        print(n, "verified words", len(spans), "largest span found", max(spans), "budget", n**3)
    for m in range(2, 17):
        g = fit((0,) * (2 * m - 2))
        assert g and max(abs(x - y) for x, y in zip(g, g[::-1])) < 1e-7
        err = max(map(abs, list(forces(g))[1:-1]))
        assert err < 2e-11
        print(m, "inner gaps", round(g[m - 1], 6), "scaled residual", format(err, ".2g"))
    for n in range(3, 21 if "--large" in sys.argv else 16):
        score, word, sides = binary(n)
        assert 2 * score <= n - 1
        print(n, "most changes", score, sides)
    for n, h in HALF.items():
        verify_even(n, h)
    print("Even-degree rational brackets", sorted(HALF))
