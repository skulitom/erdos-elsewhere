"""Cantor quantization without discretizing the distribution."""
from fractions import Fraction as Q
import argparse


def bins(n):
    """Compute twelve times the primitive on each orbit of doubling modulo n."""
    f = {0: Q(0), n: Q(6 * n)}

    def base(i):
        return 0 if 2 * i < n else n + 4 * (2 * i - n)

    for start in range(1, n):
        if start in f:
            continue
        i = start
        path = []
        index = {}
        while i not in f and i not in index:
            index[i] = len(path)
            path.append(i)
            i = 2 * i % n
        if i not in f:
            cycle = path[index[i] :]
            r = 0
            for j in cycle:
                r = 6 * r + base(j)
            f[i] = Q(6 * r, 6 ** len(cycle) - 1)
        for j in reversed(path):
            f[j] = base(j) + f[2 * j % n] / 6
    assert all(f[i] == base(i) + f[2 * i % n] / 6 for i in range(n))
    return [(f[i + 1] - f[i]) / 12 for i in range(n)]


def value(n):
    return Q(3 * n, 8) - sum(x * x for x in bins(n))


def penalty(n):
    err = Q(0)
    tail = Q(0)
    for x in bins(n):
        for j in range(22):
            if 1 < 3 * x < 2:
                err += (min(3 * x - 1, 2 - 3 * x) / 3 ** (j + 1)) ** 2
                break
            x = 3 * x - (2 if 3 * x >= 2 else 0)
        else:
            # The surviving interval has length 3^-22 and contains an endpoint.
            tail += Q(1, 9**22)
    v = value(n)
    return 1 + err / v, 1 + (err + tail) / v


def scaled(k, t):
    n = (2**k * t).__floor__()
    n -= 1 - n % 2
    return 3**k * (value(n) - Q(4, 119))


def cut_scores(d):
    cells = [(0, 1)]
    cost = [0]
    for j in range(1, d + 1):
        cuts = [2 * a + b for a, b in cells]
        q = 3**j

        def new(n):
            return 81 * cost[n % len(cost)] + sum(r * (q - r) for r in (n * b % q for b in cuts))

        cost = [new(i) for i in range(q)]
        cells = [c for a, b in cells for c in [(3 * a, 2 * a + b), (2 * a + b, 3 * b)]]
    return {n: x for n, x in enumerate(cost) if n % 3}


def bars(a, labels, h=()):
    return ["bars", [round(float(x), 5) for x in a], [str(x) for x in labels], list(h)]


def examples():
    ts = [1 + Q(i, 16) for i in range(17)]
    ns = [1, 3, 7, 15, 31, 63]
    return {
        413: [
            (
                "The central gap",
                bars([value(i) / i for i in range(1, 7)], range(1, 7), [1, 2]),
                "Unscaled error rises from two bins to three. The middle bin now spans a gap.",
            ),
            (
                "Odd bin counts",
                bars([value(i) for i in range(1, 12, 2)], range(1, 12, 2)),
                "After multiplying by the bin count, the odd costs still fall.",
            ),
        ],
        414: [
            (
                "The correction",
                [
                    "plot",
                    [[round(float(scaled(k, t)), 5) for t in ts] for k in [5, 7]],
                    ["k=5", "k=7"],
                ],
                "Sample t from 1 to 2. Subtract 4/119 before scaling by the power of three.",
            ),
            (
                "A single corner",
                ["plot", [[max(0, 0.5 * (0.5 - i / 16)) for i in range(17)]], ["pair"]],
                "A jump halfway along a bin interacts with its neighbor until the separation reaches half a bin.",
            ),
        ],
        415: [
            (
                "A forbidden center",
                bars([1 / 3, 0.5, 2 / 3], ["left", "mean", "right"], [1]),
                "With one bin either endpoint of the first gap is a closest allowed center.",
            ),
            (
                "Ratio by bin count",
                bars([penalty(n)[0] for n in ns] + [17 / 9], ns + ["lim"], [6]),
                "The candidate bound is 17/9. Each ratio uses a certified enclosure before rounding.",
            ),
        ],
        416: [
            (
                "Two levels of cuts",
                bars([1 / 9, 1 / 3, 5 / 9], ["1/9", "1/3", "5/9"], [1]),
                "The first cut is at one third. The next two are the outside bars.",
            ),
            (
                "Depth two",
                bars(list(cut_scores(2).values()), cut_scores(2), [1, 4]),
                "Multiply by 81 squared. The two cheapest residues are 2 and 7.",
            ),
        ],
    }


def main(large):
    assert [value(i) for i in [1, 2, 3]] == [Q(1, 8), Q(1, 36), Q(11, 200)]
    old = 1
    stop = 257 if large else 65
    for n in range(1, stop + 1, 2):
        val = value(n)
        assert Q(4, 119) < val < old
        old = val
        if n <= 9 or n in (17, 33, 65, 129, 257):
            lo, hi = penalty(n)
            assert hi < Q(17, 9) and hi - lo < Q(1, 10**15)
            print("bins", n, "scaled cost", float(val), "ratio", float(lo))
    print("strict odd descent through", stop)
    for k in range(3, 11 if large else 8):
        print(
            "octave",
            k,
            [round(float(scaled(k, t)), 8) for t in (Q(9, 8), Q(4, 3), Q(3, 2), Q(5, 3), Q(15, 8))],
        )
    for d in range(1, 9 if large else 7):
        q = 3**d
        c = cut_scores(d)
        a, b = min(c.values()), max(c.values())
        low = [n for n in c if c[n] == a]
        high = [n for n in c if c[n] == b]
        assert low == [n for n in c if 4 * n % q in (1, q - 1)]
        assert high == [n for n in c if 2 * n % q in (1, q - 1)]
        print("cuts", d, low, high, a, b)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    main(p.parse_args().large)
