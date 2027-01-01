"""EE-088 to EE-091. All coordinates are stored in fifths. Squared costs are integers."""
from itertools import combinations_with_replacement, permutations, combinations
from functools import cache
from fractions import Fraction


def sq(x, y):
    return x * x + y * y


GRID = tuple(
    (x, y)
    for x in range(-5, 6)
    for y in range(-5, 6)
    if 0 < sq(x, y) <= 25 and abs(x) in (0, 3, 4, 5) and abs(y) in (0, 3, 4, 5)
)


def samples(n):
    for a in combinations_with_replacement(GRID, n):
        if all(sum(t) == 0 for t in zip(*a)):
            yield a


def diameter(V):
    def width(w):
        x = y = 0
        seen = [(0, 0)]
        m = 0
        for a, b in w:
            x += a
            y += b
            m = max(m, max(sq(x - i, y - j) for i, j in seen))
            seen.append((x, y))
        return m

    # Rotate the closed loop to fix its first vector.
    return min(width((V[0],) + q) for q in set(permutations(V[1:])))


def ordering(V):
    # Cost to finish after a given multiset of remaining steps.
    @cache
    def dp(w):
        if not w:
            return 0, 0
        c = sq(*map(sum, zip(*w)))
        cands = [dp(w[:i] + w[i + 1 :]) for i in range(len(w)) if i == 0 or w[i] != w[i - 1]]
        return max(c, min(t[0] for t in cands)), c + min(t[1] for t in cands)

    r = dp(V)
    return max(dp(V[:i] + V[i + 1 :])[0] for i in range(len(V))), r[1]


@cache
def alternate(red, blue):
    if not red:
        return 0
    c = sq(*map(sum, zip(*(red + blue))))
    nxt = min(
        alternate(blue, red[:i] + red[i + 1 :])
        for i in range(len(red))
        if i == 0 or red[i] != red[i - 1]
    )
    return max(c, nxt)


def check(n):
    family = list(samples(n))
    rows = [(diameter(v), *ordering(v)) for v in family]
    maxd, maxr, maxe = map(max, zip(*rows))
    assert maxd <= 100 and maxr <= 50 and 3 * maxe <= 50 * n
    print(
        n,
        len(rows),
        "walks. Largest optimal squared diameter, forced squared radius, mean energy",
        Fraction(maxd, 25),
        Fraction(maxr, 25),
        Fraction(maxe, 25 * n),
    )
    if n % 2 == 0:
        colors = {
            (tuple(v[i] for i in t), tuple(v[i] for i in range(n) if i not in t))
            for v in family
            for t in combinations(range(n), n // 2)
        }
        peak = max(alternate(*c) for c in colors)
        assert peak <= 50
        if n == 6:
            assert len(colors) == 20588
        print(len(colors), "colorings. Largest optimal squared radius", Fraction(peak, 25))
        alternate.cache_clear()
    return len(rows)


def launch(m):
    # After the upward arrow, alternate signs. Horizontal displacement is a
    # single copy of sqrt(1-t^2) or zero, so all squared costs are rational.
    t = Fraction(1, 2 * m)
    return [(1 - i * t) ** 2 + (i % 2) * (1 - t * t) for i in range(2 * m + 1)]


def line(k):
    return [(i * (k + 1) % (2 * k + 1)) for i in range(2 * k + 2)]


def examples():
    return {
        88: [
            (
                "One line",
                ["plot", [[x / 5 for x in line(4)]], ["Position"]],
                "Four unit steps and five of length 4/5 in the opposite direction. The range is 8/5.",
            ),
            (
                "Longer lists",
                ["bars", [2 * k / (k + 1) for k in [2, 4, 8, 16, 32]], ["2", "4", "8", "16", "32"]],
                "The smallest possible diameter approaches two as k grows.",
            ),
        ],
        89: [
            (
                "Up first",
                ["plot", [[float(x) for x in launch(5)]], ["Squared distance"]],
                "For five pairs, the second step forces squared distance 1.8.",
            ),
            (
                "More pairs",
                ["bars", [2 - 1 / m for m in (1, 2, 4, 8, 16)], ["1", "2", "4", "8", "16"]],
                "The forced squared distance approaches two.",
            ),
        ],
        90: [
            (
                "Opposites",
                ["bars", [1, 0, 1, 0], ["1", "2", "3", "4"]],
                "Four unit arrows in opposite pairs. The average squared distance is one half.",
            ),
            (
                "Triangle",
                ["bars", [1, 1, 0], ["1", "2", "3"]],
                "Every ordering of the three sides gives mean squared distance two thirds.",
            ),
        ],
        91: [
            (
                "Alternate",
                [
                    "graph",
                    [[0, 0], [1, 0], [1, 1], [0, 1]],
                    [[0, 1, 2], [1, 2, 0], [2, 3, 2], [3, 0, 0]],
                    ["0", "1", "2", "3"],
                ],
                "The horizontal red and vertical teal arrows alternate. Point 2 is at distance √2.",
            ),
            (
                "Ignore color",
                ["bars", [1, 0, 1, 0], ["R", "R", "B", "B"]],
                "Squared distances if the alternating rule is dropped and each opposite pair goes together.",
            ),
        ],
    }


if __name__ == "__main__":
    assert len(GRID) == 24
    assert sum(check(n) for n in range(2, 7)) == 1738
    for k in range(1, 101):
        walk = line(k)
        assert set(walk) == set(range(2 * k + 1)) and walk[0] == walk[-1]
        assert set(y - x for x, y in zip(walk, walk[1:])) == {k + 1, -k}
        assert max(launch(k)) == 2 - Fraction(1, k)
    print("Checked line and forced-launch families through 100")
