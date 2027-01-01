"""Exact grid inequalities. In a profile with denominator q each entry means a[i]/q."""
import argparse
from itertools import combinations
from fractions import Fraction as F

# Nonnegative witnesses found by linear optimization. Only integer arithmetic
# is needed to check them, including the reflected and interpolated cases.
CERT = {
    (2, 1): [1, [0, 1, 0]],
    (4, 1): [2, [0, 3, 2, 0, 0]],
    (8, 1): [4, [0, 7, 6, 1, 4, 0, 0, 0, 0]],
    (8, 3): [4, [0, 7, 6, 9, 4, 3, 0, 0, 0]],
    (16, 1): [8, [0, 15, 14, 8, 12, 0, 2, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0]],
    (16, 3): [16, [0, 30, 28, 42, 24, 22, 4, 5, 16, 0, 0, 0, 0, 0, 0, 0, 0]],
    (16, 5): [8, [0, 15, 14, 16, 12, 23, 18, 14, 8, 15, 6, 0, 0, 0, 0, 0, 0]],
    (16, 7): [8, [0, 3, 8, 17, 12, 15, 18, 21, 8, 11, 12, 9, 0, 0, 0, 0, 0]],
    (32, 1): [
        16,
        [
            0,
            31,
            30,
            13,
            28,
            11,
            16,
            16,
            24,
            0,
            0,
            0,
            4,
            0,
            0,
            0,
            16,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
        ],
    ],
    (32, 3): [
        32,
        [
            0,
            56,
            60,
            90,
            56,
            60,
            32,
            32,
            48,
            0,
            0,
            13,
            8,
            0,
            0,
            0,
            32,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
        ],
    ],
    (32, 5): [
        32,
        [
            0,
            62,
            60,
            66,
            56,
            102,
            84,
            74,
            48,
            78,
            44,
            18,
            8,
            22,
            10,
            5,
            32,
            30,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
        ],
    ],
    (32, 7): [
        160,
        [
            0,
            208,
            300,
            450,
            280,
            396,
            420,
            490,
            240,
            264,
            220,
            210,
            40,
            38,
            50,
            85,
            160,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
        ],
    ],
    (32, 9): [
        16,
        [
            0,
            31,
            30,
            26,
            28,
            33,
            32,
            29,
            24,
            51,
            46,
            41,
            36,
            37,
            28,
            22,
            16,
            39,
            30,
            24,
            12,
            9,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
        ],
    ],
    (32, 11): [
        48,
        [
            0,
            48,
            90,
            135,
            84,
            126,
            92,
            130,
            72,
            108,
            138,
            171,
            108,
            138,
            88,
            116,
            48,
            72,
            90,
            111,
            36,
            54,
            0,
            10,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
        ],
    ],
    (32, 13): [
        1104,
        [
            0,
            1500,
            792,
            2292,
            1742,
            3274,
            2598,
            2364,
            1656,
            3030,
            2196,
            3318,
            2484,
            3795,
            2898,
            2064,
            1104,
            2352,
            1392,
            2136,
            1018,
            2108,
            990,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
        ],
    ],
    (32, 15): [
        16,
        [
            0,
            3,
            6,
            9,
            28,
            31,
            34,
            37,
            24,
            27,
            30,
            33,
            36,
            39,
            42,
            45,
            16,
            19,
            22,
            25,
            12,
            15,
            18,
            21,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
            0,
        ],
    ],
}


def radii(n):
    return [1 << k for k in range(n.bit_length() - 1)]


def peak(r):
    return F(6 * r + 2 * (1 - (-F(1, 2)) ** r), 9)


def verify(a, q, ds, both=False):
    n = len(a) - 1
    assert a[0] == a[n] == 0
    for d in ds:
        for i in range(d, n - d + 1):
            t = 2 * a[i] - a[i - d] - a[i + d]
            assert t <= 2 * q and (not both or t >= -2 * q)


def envelope(n):
    a = [0] * (n + 1)
    for d in reversed(radii(n)):
        for i in range(d, n, 2 * d):
            x = a[i - d] + a[i + d]
            assert x % 2 == 0
            a[i] = n + x // 2
    return a


