"""EE-289–292. Run with --large for the full finite searches."""
import argparse
from itertools import combinations, combinations_with_replacement, product
from math import sqrt, sin, pi
from fractions import Fraction


def det(u, v):
    return u[0] * v[1] - u[1] * v[0]


def norm2(x):
    return sum(i * i for i in x)


def planar(n):
    pts = [(x, y) for x in range(3) for y in range(-2, 3) if x > 0 or y > 0]
    best = Fraction(0)
    witness = None
    areas = {
        (a, b, c): abs(det(a, b)) + abs(det(a, c)) + abs(det(b, c))
        for a, b, c in combinations_with_replacement(pts, 3)
    }
    for v in combinations_with_replacement(pts, n):
        cost = sum(map(norm2, v))
        for tri in combinations(v, 3):
            if n * areas[tri] * best.denominator <= best.numerator * cost:
                break
        else:
            best = Fraction(n * min(areas[t] for t in combinations(v, 3)), cost)
            witness = v
    return best, witness


def groups(m, total):
    for i in range(1, m + 1):
        for j in range(i, m + 1):
            k = total - i - j
            if j <= k <= m:
                yield i, j, k


def weights(i, j, k):
    # Half-chord lengths in the double-angle picture. The weighted
    # radii close a triangle with sides i,j,k, possibly degenerate.
    return [
        sqrt(((x + y) ** 2 - z * z) / (4 * x * y)) for x, y, z in [(i, j, k), (j, k, i), (k, i, j)]
    ]


def odd(m):
    def area(i, j, k):
        a, b, c = weights(i, j, k)
        return a * i * j + b * j * k + c * k * i

    return min((area(*g), g) for g in groups(m, 2 * m + 1))


def split(m, i, j, k):
    a, b, c = weights(i, j, k)

    def area(p, q, r):
        return a * p * q + b * q * r + c * r * p

    return max(
        min(area(p, q, m - p - q), area(i - p, j - q, k + p + q - m)) / area(i, j, k)
        for p, q in product(range(i + 1), range(j + 1))
        if 0 <= m - p - q <= k
    )


def half(m):
    return min((split(m, *g), g) for g in groups(m, 2 * m))


rows = [
    [61211, -77322, 16566],
    [3077, -1665, 99939],
    [84738, 10580, 52034],
    [-86266, -48526, 14263],
    [-6575, -85233, 51885],
    [-26141, 84030, 47494],
    [-63273, 26114, 72901],
]


def volume2(a, b, c):
    d = a[0] * det(b[1:], c[1:]) - b[0] * det(a[1:], c[1:]) + c[0] * det(a[1:], b[1:])
    return Fraction(d * d, norm2(a) * norm2(b) * norm2(c))


def volumes():
    return sorted(
        (volume2(rows[i], rows[j], rows[k]), (i + 1, j + 1, k + 1))
        for i, j, k in combinations(range(len(rows)), 3)
    )


def polygon(rays):
    # Follow three generators and then their negatives in cyclic order.
    path = [[0, 0]]
    for scale in (1, -1):
        for x, y in rays:
            path.append([path[-1][0] + x * scale, path[-1][1] + y * scale])
    return ["graph", path[:-1], [[i, (i + 1) % 6, i % 3] for i in range(6)], [], [3] * 6]


def examples():
    def triangle(m):
        h = -1 / (2 * m)
        y = sqrt(1 - h * h)
        return [
            "graph",
            [[0, 0], [1, 0], [h, y], [h, -y]],
            [[0, i, 0] for i in (1, 2, 3)],
            ["", "1", str(m), str(m)],
            [3, 1, 0, 0],
        ]

    v = volumes()
    return {
        289: [
            (
                "A regular choice",
                polygon([(1, 0), (sqrt(0.5), sqrt(0.5)), (0, 1)]),
                "Add three unit segments at angles 0°, 45° and 90°. The resulting hexagon has area 1 + √2.",
            ),
            (
                "A close integer choice",
                polygon([(-1, 2), (1, 2), (2, -1)]),
                "Three length-√5 segments generate area 12. After scaling to unit length that gives 12/5.",
            ),
        ],
        290: [
            (
                "Five doubled directions",
                triangle(2),
                "Labels count copies. The two doubled points on the left each have first coordinate −1/4.",
            ),
            (
                "Eleven doubled directions",
                triangle(5),
                "The small group stays at one. The other two move toward opposite ends of a diameter.",
            ),
        ],
        291: [
            (
                "Two perpendicular groups",
                ["ribbon", ["XXXYYY"]],
                "With six generators there are nine pairs of different directions. Each contributes one to the area.",
            ),
            (
                "A fair division",
                ["ribbon", ["XXY", "XYY"]],
                "Each side retains two units of area. Five units came from pairs across the split.",
            ),
        ],
        292: [
            (
                "The thirty-five volumes",
                ["plot", [[sqrt(q) for q, _ in v]], ["increasing order"]],
                "The first nine triples cluster at the bottom, below 0.303.",
            ),
            (
                "The first five, magnified",
                [
                    "bars",
                    [1e6 * (sqrt(q) - 0.30201) for q, _ in v[:5]],
                    ["".join(map(str, t)) for _, t in v[:5]],
                ],
                "Height is the excess over 0.30201 in millionths. Label 237 means rows 2, 3 and 7.",
            ),
        ],
    }


def run(large):
    for n in range(4, 9 if large else 7):
        best, witness = planar(n)
        assert (
            best
            == [
                Fraction(12, 5),
                Fraction(20, 11),
                Fraction(12, 7),
                Fraction(28, 19),
                Fraction(4, 3),
            ][n - 4]
        )
        print("EE-289", n, best, witness, "regular", 2 * sin(pi / n) + sin(2 * pi / n))
    for m in range(1, 101 if large else 19):
        v, g = odd(m)
        assert g == (1, m, m)
        assert abs(v - m / 2 * sqrt(4 * m * m - 1) - sqrt(m * (2 * m + 1))) < 1e-9
    print("EE-290 triples of multiplicities through", m)
    for m in range(2, 25 if large else 11):
        r, g = half(m)
        assert r >= (m + 1 - sqrt(2)) / (4 * m)
        print("EE-291", m, r, g)
    for m in [20, 100, 300, 1000, 3000] if large else [20, 100]:
        print("EE-291 loss scaled by m", m, m * (1 - 4 * split(m, 3, m - 2, m - 1)))
    v = volumes()
    assert len(v) == 35 and v[0][1] == (2, 3, 7)
    assert v[0][0] > Fraction(30201, 100000) ** 2
    assert v[8][0] < Fraction(303, 1000) ** 2 < v[9][0]
    print("EE-292 exact squared minimum", v[0], "minimum", sqrt(v[0][0]))


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--large", action="store_true")
    run(parser.parse_args().large)
