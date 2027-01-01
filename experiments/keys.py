"""Sign-polynomial experiments, EE-117 to EE-120. Use --large for all stated ranges."""
import sys
from cmath import pi, exp
from itertools import product
from collections import defaultdict
from functools import cache


@cache
def pass_five(w):
    for x, y, d in [(1, 0, 1), (-1, 0, 1), (0, 1, 1), (3, 4, 5), (-3, 4, 5)]:
        a, b, D = w[-1], 0, 1
        for t in reversed(w[:-1]):
            D *= d
            a, b = x * a - y * b + t * D, x * b + y * a
        if a * a + b * b > 3 * len(w) * D * D:
            return False
    return True


def survivors():
    W = [(1, 1)]
    counts = [1]
    while W:
        n = len(W[0]) + 1
        W = [
            w + (a,)
            for w in W
            for a in (-1, 1)
            if all(pass_five((w + (a,))[j:]) for j in range(n - 2))
        ]
        counts.append(len(W))
    return counts


def abs2(w, z):
    u = 0
    for a in reversed(w):
        u = u * z + a
    return abs(u) ** 2


def signs(w):
    return "".join("+" if a > 0 else "-" for a in w)


def roots(K):
    return [exp(2j * pi * t / K) for t in range(K // 2 + 1)]


def rotation(w, K=32):
    n = len(w)
    R = roots(K)
    return [min(abs2(w[s:] + w[:s], z) for z in R) for s in range(n // 2)]


def energy(w):
    n = len(w)
    return n * n + 2 * sum(sum(x * y for x, y in zip(w, w[t:])) ** 2 for t in range(1, n))


def sound(w):
    return 2 * energy(w) <= 3 * len(w) ** 2


def census(N):
    rows = [(1, 1)]
    for n in range(3, N + 1):
        rows = [w + (a,) for w in rows for a in (1, -1) if sound(w + (a,))]
        both = [w for w in rows if all(sound(w[-m:]) for m in range(3, n))]
        yield n, len(rows), both


def count(d, n):
    def rows(u, v):
        for w in product((1, -1), repeat=v - u):
            yield tuple(sum(a * i**r for i, a in enumerate(w, u)) for r in range(d))

    H = defaultdict(int)
    for x in rows(0, n // 2):
        H[x] += 1
    return sum(H.get(tuple(-s for s in y), 0) for y in rows(n // 2, n))


def parse(s):
    return tuple(1 if x == "+" else -1 for x in s)


def binary(d):
    return tuple((-1) ** i.bit_count() for i in range(2**d))


def examples():
    w = parse("++--++-+----")
    y = parse("++-+----+")

    def fourth(a):
        return [round(energy(a[:n]) / n**2, 2) for n in range(1, len(a) + 1)]

    t = binary(4)
    return {
        117: [
            (
                "Survivors",
                ["bars", survivors(), [str(n) for n in range(2, 14)]],
                "Start with two plus signs. At each length, test every window at five points with the stricter squared bound of three times its length.",
            ),
            (
                "Compare two waves",
                [
                    "plot",
                    [
                        [round(abs2(v, z) / 8, 2) for z in roots(100)]
                        for v in ((1,) * 8, parse("+++-++-+"))
                    ],
                    ["All plus", "Mixed signs"],
                ],
                "Squared magnitude per coefficient as the angle runs from zero to half a turn. The two words both have length eight.",
            ),
        ],
        118: [
            (
                f"{k} angles",
                ["bars", [round(x, 3) for x in rotation(w, k)], [str(i) for i in range(6)]],
                "Each bar is the smallest sampled squared magnitude for one shift of ++--++-+----. Finer sampling can reveal dips between grid points.",
            )
            for k in (32, 1024)
        ],
        119: [
            (
                "Nine signs",
                ["ribbon", [signs(y), signs(y[::-1])]],
                "Test prefixes of both rows. Reversing the lower row turns the original suffixes into prefixes.",
            ),
            (
                "Fourth moments",
                ["plot", [fourth(y), fourth(y[::-1]), [1.5] * 9], ["Left", "Right", "Limit"]],
                "The mean fourth power divided by length squared stays at or below 1.5 for both ends.",
            ),
        ],
        120: [
            (
                "Binary parity",
                ["ribbon", [signs(t[:8]), signs(t[8:])]],
                "The second half negates the first. Read both rows in order for a word canceling four moments.",
            ),
            (
                "At a cube root",
                ["bars", [3**d for d in range(1, 7)], [str(d) for d in range(1, 7)]],
                "Squared magnitude triples at each step even though the length only doubles.",
            ),
        ],
    }


if __name__ == "__main__":
    large = "--large" in sys.argv
    assert survivors() == [1, 2, 3, 5, 7, 8, 9, 8, 5, 3, 1, 0]
    print("EE-117", survivors())
    for K in (32, 1024):
        v = min(rotation(parse("++--++-+----"), K))
        print("EE-118, sampled minimum", K, v)
        assert abs(v - (1.3868741 if K == 32 else 0.2264396)) < 1e-6
    for n, one, both in census(46 if large else 30):
        assert n < 10 or not both
        if n == 9:
            assert parse("++-+----+") in both
        if n == 46:
            assert one == 20227
        if n in (9, 10, 20, 30, 40, 46):
            print("EE-119", n, one, len(both))
    for d in range(1, 6 if large else 5):
        a = binary(d)
        assert all(sum(i**r * x for i, x in enumerate(a)) == 0 for r in range(d))
        assert count(d, 2**d) == 2
        print("EE-120, depth and signing count", d, 2)
