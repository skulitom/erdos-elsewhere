"""EE-313–316. Add --large to check circular decks and optimal schedules
through nine cards, output counts through ten and paired swaps through sixty.
"""
import argparse
from itertools import permutations
from functools import cache
from collections import Counter


def stack(v):
    st = []
    a = []
    for x in v:
        while st and st[-1] < x:
            a.append(st.pop())
        st.append(x)
    return tuple(a + st[::-1])


def rev(v):
    return tuple(len(v) - 1 - i for i in v[::-1])


def right(v):
    return rev(stack(rev(v)))


@cache
def depth(v):
    if v == tuple(range(len(v))):
        return 0
    return 1 + depth(stack(v))


@cache
def both(v):
    if v == tuple(range(len(v))):
        return 0
    return 1 + min(both(stack(v)), both(right(v)))


def rots(v):
    return [v[i:] + v[:i] for i in range(len(v))]


def delays(n):
    ordered = tuple(range(n))
    t = w = 0
    for p in permutations(ordered[1:]):
        v = (0,) + p
        xs = rots(v)
        t = max(t, min(map(depth, xs)))
        w = max(w, max(map(both, xs)))
    print("313/314", n, t, w)
    depth.cache_clear()
    both.cache_clear()


def output_counts(n):
    f = Counter(stack(v) for v in permutations(range(n)))
    if n >= 6:
        a = n // 3 - 1
        b = n - (n + 1) // 3 - 1
        v = list(range(n))
        for i in (a, b):
            v[i], v[i + 1] = v[i + 1], v[i]
        v = tuple(v)
        winners = max(
            x * f[rev(p)] for p, x in f.items() if sum(a > b for a, b in zip(p, p[1:])) == 2
        )
        assert winners == f[v] * f[rev(v)]
        print("315", v, f[v], f[rev(v)], winners)
    u = sum(x * x for x in f.values())
    z = sum(x * f[rev(p)] for p, x in f.items())
    print("316", n, u, z, round(z / u, 6))
    return z / u


# t contains zero-based left positions of disjoint swaps.
@cache
def F(n, t):
    if n == 0:
        return 1
    if n - 2 in t:
        return 0
    a = 0
    for k in range(n):
        u = tuple(i for i in t if i < k - 1)
        v = tuple(i - k for i in t if i >= k)
        a += F(k, u) * F(n - 1 - k, v)
    return a


def best(n):
    a = [
        (F(n, (i, j)) * F(n, (n - 2 - j, n - 2 - i)), i, j)
        for i in range(1, n - 4)
        for j in range(i + 2, n - 2)
    ]
    w = max(a)[0]
    pairs = [(i, j) for v, i, j in a if v == w]
    assert (n // 3 - 1, n - (n + 1) // 3 - 1) in pairs
    print("315 restricted", n, pairs)


def ribbon(v):
    return "".join(map(str, v))


def examples():
    v = (0, 4, 5, 1, 6, 2, 7, 3)
    times = list(map(depth, rots(v)))
    q = (8, 1, 6, 5, 4, 3, 2, 7, 0)
    w = stack(q)
    return {
        313: [
            (
                "Cut at the top",
                ["circle", list(ribbon(v)), [[i, (i + 1) % 8, 0] for i in range(8)], [1] + [0] * 7],
                "Cut before any card and read clockwise, then keep that linear order for sorting.",
            ),
            (
                "Eight starting cards",
                [
                    "bars",
                    times,
                    list(ribbon(v)),
                    [i for i, x in enumerate(times) if x == min(times)],
                ],
                "The best cuts still need four passes.",
            ),
        ],
        314: [
            (
                "Use both directions",
                ["ribbon", [ribbon(z) for z in (q, w, right(w))]],
                "An ordinary pass followed by its mirror sorts this deck.",
            ),
            (
                "A harder deck",
                ["ribbon", ["4503612", "4035126", "0341256", "0312456", "0123456"]],
                "Four ordinary passes suffice. No schedule of three works.",
            ),
        ],
        315: [
            (
                "Two descents",
                ["ribbon", ["01234567", "02135467", "01324657"]],
                "Two placements of the swaps tie for eight cards.",
            ),
            (
                "Preimage counts",
                ["bars", [52, 24, 24, 52], ["S", "T", "S", "T"], [1, 3]],
                "The decks trade ordinary and mirror counts. Each product is 1248.",
            ),
        ],
        316: [
            (
                "At three cards",
                ["bars", [26, 25], ["same", "mixed"]],
                "One ordered pair is lost by changing the second operation.",
            ),
            (
                "Relative frequency",
                [
                    "bars",
                    [20480 / 29064, 248458 / 411172, 3352588 / 6573624, 50076127 / 117448188],
                    list("6789"),
                ],
                "Agreement with opposite directions divided by agreement with the same direction.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    large = parser.parse_args().large
    for n in range(3, 10 if large else 8):
        delays(n)
    q = (8, 1, 6, 5, 4, 3, 2, 7, 0)
    assert depth(q) == depth(rev(q)) == 7 and both(q) == 2
    ratios = [output_counts(n) for n in range(3, 11 if large else 9)]
    assert all(b < a for a, b in zip(ratios, ratios[1:]))
    for n in list(range(6, 21)) + [24, 30, 40, 50, 60] if large else range(6, 13):
        best(n)
