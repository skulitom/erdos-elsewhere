"""Equal-area guillotine cuts, EE-137 through EE-140. Exact rational costs and sizes."""
import sys
from fractions import Fraction as F
from functools import cache


@cache
def packs(r, q):
    # q = squared side, area r
    t = F(r * r, q)
    if min(q, t) < F(1, 2):
        return ()
    if r == 1:
        return (frozenset([max(q, t)]),)
    if q > t:
        return packs(r, t)
    vals = set()
    for k in range(1, r // 2 + 1):
        for side in set([q, t]):
            for L in packs(k, side):
                for R in packs(r - k, side):
                    vals.add(L | R)
    out = []
    for x in sorted(vals, key=lambda S: (-len(S), sorted(S))):
        if not any(x <= z for z in out):
            out.append(x)
    return tuple(out)


@cache
def fee(n, a=F(1)):
    if n == 1:
        return F(0)
    return min(
        x + (k * fee(k, n * x / k) + (n - k) * fee(n - k, n * x / (n - k))) / n
        for k in range(1, n // 2 + 1)
        for x in (a, 1 / a)
    )


from math import isqrt


def row_plan(n):
    m = isqrt(n)
    sizes = [x for x in range(1, 2 * m + 1) if n <= 2 * x * x and x * x <= 2 * n]
    for h in range(1, m * (m + 1) + 1):
        allowed = [x for x in sizes if not h % x]
        if not allowed:
            continue
        s = 1
        for x in allowed:
            t = x
            while t <= n:
                s |= s << t
                t *= 2
        if (s >> n) & 1:
            return h, allowed


@cache
def travel(n, w, h):
    if n == 1:
        return F(0)
    return min(
        x + max(travel(k, x, y * k / n), travel(n - k, x, y * (n - k) / n))
        for k in range(1, n // 2 + 1)
        for x, y in [(w, h), (h, w)]
    )


def rows(sizes):
    out = []
    n = sum(sizes)
    y = 0
    for i, r in enumerate(sizes):
        out.extend([x / r, y, 1 / r, r / n, i % 5] for x in range(r))
        y += r / n
    return ["mosaic", out]


def best(n, quadratic):
    def price(k, w, h):
        return w * h * fee(k, w / h) if quadratic else travel(k, w, h)

    def layout(k, x, y, w, h):
        if k == 1:
            return [[float(z) for z in [x, y, w, h]] + [0]]
        for i in range(1, k // 2 + 1):
            for vert in (True, False):
                a, b = (w * i / k, h) if vert else (w, h * i / k)
                u, v = (w - a, h) if vert else (w, h - b)
                A, B = price(i, a, b), price(k - i, u, v)
                cut = h if vert else w
                if price(k, w, h) == (cut**2 + A + B if quadratic else cut + max(A, B)):
                    return layout(i, x, y, a, b) + layout(
                        k - i, x + a if vert else x, y if vert else y + b, u, v
                    )
        raise AssertionError("no attaining split")

    result = layout(n, F(0), F(0), F(1), F(1))
    for i, r in enumerate(result):
        r[-1] = i % 5
    return ["mosaic", result]


def examples():
    two = rows([2, 3])
    for q in two[1]:
        q[-1] = int(q[1] > 0)
    return {
        137: [
            (
                "Five tiles",
                two,
                "The two teal rectangles have aspect ratio 5/4 and the three yellow ones have ratio 9/5. All have area one fifth.",
            ),
            (
                "Shape counts",
                [
                    "bars",
                    [len(packs(n, F(n))[0]) for n in range(4, 15)],
                    list(map(str, range(4, 15))),
                ],
                "Largest numbers of distinct shapes for four through fourteen tiles when no tile is more than twice as long as it is wide.",
            ),
        ],
        138: [
            (
                "Halve three times",
                rows([4, 4]),
                "Cut horizontally through the center, bisect each row and then bisect each square vertically. The squared costs add to 2.5.",
            ),
            (
                "Optimal for eight",
                best(8, True),
                "This layout attains 34063/14400. The colors separate the individual pieces.",
            ),
        ],
        139: [
            (
                "Ruler in twelfths",
                rows([3, 3, 4]),
                "For ten tiles the widths one third and one fourth can both be measured in twelfths.",
            ),
            (
                "Minimum denominator",
                ["bars", [row_plan(n)[0] for n in range(4, 19)], list(map(str, range(4, 19)))],
                "As tile count rises from four to eighteen, a convenient divisor can make the shortest ruler suddenly smaller.",
            ),
        ],
        140: [
            (
                "Eight tiles",
                best(8, False),
                "Every path down this cut tree costs at most two units of length.",
            ),
            (
                "One more tile",
                best(9, False),
                "With nine tiles the best possible worst bill rises to 113/45. The objective charges every tile for each cut it inherits.",
            ),
        ],
    }


if __name__ == "__main__":
    large = "--large" in sys.argv
    for n in range(4, 25 if large else 16):
        v = len(packs(n, F(n))[0])
        print("EE-137, pieces and shapes", n, v)
        if n in (5, 10, 24):
            assert v == {5: 2, 10: 4, 24: 8}[n]
    assert fee(8) == F(34063, 14400)
    for n in range(2, 11):
        print("EE-138", n, fee(n))
    assert row_plan(1009) == (210, [30, 35, 42])
    assert max(row_plan(n)[0] for n in range(4, 512)) == 168
    print("EE-139, minimum at 1009", row_plan(1009))
    for n, ans in [
        (4, F(3, 2)),
        (5, F(11, 5)),
        (8, F(2)),
        (9, F(113, 45)),
        (16, F(9, 4)),
        (17, F(2081, 765)),
    ]:
        assert travel(n, F(1), F(1)) == ans
        print("EE-140", n, ans)
    examples()