def witness(n, t):
    if t == 0:
        return 1, [0] * (n + 1)
    if 2 * t > n:
        q, a = witness(n, n - t)
        return q, a[::-1]
    if t % 2:
        return CERT[n, t]
    q, a = witness(n // 2, t // 2)
    return q * 2, [a[i // 2] + a[(i + 1) // 2] for i in range(n + 1)]


def iterate(n, ds, upper=False):
    a = [i * (n - i) if upper else 0 for i in range(n + 1)]
    q = 1
    allowed = [[d for d in ds if d <= min(i, n - i)] for i in range(n + 1)]
    while True:
        q *= 2
        a = [0] + [q + min(a[i - d] + a[i + d] for d in allowed[i]) for i in range(1, n)] + [0]
        yield q, a


def trial(n, ds, t):
    it = iterate(n, ds)
    for _ in range(t):
        q, a = next(it)
    return [float(F(x, q)) for x in a]


def examples():
    env = [x / 8 for x in envelope(8)]
    q, a = witness(8, 3)
    w = [x / q for x in a]
    return {
        237: [
            (
                "One more bisection",
                ["plot", [[0, 1.5, 1, 1.5, 0]], ["N = 4"]],
                "The quarter points lie one above the average at the preceding scale.",
            ),
            ("Two peaks", ["plot", [env], ["N = 8"]], "The two highest values are 9/4 at 3 and 5."),
        ],
        238: [
            (
                "A bend too far",
                ["bars", env, list("012345678"), [3, 4, 5]],
                "Across the central three positions the reverse defect is 5/2.",
            ),
            (
                "Save the left peak",
                ["bars", w, list("012345678"), [3, 4, 5]],
                "Leave the value at 3 alone and lower its mirror to pass the reverse test.",
            ),
        ],
        239: [
            (
                "Width seven",
                ["plot", [[0, 2.4, 2.8, 3.6, 3.6, 2.8, 2.4, 0]], ["Feasible heights"]],
                "At the two middle positions the height is 18/5.",
            ),
            (
                "Width eight",
                ["plot", [env], ["Upper envelope"]],
                "Adding the last point creates a new constraint, a test at distance four.",
            ),
        ],
        240: [
            (
                "Three rounds",
                ["plot", [trial(8, [1, 2, 4], 3), trial(8, [1, 3, 4], 3)], ["1, 2, 4", "1, 3, 4"]],
                "Requiring distance three in place of two already allows 5/2.",
            ),
            (
                "Six rounds",
                ["plot", [trial(8, [1, 2, 4], 6), trial(8, [1, 3, 4], 6)], ["1, 2, 4", "1, 3, 4"]],
                "The dyadic heights have stabilized. The other choice allows a higher peak.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    big = parser.parse_args().large
    for r in range(1, 13):
        n = 1 << r
        a = envelope(n)
        verify(a, n, radii(n))
        assert F(max(a), n) == peak(r)
        if n <= 32:
            for t in range(n + 1):
                q, b = witness(n, t)
                verify(b, q, radii(n), True)
                assert min(b) >= 0 and a[t] * q == n * b[t]
        print("EE-237", n, peak(r), "EE-238 certified" if n <= 32 else "")
    verify([0, 12, 14, 18, 18, 14, 12, 0], 5, radii(7))
    for n in range(2, 257 if big else 65):
        r = (n - 1).bit_length()
        for k, (q, a) in enumerate(iterate(n, radii(n), True)):
            if 3 * max(a) <= (2 * r + 12) * q:
                break
            assert k < 512
    print("EE-239 all upper bounds through", n)
    for r in range(1, 6):
        n = 1 << r
        excluded = 0
        for ds in combinations(range(1, n // 2 + 1), r):
            if list(ds) == radii(n):
                continue
            if ds[0] != 1:
                q = 1
                a = [0, n] + [0] * (n - 1)
            else:
                for k, (q, a) in enumerate(iterate(n, ds)):
                    if max(a) > q * peak(r):
                        break
                    assert k < 32
            verify(a, q, ds)
            assert max(a) > q * peak(r)
            excluded += 1
        print("EE-240", n, "alternatives excluded", excluded)
