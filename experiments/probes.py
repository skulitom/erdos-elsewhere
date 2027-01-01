"""EE-349 to EE-352. Exact evaluation on fair alternating binary trees. Use --large through 16 leaves."""
import argparse
from functools import cache
from fractions import Fraction as F

# The empty tuple is a fresh bit on every use. A gate label 0 means AND and 1 means OR.
X = ()
ZERO = (-1,)
ONE = (2,)


def node(g, x, y):
    if x in (ZERO, ONE):
        if g == 0:
            return ZERO if x == ZERO else y
        return ONE if x == ONE else y
    if y in (ZERO, ONE):
        return node(g, y, x)
    return g, min(x, y), max(x, y)


@cache
def build(n, g=0):
    if n == 1:
        return [X]
    return list(
        {
            node(g, x, y)
            for i in range(1, n // 2 + 1)
            for x in build(i, 1 - g)
            for y in build(n - i, 1 - g)
        }
    )


def query(t):
    if t == X:
        return [(ZERO, ONE)]
    g, a, b = t
    return [(node(g, u, y), node(g, v, y)) for x, y in [(a, b), (b, a)] for u, v in query(x)]


@cache
def info(t):
    """Truth probability, optimum, depth-first cost, leaf count and one optimal index."""
    if t == ZERO:
        return (0, 0, 0, 0, 0)
    if t == ONE:
        return (1, 0, 0, 0, 0)
    if t == X:
        return (F(1, 2), 1, 1, 1, 0)
    g, a, b = t
    p, c, h, n, _ = info(a)
    q, d, k, m, _ = info(b)
    ans = min((info(u)[1] + info(v)[1], i) for i, (u, v) in enumerate(query(t)))
    r = 1 - (1 - p) * (1 - q) if g else p * q
    return (
        r,
        1 + F(ans[0]) / 2,
        min(h + (1 - p if g else p) * k, k + (1 - q if g else q) * h),
        n + m,
        ans[1],
    )


def pp(t):
    if t == X:
        return "x"
    if t in (ZERO, ONE):
        return str(int(t == ONE))
    g, a, b = t
    return "(" + pp(a) + ("+" if g else "*") + pp(b) + ")"


def table(t):
    rows = []
    for u, v in query(t):
        rows.append((info(v)[0] - info(u)[0], 1 + F(info(u)[1] + info(v)[1]) / 2))
    return rows


def ratio(t):
    data = table(t)
    return F(max(a for a, b in data if b == info(t)[1])) / max(a for a, b in data)


def report(n):
    # Complementing the entire tree exchanges its gate types and preserves costs.
    trees = build(n)
    group = {}
    for t in trees:
        p, c, d, m, _ = info(t)
        assert c <= d and c**10 <= n**7 and m == n
        group.setdefault(p, []).append((c, t))
    w = max(trees, key=lambda t: info(t)[2] / info(t)[1])
    u = max(trees, key=lambda t: info(t)[1])
    r, x, y = max((max(z)[0] / min(z)[0], max(z)[1], min(z)[1]) for z in group.values())
    f = min(trees, key=ratio)
    a, b, c, _, j = info(w)
    print("n", n, "shapes", len(trees), "depth ratio", c / b, pp(w), "first", j + 1)
    print("maximum A", info(u)[1], pp(u))
    print("twins", r, pp(x), pp(y), "truth", info(y)[0], "pivotal", ratio(f), pp(f))
    if n == 7 or n == 8:
        print("influences and costs", table(w if n == 7 else f))


def examples():
    return {
        349: [
            (
                "Two answers",
                ["bars", [15 / 8, 93 / 32], ["zero", "one"]],
                "Remaining costs after querying the single factor in the second product.",
            ),
            (
                "Mean probes",
                ["bars", [223 / 64, 217 / 64], ["depth", "free"], [1]],
                "Switching branches saves 6/64 of a probe in expectation.",
            ),
        ],
        350: [
            (
                "Balanced trees",
                ["bars", [1, 1.5, 21 / 8, 483 / 128, 223629 / 32768], ["1", "2", "4", "8", "16"]],
                "Depth-first costs for alternating levels, starting with OR above the bits.",
            ),
            (
                "Eight leaves",
                ["bars", [483 / 128, 507 / 128], ["even", "uneven"]],
                "The uneven split costs more even with unrestricted querying.",
            ),
        ],
        351: [
            (
                "Same success count",
                ["bars", [21, 21, 64], ["A", "B", "all"]],
                "Each formula is true in 21 of 64 assignments.",
            ),
            (
                "Unequal effort",
                ["bars", [105 / 32, 63 / 32], ["A", "B"], [1]],
                "The second formula can often stop after one probe.",
            ),
        ],
        352: [
            (
                "Pivotal cases",
                ["bars", [47, 47, 51, 15, 15, 27, 9, 9], list("12345678"), [2]],
                "Flipping leaf 3 changes the answer in 51 of 128 settings of the other bits.",
            ),
            (
                "Query costs",
                ["bars", [834, 834, 882, 1002, 1002, 978, 1042, 1042], list("12345678"), [0, 1]],
                "Total probes across 256 inputs for each forced first choice.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    big = parser.parse_args().large
    for n in range(2, 17 if big else 11):
        report(n)
