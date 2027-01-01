"""EE-341 to EE-344. Promotion orbits. Use --large through m=12 or --thirteen for m=13 (about 300 MB)."""
import argparse
from math import comb
from fractions import Fraction
from collections import Counter


def prom(x):
    h = 0
    for i, b in enumerate(x):
        h += 1 if b == "T" else -1
        if not h:
            return x[1:i] + "T" + x[i + 1 :] + "B"
    return x[1:] + "T"


def gen(a, b, w="", height=0):
    if not a and not b:
        yield w
    if a:
        yield from gen(a - 1, b, w + "T", height + 1)
    if b and height:
        yield from gen(a, b - 1, w + "B", height - 1)


def cycles(a, b):
    seen = bytearray(1 << (a + b))

    def key(w):
        return int(w.replace("T", "1").replace("B", "0"), 2)

    size = 0
    for w in gen(a, b):
        if not seen[key(w)]:
            orbit = []
            x = w
            while not seen[key(x)]:
                seen[key(x)] = 1
                orbit.append(x)
                x = prom(x)
            assert x == w
            size += len(orbit)
            yield orbit
    assert size == comb(a + b, b) - comb(a + b, b - 1)


def seed(m):
    return "T" * (m - 1) + "BTBBTT" + "B" * (m - 3)


def cycle(x):
    w = x
    xs = []
    while True:
        xs.append(w)
        w = prom(w)
        if x == w:
            return xs


def score(v):
    return sum(i for i, b in enumerate(v, 1) if b == "B")


def study(m, k):
    records = Counter()
    period = swing = 0
    hi = Fraction(0)
    lo = Fraction(1)
    for xs in cycles(m + k, m):
        period = max(period, len(xs))
        code = "".join(x[-1] for x in xs)
        frac = Fraction(code.count("B"), len(xs))
        lo = min(lo, frac)
        hi = max(hi, frac)
        if k != 2:
            continue
        doubled = code + code
        d = doubled.find(code, 1)
        key = min(doubled[i : i + d] for i in range(d))
        records[key] += len(xs) // d
        h = [score(w) for w in xs]
        swing = max(swing, max(h) - min(h))
    print("m", m, "k", k, "period", period, "bottom frequencies", lo, hi)
    assert lo == Fraction(m, 2 * m + k - 1) and hi == Fraction(m, m + k)
    if k == 2:
        print("swing", swing, "records", records.most_common(2))
        assert swing == ((m + 1) * (m + 2) + 2) // 3
        if m >= 6:
            assert period == len(cycle(seed(m))) == 4 * m * m - 2 * m - 18
        if m == 13:
            assert records["BBBBTT"] == 6


def readout(w):
    return "".join(x[-1] for x in cycle(w))


def examples():
    a = "TTTTTBBTTTBBBTTBBB"
    b = "TTTTTBBBTTBBTTTBBB"
    u = cycle("TTTTTTBTBBBB")
    assert cycle(a)[5] == b and cycle(b)[5] == a and readout(a) == readout(b)
    return {
        341: [
            (
                "The first moves",
                ["ribbon", cycle(seed(6))[:4]],
                "The right edge receives T, T, then B.",
            ),
            (
                "Long cycles",
                [
                    "bars",
                    [50, 114, 164, 222, 288, 362, 444, 534, 632],
                    list(map(str, range(5, 14))),
                    [1],
                ],
                "Largest period at each m. The quadratic prediction starts at six.",
            ),
        ],
        342: [
            (
                "Five steps",
                ["ribbon", cycle("TTTTTBBB")],
                "The last column contains three B in five steps.",
            ),
            (
                "Seven steps",
                ["ribbon", cycle("TTTBTBTB")],
                "Three B again, spread over a longer orbit.",
            ),
        ],
        343: [
            (
                "Two positions",
                ["ribbon", [u[0], u[25]]],
                "The bottom-row sum falls from 49 to 35 in 25 moves.",
            ),
            (
                "One period",
                ["plot", [[score(x) for x in u + [u[0]]]], ["bottom-row sum"]],
                "The difference between peak and trough is 14.",
            ),
        ],
        344: [
            ("Starting states", ["ribbon", [a, b]], "Five promotions exchange these words."),
            (
                "The two records",
                ["ribbon", [readout(a), readout(b)]],
                "Both views repeat BTTBB twice during one cycle.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    parser.add_argument("--thirteen", action="store_true")
    args = parser.parse_args()
    big = args.large or args.thirteen
    for m in range(2, 14 if args.thirteen else 13 if big else 9):
        study(m, 2)
    for k in (1, 3, 4, 5):
        for m in range(2, 9 if big else 6):
            study(m, k)
    for m in range(6, 75 if big else 16):
        assert len(cycle(seed(m))) == 4 * m * m - 2 * m - 18
    print("seed verified through", m)
    for n, frames in examples().items():
        print(n, frames[0])
