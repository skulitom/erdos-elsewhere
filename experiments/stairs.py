"""Enumerate the four local steps and multiply their exponent sets exactly."""
import argparse
from itertools import product

steps = ((1, 1), (1, 2), (2, 1), (2, 2))


def path(w):
    x = 0
    y = sum(steps[c][1] for c in w)
    a = [(x, y)]
    for c in w:
        u, v = steps[c]
        x += u
        y -= v
        a.append((x, y))
    return tuple(a)


def multiply(a, b):
    d = {}
    for x, y in a:
        for u, v in b:
            r = x + u
            if r not in d or y + v < d[r]:
                d[r] = y + v
    z = []
    l = max(d.values()) + 1
    for x in sorted(d):
        if d[x] < l:
            l = d[x]
            z.append((x, l))
    return tuple(z)


def powers(a, k):
    z = ((0, 0),)
    r = []
    for j in range(k):
        z = multiply(a, z)
        r.append(len(z))
    return r


def shape(code):
    return path(tuple(map(int, code)))


def draw(a):
    return [
        "path",
        list(map(list, a)),
        [str(x) for x, y in a],
        [1 if x + y > a[0][1] else 0 for x, y in a],
    ]


def samples(v):
    return ["bars", v, [str(i + 1) for i in range(len(v))], []]


def examples():
    a = shape("32013")
    e = shape("002100")
    b = multiply(e, e)
    u = powers(shape("2313"), 8)
    v = powers(shape("213"), 7)
    return {
        229: [
            (
                "Six generators",
                draw(a),
                "Dots are labeled by the exponent of x. Gold dots lie one degree above the others.",
            ),
            (
                "Nine survivors",
                draw(multiply(a, a)),
                "The square keeps every even exponent from 0 to 16 and loses the high dots.",
            ),
        ],
        230: [
            ("An ideal with a gap", draw(shape("0030")), "The missing horizontal coordinate is 3."),
            (
                "A second ideal",
                draw(shape("0300")),
                "Move the gap to 2. Both squares fill the same line from 0 to 10.",
            ),
            (
                "Same cube",
                ["ribbon", ["################"]],
                "All 16 degree-fifteen monomials are present in each cube.",
            ),
        ],
        231: [
            (
                "First four generators",
                samples(v),
                "Counts for powers of 213 start at 4. The increments settle at 5 in this window.",
            ),
            (
                "Insert one step",
                samples(u),
                "For 2313 two increments of 4 are followed by 5, 6 and then 7.",
            ),
        ],
        232: [
            ("The extra corner", draw(e), "The point (4,4) sits above the degree-seven line."),
            (
                "A full square",
                ["ribbon", ["".join("#" if (x, 14 - x) in b else "." for x in range(15))]],
                "Every term of degree 14 occurs, even though the original line was incomplete.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    big = parser.parse_args().large
    d = {}
    for m in range(1, 9 if big else 7):
        low = 10 * m
        F = 0
        cutoff = 1
        for w in product(range(4), repeat=m):
            a = path(w)
            b = multiply(a, a)
            low = min(low, len(b))
            assert 3 * len(b) >= 4 * (m + 1) + 3 if m >= 2 else len(b) == 3
            if b in d:
                assert multiply(b, a) == multiply(b, d[b])
            else:
                d[b] = a
            D = a[0][1]
            if len(b) == 2 * D + 1 and all(x + y == 2 * D for x, y in b):
                F += 1
            if 2 <= m <= (6 if big else 4):
                r = powers(a, 2 * m + 2)
                for i in range(len(r) - 2):
                    if r[i] + r[i + 2] != 2 * r[i + 1]:
                        cutoff = max(cutoff, i + 2)
        assert low == [0, 3, 5, 7, 8, 9, 11, 13, 13][m]
        assert F == [0, 1, 1, 2, 4, 8, 17, 38, 88][m]
        print("EE-229,230,232", m, "steps, minimum", low, "cumulative squares", len(d), "full", F)
        if 2 <= m <= (6 if big else 4):
            assert cutoff == 2 * m - 3
            print("EE-231", m + 1, "generators, observed cutoff", cutoff)
    if big:
        assert len(d) == 78883
    for k in range(21):
        a = shape("3" + "201" * k + "3")
        assert len(multiply(a, a)) == 4 * k + 5
    print("EE-229 family through k=20")
