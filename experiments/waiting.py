"""EE-321–324. Add --large for the full finite searches in the notes.
All sums count the equally likely sign histories with multiplicity.
"""
import argparse
from itertools import product
from itertools import combinations_with_replacement
from functools import cache


def branch(p, x):
    w = [0] * (len(p) + x)
    for i, t in enumerate(p):
        w[i + x] += t
        w[max(0, i - x)] += t
    return w


def cost(v):
    z = [1]
    s = 0
    for x in v:
        z = branch(z, x)
        t = sum(i * b for i, b in enumerate(z))
        s = 2 * s + t
    return s, t, z[0], sum(i * i * b for i, b in enumerate(z))


@cache
def adapt(v, h, final=False):
    if not v:
        return 0
    return min(
        (
            adapt(v[:i] + v[i + 1 :], h + x, final)
            + adapt(v[:i] + v[i + 1 :], max(h - x, 0), final)
            + (((h + x + max(h - x, 0)) << (len(v) - 1)) if not final or len(v) == 1 else 0)
        )
        for i, x in enumerate(v)
    )


def fixed(a, v):
    if not a:
        return (sum(t * i for i, t in enumerate(v)), ())
    return min(
        (c, (x,) + l) for i, x in enumerate(a) for c, l in [fixed(a[:i] + a[i + 1 :], branch(v, x))]
    )


# For an empty finish count surviving paths backwards, flipping all signs.
def bestz(n):
    def visit(a, t):
        if not a:
            return sum(t), ()
        b = (-1, ())
        for i, x in enumerate(a):
            u = [0] * (len(t) + x)
            for j, d in enumerate(t):
                u[j + x] += d
                if j >= x:
                    u[j - x] += d
            if (sum(u) << (len(a) - 1)) <= b[0]:
                continue
            k, v = visit(a[:i] + a[i + 1 :], u)
            if k > b[0]:
                b = (k, v + (x,))
        return b

    return visit(tuple(range(1, n + 1)), [1])


def total_check(big):
    count = 0
    for n in range(1, 10 if big else 7):
        for v in combinations_with_replacement(range(1, 8), n):
            assert cost(v)[0] == adapt(v, 0)
            count += 1
    print("321 multisets", count)
    adapt.cache_clear()
    for n in range(1, 15 if big else 9):
        v = tuple(range(1, n + 1))
        a = adapt(v, 0)
        assert a == cost(v)[0]
        print("321", n, a)
        adapt.cache_clear()


def squares(big):
    worst = (0, ())
    for n in range(1, 8 if big else 6):
        best = {}
        for v in product(range(1, 6), repeat=n):
            u = tuple(sorted(v, reverse=True))
            val = cost(v)[3]
            best[u] = min(val, best.get(u, val))
        for u, z in best.items():
            gap = cost(u)[3] - z
            assert gap <= 2**n * u[0] ** 2
            worst = max(worst, (gap / 2**n, u))
    print("323 largest absolute loss on the grid", worst)
    for v in [(5, 3, 3, 2, 2), (5, 3, 2, 3, 2)]:
        print(v, cost(v))


def examples():
    a, b = cost((5, 3, 3, 2, 2))[2], cost((5, 3, 2, 3, 2))[2]
    return {
        321: [
            (
                "Same four spreads",
                ["ribbon", ["1234", "2134", "4321"]],
                "Each appointment can take its spread more or less than the slot length.",
            ),
            (
                "Total workload",
                ["bars", [114, 121, 178], ["1234", "2134", "4321"]],
                "Sums over sixteen equally likely histories.",
            ),
        ],
        322: [
            (
                "Observe type 5",
                ["ribbon", ["5 12346", "5 41236"]],
                "Use the top continuation after a delay and the bottom one after a reset.",
            ),
            (
                "Savings in terminal sums",
                ["bars", [1, 6, 20, 57], list("6789")],
                "The adaptive advantage summed over all histories at each size.",
            ),
        ],
        323: [
            ("Move one job", ["ribbon", ["53322", "53232"]], "Both orders have final mean 139/32."),
            (
                "Squared workloads",
                ["bars", [1083, 1081], ["53322", "53232"]],
                "The order with "
                + str(b)
                + " empty finishes beats the one with "
                + str(a)
                + " by two in the sum of squares.",
            ),
        ],
        324: [
            (
                "Change the order",
                ["ribbon", ["123456", "145326"]],
                "The second schedule clears on 24 sign words, one more than the first.",
            ),
            (
                "Fraction of the optimum",
                [
                    "bars",
                    [23 / 24, 42 / 47, 84 / 87, 156 / 167, 301 / 317],
                    ["6", "7", "8", "9", "10"],
                ],
                "The relative performance of increasing order is uneven on small cases.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    big = parser.parse_args().large
    total_check(big)
    for n in range(4, 10 if big else 8):
        v = tuple(range(1, n + 1))
        print("322", n, fixed(v, [1]), adapt(v, 0, True))
    squares(big)
    for n in range(5, 11 if big else 8):
        v = tuple(range(1, n + 1))
        k, w = bestz(n)
        assert cost(w)[2] == k
        print("324", n, cost(v)[2], k, w)
