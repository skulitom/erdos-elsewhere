"""EE-369 to EE-372. Numerical experiments with half of a root grid.
Use --large through n=12. Results use floating-point complex numbers, not interval certificates.
"""
import argparse
from itertools import combinations
from cmath import exp, pi


def poly(v):
    c = [1]
    for z in v:
        c = [c[0]] + [a - z * b for a, b in zip(c[1:], c)] + [-z * c[-1]]
    return c


def solve(coef):
    # Use simultaneous Aberth iterations, followed by a coefficient reconstruction test.
    # Trim numerical zero factors at the center. Approximate other roots simultaneously.
    c = coef[:]
    while abs(c[-1]) < 1.0e-11:
        c.pop()
    d = len(c) - 1
    if not d:
        return [0j] * (len(coef) - 1)
    a = [0.88 * exp(2j * pi * (j + 0.31) / d) for j in range(d)]
    for _ in range(120):
        steps = []
        for j, z in enumerate(a):
            p = 1
            dp = 0
            for b in c[1:]:
                dp = dp * z + p
                p = p * z + b
            den = dp - p * sum(1 / (z - t) for i, t in enumerate(a) if i != j)
            steps.append(p / den if den else 0j)
        a = [z - h for z, h in zip(a, steps)]
        if max(map(abs, steps)) < 1.0e-13:
            break
    a += [0j] * (len(coef) - len(c))
    assert max(abs(x - y) for x, y in zip(poly(a), coef)) < 1.0e-6, (coef, a)
    return a


def critical(n, w):
    z = [exp(1j * pi * k / n) for k in w]
    c = [b * (n - j) / n for j, b in enumerate(poly(z)[:-1])]
    return z, solve(c)


def subsets(n):
    for x in combinations(range(1, 2 * n), n - 1):
        w = (0,) + x
        g = tuple(b - a for a, b in zip(w, w[1:] + (2 * n,)))
        if any(h[i:] + h[:i] < g for h in [g, g[::-1]] for i in range(n)):
            continue
        yield w, g


def study(n):
    high = 0
    low = 1
    ss = n
    reach = 0
    t = 0
    for w, g in subsets(n):
        if g == (2,) * n:
            continue
        z, c = critical(n, w)
        r = max(map(abs, c))
        t += 1
        high = max(high, r)
        low = min(low, r**n)
        ss = min(ss, sum(abs(x) ** 2 for x in c))
        reach = max(reach, max(min(abs(a - b) for b in c) for a in z))
    print(n, t, high, low, ss, reach)

    arc = critical(n, list(range(n)))[1]
    assert abs(high - max(map(abs, arc))) < 1.0e-6 and low > 0.5 - 1.0e-6
    if n >= 5:
        z, c = critical(n, gapword(n))
        assert abs(reach - max(min(abs(a - b) for b in c) for a in z)) < 1.0e-6
    if n % 2 == 0 and n >= 12:
        assert abs(ss - n / 2 * 2 ** (-2 / n)) < 1.0e-6


def gapword(n):
    return [0] + list(range(1, 2 * n - 4, 2)) + [2 * n - 4]


def pair(n):
    return [j for j in range(2 * n) if j % 4 < 2]


def one(n):
    return [1] + list(range(2, 2 * n, 2))


def moment(n, w):
    return sum(abs(x) ** 2 for x in critical(n, w)[1])


def sketch(n, w, mark=False):
    z, c = critical(n, w)
    # Draw each critical location once, including at a repeated zero.
    points = z + list(dict.fromkeys(c))
    colors = [0] * n + [1] * (len(points) - n)
    edges = []
    if mark:
        i = max(range(n), key=lambda j: min(abs(z[j] - a) for a in c))
        colors[i] = 2
        k = min(range(n, len(points)), key=lambda j: abs(z[i] - points[j]))
        edges = [[i, k, 3]]
    return ["graph", [[round(x.real, 7), round(x.imag, 7)] for x in points], edges, [], colors]


def examples():
    return {
        369: [
            (
                "The first arc",
                sketch(3, [0, 1, 2]),
                "Three teal roots and two gold critical points of squared radius 2/3.",
            ),
            (
                "Alternate vertices",
                sketch(3, [0, 2, 4]),
                "Both critical points coincide at the center.",
            ),
        ],
        370: [
            (
                "Two opposite pairs",
                sketch(4, pair(4)),
                "The central point and two outer points are critical.",
            ),
            (
                "Two squares",
                sketch(8, pair(8)),
                "Three critical points coincide at zero. Four others share one radius.",
            ),
        ],
        371: [
            (
                "Move one root",
                sketch(8, one(8)),
                "At eight roots a single displacement gives a sum near 3.119.",
            ),
            (
                "A crossover",
                [
                    "bars",
                    [moment(k, w(k)) for k in (10, 12) for w in (one, pair)],
                    ["10 A", "10 B", "12 A", "12 B"],
                    [0, 3],
                ],
                "A moves one root. B uses two regular groups. The lower value changes sides.",
            ),
        ],
        372: [
            (
                "A wide gap",
                sketch(8, gapword(8)),
                "The roots bounding the gap of four grid steps each have a close critical point.",
            ),
            (
                "Farthest nearest",
                sketch(8, gapword(8), True),
                "A red root opposite the gap lies about 0.512 from its nearest gold point.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    big = parser.parse_args().large
    print("n, irregular orbits, maximum radius, minimum nth power, minimum moment, maximum reach")
    for n in range(3, 13 if big else 9):
        study(n)
    for n in range(4, 15, 2):
        print(n, "one root vs pairs", moment(n, one(n)), moment(n, pair(n)))
