"""Samples for Lanterns. Angular scans use floating point, not certified bounds."""
from math import pi, cos, sin, sqrt, isclose
from itertools import combinations_with_replacement
from random import Random


def field(angles, t, shade=False):
    readings = [3 / (5 - 4 * cos(t - a)) for a in angles]
    return sum(readings) - (max(readings) if shade else 0)


def regular(n, offset=0):
    return [offset + 2 * pi * i / n for i in range(n)]


def scan(angles, steps=72, shade=False):
    return [field(angles, t, shade) for t in regular(steps)]


def grid(n, N):
    # Start at zero and take a largest gap as the final gap.
    readings = [scan([a], 16 * N) for a in regular(N)]
    bestLow = -1
    bestHigh = 3 * n
    for suffix in combinations_with_replacement(range(N), n - 1):
        w = (0,) + suffix
        if N - w[-1] < max(j - i for i, j in zip(w, w[1:])):
            continue
        y = [sum(p) - max(p) for p in zip(*(readings[k] for k in w))]
        bestLow = max(bestLow, min(y))
        bestHigh = min(bestHigh, max(y))
    return bestLow, bestHigh


def changes(a):
    signs = [v > 0 for v in a if abs(v) > 1e-10]
    return sum(u != v for u, v in zip(signs, signs[1:] + signs[:1]))


def peaks(angles, N=720):
    # Count changes of the sign of the derivative.
    d = [sum(-12 * sin(t - a) / (5 - 4 * cos(t - a)) ** 2 for a in angles) for t in regular(N)]
    return changes(d) // 2


def examples():
    def line(w, label, shade=False):
        return ["plot", [scan(w, 73, shade)], [label]]

    pairs = [0, 0, pi, pi]

    def close(c):
        from math import acos

        a = acos(c)
        return [
            "plot",
            [[field([a, -a], i / 120) for i in range(-120, 121)]],
            ["Angle from −1 to 1"],
        ]

    return {
        205: [
            (
                "Square",
                line(regular(4), "One lamp off", True),
                "The observer makes one turn. The brightest lamp goes dark at each point. The four low points have height 23/15.",
            ),
            (
                "Two pairs",
                line(pairs, "One lamp off", True),
                "The minimum rises to about 1.749. Each of the two occupied sites has a backup.",
            ),
        ],
        206: [
            (
                "Three lamps",
                line(regular(3), "Glare after shading", True),
                "For three equally spaced lamps the midpoint peak is 4/3. Shading removes only one term even at a tie.",
            ),
            (
                "Four lamps",
                [
                    "plot",
                    [scan(regular(4), 72, True), scan(pairs, 72, True)],
                    ["Square", "Two pairs"],
                ],
                "The paired lamps win on the minimum and lose on the maximum.",
            ),
        ],
        207: [
            (
                "Two against two",
                [
                    "plot",
                    [scan(regular(2)), scan(regular(2, pi / 2))],
                    ["East and west", "North and south"],
                ],
                "The fields agree at four diagonal directions and differ at every other direction.",
            ),
            (
                "Five against five",
                [
                    "plot",
                    [scan(regular(5), 180), scan(regular(5, pi / 5), 180)],
                    ["Pentagon", "Half-step turn"],
                ],
                "Ten intersections remain. The vertical axis is enlarged to show the small changes.",
            ),
        ],
        208: [
            (
                "A split maximum",
                close(4 / 5),
                "Two lamps with horizontal coordinate 4/5 make a local minimum in the middle.",
            ),
            (
                "A common peak",
                close(12 / 13),
                "At horizontal coordinate 12/13 the central point becomes a local maximum. Neither lamp is there.",
            ),
        ],
    }


if __name__ == "__main__":
    exact = (9 + 6 * sqrt(2)) / 10
    for n in range(3, 9):
        lo, hi = grid(n, n * (3 if n <= 6 else 2))
        formula = n * (2**n - 1) / (2**n + 1) - 3 / (5 - 4 * cos(pi / n))
        assert isclose(hi, formula, abs_tol=1e-9)
        if n == 4:
            assert abs(lo - exact) < 0.001
        print("EE-205 and EE-206", n, round(lo, 7), round(hi, 7))
    for n in range(1, 13):
        w = regular(n)
        y = [field(w, t) - field(regular(n, pi / n), t) for t in regular(240 * n)]
        assert changes(y) == 2 * n and peaks(w) == n
    print("EE-207 and EE-208 regular layouts through 12")
    rng = Random(176)
    for n in range(2, 9):
        maxima = 0
        crossings = 0
        for _ in range(100):
            a, b = ([rng.random() * 2 * pi for _ in range(n)] for j in range(2))
            maxima = max(maxima, peaks(a, 360))
            crossings = max(crossings, changes([u - v for u, v in zip(scan(a, 360), scan(b, 360))]))
        print("EE-207 and EE-208", n, "sampled maxima for crossings and peaks", crossings, maxima)
