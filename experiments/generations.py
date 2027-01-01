"""EE-365 to EE-368. Critical random trees. Use --large for m=100000 and all reported schedule searches."""
from decimal import Decimal, localcontext
from fractions import Fraction
from itertools import combinations
from math import fsum
import argparse


def words(m):
    for t in combinations(range(2 * m), m):
        yield "".join("2" if i in t else "3" for i in range(2 * m))


def counts(w, p):
    a, b, c = 1 - p, p, 0
    for k in w[::-1]:
        if k == "2":
            a, b, c = (1 + a * a) / 2, a * b, a * c + b * b / 2
        else:
            a, b, c = (2 + a**3) / 3, a * a * b, a * a * c + a * b * b
    return a, b, c


def reciprocal(w):
    u = 1.0
    for k in w[::-1]:
        x = 1 / u
        u += 1 / (2 - x) if k == "2" else (3 - x) / (3 - 3 * x + x * x)
    return u


def correction(m):
    def block(w):
        u = Decimal(1)
        for k in w[::-1]:
            for _ in range(m):
                x = 1 / u
                u += 1 / (2 - x) if k == "2" else (3 - x) / (3 - 3 * x + x * x)
        return u

    with localcontext() as ctx:
        ctx.prec = 38
        gap = block("23") - block("32")
        return gap, gap - Decimal(m).ln() / 6


def optimum(m):
    # Evaluate all schedules at each retention rate using floating-point arithmetic.
    S = list(words(m))
    blocks = ["3" * j + "2" * m + "3" * (m - j) for j in range(m + 1)]
    transitions = []
    prev = None
    for i in range(1, 40):
        p = i / 40
        vals = {w: counts(w, p) for w in S}
        assert max(v[1] for v in vals.values()) <= vals[blocks[-1]][1] + 1e-14
        lead = max(blocks, key=lambda w: vals[w][2])
        assert max(v[2] for v in vals.values()) <= vals[lead][2] + 1e-14
        if lead != prev:
            transitions.append((p, lead))
            prev = lead
    print(m, "pair winners at sampled transitions", transitions)


def variance(m):
    a = [reciprocal(w) for w in words(m)]
    r = fsum(a) / len(a)
    return fsum((x - r) ** 2 for x in a) / len(a)


def examples():
    ps = [i / 40 for i in range(41)]
    return {
        365: [
            (
                "Reversal",
                ["ribbon", ["22223333", "33332222"]],
                "Evaluate survival by reading each schedule from right to left.",
            ),
            (
                "Centered gap",
                [
                    "bars",
                    [float(correction(m)[1]) for m in [10, 50, 100, 1000]],
                    ["10", "50", "100", "1k"],
                ],
                "Subtract log(m)/6 from the difference of reciprocals.",
            ),
        ],
        366: [
            (
                "At half retention",
                ["bars", [17 / 192, 25 / 256], ["23", "32"], [1]],
                "Starting with type 3 gives the larger chance of exactly one retained leaf.",
            ),
            (
                "All retention rates",
                ["plot", [[counts(w, p)[1] for p in ps] for w in ("23", "32")], ["23", "32"]],
                "The singleton advantage of 32 vanishes at both ends.",
            ),
        ],
        367: [
            (
                "Pair advantage",
                [
                    "plot",
                    [[counts("32", p)[2] - counts("23", p)[2] for p in ps], [0] * 41],
                    ["32 minus 23", "zero"],
                ],
                "The difference changes sign between retention rates 0.7 and 0.8.",
            ),
            (
                "A moving block",
                ["ribbon", ["222333", "322233", "332223", "333222"]],
                "Best orders at p = 0.1, 0.3, 0.5 and 0.8.",
            ),
        ],
        368: [
            (
                "Six environments",
                ["ribbon", list(words(2))],
                "Each has two generations of each type.",
            ),
            (
                "Variance",
                ["bars", [0.007347, 0.009585, 0.010378, 0.010843], ["1", "4", "7", "10"]],
                "Variance of reciprocal survival over all balanced schedules at four sizes.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    big = parser.parse_args().large
    for w in ("23", "32"):
        print(w, "probabilities for zero, one, two", counts(w, Fraction(1, 2)))
    for m in [10, 100, 1000, 10000, 100000] if big else [10, 100, 1000]:
        print("gap", m, *correction(m))
    for m in range(1, 8 if big else 6):
        optimum(m)
    for m in range(1, 11 if big else 7):
        print("variance", m, variance(m))
