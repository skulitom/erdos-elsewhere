"""EE-337–340. Exhaustive up to rotation. Use --large through m=9."""
import argparse
from itertools import combinations
from fractions import Fraction as F


def paths(m):
    n = 2 * m
    for p in combinations(range(1, n), m - 1):
        s = {0, *p}
        v = "".join("+" if i in s else "-" for i in range(n))
        if all(v <= v[i:] + v[:i] for i in range(1, n)):
            yield v


def height(v):
    h = len(v) // 2
    r = [h]
    for x in v:
        h += 1 if x == "+" else -1
        r.append(h)
    return r


def stats(v):
    n = len(v)
    w = height(v)
    c = [1 << (z - min(w)) for z in w[1:]]
    r = [1 << (max(w) - z) for z in w[1:]]
    L = max(c)
    R = sum(r)
    C = sum(c)
    d = [c[i] + c[i - 1] for i in range(n)]
    K = 0
    M = 0
    for i in range(n):
        g = 0
        for j in range(i + 1, n):
            g += r[j - 1]
            u = g * (R - g)
            K += d[i] * d[j] * u
            M = max(M, u)
    return F(K, 2 * C * L * R), F(2 * C * M, L * R), max(w) - min(w)


def trace(v):
    n = len(v)
    p = [2 if c == "+" else 1 for c in v]
    total = 0
    for i in range(n):
        d = [int(j == i) for j in range(n)]
        for t in range(n):
            a = [x * y for x, y in zip(p, d)]
            b = [3 * x - y for x, y in zip(d, a)]
            d = [x + y for x, y in zip(a[-1:] + a[:-1], b[1:] + b[:1])]
        total += d[i]
    return total


def hill(n):
    return "+" * n + "-" * n


def study(m):
    values = [(stats(v), trace(v), v) for v in paths(m)]
    a, b = min(w[0] for w, _, v in values), max(w[0] for w, _, v in values)
    g = min(2 * (w[2] + 1) * w[0] for w, _, v in values)
    t, p = max((t, v) for _, t, v in values)
    print(m, len(values), "min", a, "max", b, "weighted", g, "return", t, p)
    assert a == stats(hill(m))[0] and g == 3 * m * m - 1
    if m >= 4:
        assert b == stats(hill(m // 2) + hill(m - m // 2))[0]
    print(
        "one, split, alternating", a, stats(hill(m // 2) + hill(m - m // 2))[0], stats("+-" * m)[0]
    )


def circuit(v):
    n = len(v)
    return [
        "circle",
        list(v),
        [[i, (i + 1) % n, 3] for i in range(n)],
        [0 if i == "+" else 1 for i in v],
    ]


def examples():
    return {
        337: [
            (
                "One basin",
                circuit(hill(4)),
                "Pluses favor clockwise travel. The attracting seam is at the bottom.",
            ),
            (
                "Three layouts",
                ["bars", [9.7, 12.625, 11.75], ["one", "two", "alt"]],
                "Mean steps for eight sites in one basin, two basins or alternation.",
            ),
        ],
        338: [
            (
                "Two basins",
                circuit(hill(2) * 2),
                "A stationary start and target can be attracted to different seams.",
            ),
            (
                "Two peaks",
                ["plot", [height(hill(2) * 2)], ["height after each site"]],
                "The edge conductance doubles on each ascent.",
            ),
        ],
        339: [
            (
                "Range one",
                ["plot", [height("+-" * 4)], ["alternating"]],
                "For m = 4 the weighted cost 2(H+1)K is 47.",
            ),
            (
                "Range four",
                ["plot", [height(hill(4))], ["one basin"]],
                "The search time falls but the weighted cost rises to 97.",
            ),
        ],
        340: [
            (
                "Three repeats",
                ["ribbon", ["+++---"] * 3],
                "Concatenate the rows to get a maximizing 18-site ring.",
            ),
            (
                "Trace at 48 steps",
                [
                    "bars",
                    [5.841, 6.277, 7.347, 8.154, 7.324, 5.9, 4.088, 2.207],
                    ["1", "2", "3", "4", "6", "8", "12", "24"],
                    [3],
                ],
                "Compare eight periodic words by the length of one run.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    big = parser.parse_args().large
    for m in range(2, 10 if big else 7):
        study(m)
    print("337", stats(hill(8)))
    print(
        "340",
        [(d, round(trace(hill(d) * (24 // d)) / 3**48, 5)) for d in range(1, 25) if 24 % d == 0],
    )
