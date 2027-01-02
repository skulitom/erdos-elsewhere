"""Outer billiards in quarter units, with an independent supporting-line test."""
import argparse
from math import comb


def vertices(m, k):
    a = 4 * m
    b = a - 4 * k
    return [(0, 0), (a, 0), (a, b), (b, a), (0, a)]


def direct(m, k):
    V = vertices(m, k)
    x, y = 4 * m + 1, 2
    points = []
    word = ""
    while True:
        points.append([x, y])
        hits = [
            i
            for i, (u, v) in enumerate(V)
            if all((u - x) * (q - v) > (v - y) * (p - u) for p, q in V if (p, q) != (u, v))
        ]
        assert len(hits) == 1
        i = hits[0]
        u, v = V[i]
        word += "ABCDE"[i]
        x, y = 2 * u - x, 2 * v - y
        if (x, y) == (4 * m + 1, 2):
            return points, word
        assert len(points) < 50000


def orbit(m, k, r=0, j=0):
    a = m * 4
    b = a - 4 * k
    x, y = X, Y = a + 1 + 4 * r, 2 + 4 * j
    height = max(X, Y)
    record = (0, X, Y)
    for step in range(1, 50000001):
        if x < 0 and y > 0:
            x, y = -x, -y
        elif y < 0 and x < a:
            x, y = 2 * a - x, -y
        elif x > a and x + y < a + b:
            x, y = 2 * a - x, 2 * b - y
        elif x + y > a + b and y < a:
            x, y = 2 * b - x, 2 * a - y
        elif y > a and x > 0:
            x, y = -x, 2 * a - y
        else:
            raise ValueError((x, y))
        if x > height or x < -height or y > height or y < -height:
            height = max(abs(x), abs(y))
            record = (step, x, y)
        if x == X and y == Y:
            return step, height, record
    raise RuntimeError("return search exceeded budget")


def forecast(r):
    return 22916 + 61384 * r + 75680 * comb(r, 2) + 44608 * comb(r, 3) + 10240 * comb(r, 4)


def cycle(v, labels):
    return [
        "graph",
        v,
        [[i, (i + 1) % len(v), 3] for i in range(len(v))],
        labels,
        [1] + [0] * (len(v) - 1),
    ]


def examples():
    P, word = direct(2, 1)

    def row(a):
        return ["bars", a, [str(i) for i in range(len(a))], []]

    return {
        469: [
            (
                "Five pivots",
                cycle(vertices(2, 1), list("ABCDE")),
                "The top right corner of a square has been clipped off.",
            ),
            (
                "Fourteen reflections",
                cycle(P, [str(i) for i in range(14)]),
                "Connect consecutive positions from 0. Each segment has a pivot at its midpoint.",
            ),
            (
                "Mirror word",
                ["ribbon", [word[:7], word[7:]]],
                "Read the pivots from left to right, starting in the top row.",
            ),
        ],
        470: [
            (
                f"Offsets {a} to {a+11}",
                row([orbit(2, 1, r=i + a)[0] for i in range(12)]),
                "Return times by position inside a block of twelve successive starts.",
            )
            for a in (0, 12)
        ],
        471: [
            (
                f"Side {m}",
                ["bars", [orbit(m, k)[1] for k in range(1, m)], [str(k) for k in range(1, m)], [1]],
                "Largest absolute coordinate in quarter units by cut size. The cut of two attains the proposed bound.",
            )
            for m in (5, 9)
        ],
        472: [
            (
                "Return times in thousands",
                row([round(forecast(r) / 1000, 2) for r in range(6)]),
                "The side starts at nine and increases by four per step. Times shown to the nearest ten.",
            ),
            (
                "Fourth differences",
                ["bars", [10240, 10240], ["first", "next"], []],
                "Two successive blocks of five times give the same fourth difference.",
            ),
        ],
    }


def main(large):
    for m, k in [(2, 1), (3, 1), (5, 2), (9, 2)]:
        path, word = direct(m, k)
        t, h, rec = orbit(m, k)
        assert t == len(path) and h == max(max(abs(x), abs(y)) for x, y in path)
        if m == 2:
            assert word == "CDEABDABEACEAB"
    for m in range(2, 41 if large else 11):
        for j in range(m):
            t = orbit(m, 1, j=j)[0]
            assert t == (
                8 * m - 2
                if m % 2 == j % 2
                else 16 * m - 14
                if m % 2 == 0
                else 16 * m * m - 12 * m - 6
            )
    t = [orbit(2, 1, r=i)[0] for i in range(240 if large else 120)]
    d = [b - a for a, b in zip(t, t[12:])]
    assert d[:-12] == d[12:] and set(d) == {28, 84}
    print("ray", t[:24], d[:12])
    for m in range(2, 22 if large else 11):
        for k in range(1, m):
            period, h, rec = orbit(m, k)
            cap = 16 * m * (m - 1) - 2
            assert h <= cap and (h == cap) == (k == 2 and m % 4 == 1)
            if h == cap:
                print("side, height, record", m, h, rec)
    for r in range(9 if large else 3):
        t = orbit(9 + 4 * r, 2)[0]
        assert t == forecast(r)
        print("r, period", r, t)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    main(p.parse_args().large)
