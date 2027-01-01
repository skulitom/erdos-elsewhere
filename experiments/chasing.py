"""EE-301–304. Add --large for periods through 18 and the full turn samples."""
import argparse, random
from itertools import product
from fractions import Fraction


def step(x):
    return tuple(x[i - 1] + 2 * t + x[(i + 1) % len(x)] for i, t in enumerate(x))


def dx(x):
    return tuple(x[i - 1] - x[(i + 1) % len(x)] for i in range(len(x)))


def lap(m):
    return (1,) * m + (-1,) * (2 * m) + (1,) * m


def score(d):
    return sum(map(abs, d))


def words(n):
    for v in product((-1, 1), repeat=n - 1):
        x = (1,) + v
        if all(x >= x[i:] + x[:i] for i in range(1, n)):
            yield x


def dot(x, y):
    return sum(a * b for a, b in zip(x, y))


def lap_scores(m, stop):
    x = lap(m)
    y = (-1,) * m + (1,) * (2 * m) + (-1,) * m
    # x is positive on the first and last quarters. Rotate it
    # by a quarter to make the first half positive.
    x = x[-m:] + x[:-m]
    d = dx(x)
    for _ in range(stop + 1):
        yield dot(d, y)
        d = step(d)


def audit(last):
    laps = {m: list(lap_scores(m, 15)) for m in range(1, 13)}
    opt = [max(Fraction(v[t], 4 * m) for m, v in laps.items()) for t in range(16)]
    print(
        "301 best m",
        [[m for m, v in laps.items() if Fraction(v[t], 4 * m) == opt[t]] for t in range(16)],
    )
    for n in range(3, last + 1):
        best = [0] * 16
        for x in words(n):
            d = dx(x)
            for t in range(16):
                best[t] = max(best[t], score(d))
                d = step(d)
        for t, k in enumerate(best):
            assert k <= opt[t] * n
            if n % 8 == 0 and laps[n // 4][t] >= 2 * laps[n // 8][t]:
                assert k == laps[n // 4][t]
    print("No exceptions through length", last)
    for n in (8, 16, 24, 32, 40, 80):
        print(
            "302",
            n,
            next(
                t
                for t, (a, b) in enumerate(
                    zip(lap_scores(n // 4, n * n), lap_scores(n // 8, n * n))
                )
                if a >= 2 * b
            ),
        )


witnesses = [
    ["+--+-+-+", "-+-+--+-", [0, 2, 5]],
    ["+++-+++----+++-+", "-+-++--++--++-+-", [0, 2, 11, 18]],
    ["+++-+++-+-+--+--++----++", "+--+-+---+++-----+--++--", [0, 2, 10, 18, 33]],
    [
        "--+++---+--++---+-+-++-+-+--+-+--+----+-++--+--+--++--+-+-+---++--+--++-+-+---++",
        "+-++-+++----+-+-+-+++---++--+--++++++---+----++++++++++++------++-+++---+--++++-",
        [0, 1, 6, 9, 74, 150],
    ],
]


def decode(s):
    return tuple(1 if i == "+" else -1 for i in s)


def check(x, y, times):
    assert len(x) == len(y) and times == sorted(set(times)) and times[-1] <= len(x) ** 2
    d = dx(decode(x))
    v = []
    for t in range(times[-1] + 1):
        if t in times:
            v.append(dot(d, decode(y)))
        d = step(d)
    assert all(a * b < 0 for a, b in zip(v, v[1:]))
    return v


def kernel(n, t):
    k = [0] * n
    c = 1
    for i in range(t + 1):
        k[i % n] += c
        c = c * (t - i) // (i + 1)
    return k


def columns(n, t):
    k = kernel(n, t)
    d = [k[i - 1] - k[i] for i in range(n)]
    return [d[-j:] + d[:-j] for j in range(n)]


# Translate and scale each coordinate from signs to bits, preserving all turn signs.
def mixed(x, y, c):
    a = [sum(k[i] for i, v in enumerate(x) if v) for k in c]
    b = [sum(k[i] for i, v in enumerate(y) if v) for k in c]
    d = [a[i - 1] * b[i] - b[i - 1] * a[i] for i in range(len(a))]
    return min(d) < 0 < max(d)


def sample(n, m):
    r = random.Random(1000 + n)
    words = [
        ([r.getrandbits(1) for i in range(n)], [r.getrandbits(1) for i in range(n)])
        for _ in range(m)
    ]
    return [
        sum(mixed(x, y, cols) for x, y in words)
        for cols in [columns(n, q * n * n // 8) for q in range(1, 5)]
    ]


def draw(m, t):
    p = [(1, -1), (1, 1), (-1, 1), (-1, -1)]
    p = [z for z in p for _ in range(m)]
    for _ in range(t):
        p = [((a + c) / 2, (b + d) / 2) for (a, b), (c, d) in zip(p, p[1:] + p[:1])]
    return [
        "graph",
        p,
        [[i, (i + 1) % len(p), i // m] for i in range(len(p))],
        [""] * len(p),
        [i // m for i in range(len(p))],
    ]


def examples():
    x, y, ts = witnesses[0]
    a, b = decode(x), decode(y)
    for _ in range(5):
        a, b = [tuple(u + v for u, v in zip(w, w[1:] + w[:1])) for w in (a, b)]
    d = [
        (a[i] - a[i - 1]) * (b[(i + 1) % 8] - b[i]) - (b[i] - b[i - 1]) * (a[(i + 1) % 8] - a[i])
        for i in range(8)
    ]
    return {
        301: [
            ("Four vertices", draw(1, 2), "Two midpoint rounds leave area 1, or 1/4 per vertex."),
            (
                "Eight vertices",
                draw(2, 2),
                "With each corner repeated, the octagon retains area 7/2.",
            ),
        ],
        302: [
            (
                f"Round {t}",
                ["bars", [a, b], ["one", "two"], [int(b > a)]],
                "The larger scaled area is highlighted. Both chains use sixteen vertices.",
            )
            for t, a, b in [(5, 8000, 8960), (6, 31296, 30592)]
        ],
        303: [
            ("Coordinates", ["ribbon", [x, y]], "Each column gives the two signs of a vertex."),
            (
                "Twice area times 4ᵗ",
                ["bars", check(x, y, ts), list(map(str, ts))],
                "The signs at rounds 0, 2 and 5 alternate.",
            ),
        ],
        304: [
            (
                "Turns at round five",
                ["bars", d, list(map(str, range(8))), [d.index(12)]],
                "Seven negative turns compete with a single positive one. Values scaled by 4⁵.",
            ),
            (
                "Mixed samples",
                ["bars", [1399, 254, 47, 8], ["1", "2", "3", "4"]],
                "Among 2,000 lists of length 64, fewer show both signs as q grows.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    large = parser.parse_args().large
    audit(18 if large else 12)
    for x, y, times in witnesses:
        print("303", len(x), times, check(x, y, times))
    for n in (16, 32, 64) if large else (16,):
        print("304", n, sample(n, 2000 if large else 200))
