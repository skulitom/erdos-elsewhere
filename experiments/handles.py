"""Polygon pairings, genus-preserving swaps, marked occurrences and exact discriminants."""
import argparse
from fractions import Fraction as F
from collections import Counter, deque
from itertools import combinations


def mates(k):
    a = [-1] * (2 * k)

    def gen(s):
        if not s:
            yield tuple(a)
            return
        x = s[0]
        for i in range(1, len(s)):
            y = s[i]
            a[x] = y
            a[y] = x
            yield from gen(s[1:i] + s[i + 1 :])

    return gen(list(range(2 * k)))


def genus(p):
    m = len(p)
    seen = 0
    t = 0
    for j in range(m):
        if seen >> j & 1:
            continue
        t += 1
        while not seen >> j & 1:
            seen |= 1 << j
            j = (p[j] + 1) % m
    return (m // 2 + 1 - t) // 2


def flip(p, i):
    j = (i + 1) % len(p)
    x = p[i]
    y = p[j]
    if x == j:
        return p
    a = list(p)
    a[i] = y
    a[y] = i
    a[j] = x
    a[x] = j
    return tuple(a)


def sizes(k, j):
    d, r = divmod(k, min(k, 2 * j + 1))
    return [d + 1] * r + [d] * (min(k, 2 * j + 1) - r)


def distance(p):
    return [min(y - x, len(p) + x - y) for x, y in enumerate(p) if x < y]


def letters(p):
    return "".join(chr(65 + min(i, p[i])) for i in range(len(p)))


def far(n, d):
    a = [-1] * (2 * n)

    def go(s):
        if not s:
            yield tuple(a)
            return
        i = s[0]
        for j in range(1, len(s)):
            x = s[j]
            if x - i >= d and x - i <= 2 * n - d:
                a[i] = x
                a[x] = i
                yield from go(s[1:j] + s[j + 1 :])

    return go(list(range(2 * n)))


from math import comb
from functools import lru_cache


@lru_cache(None)
def H(n, g):
    if n < 0 or g < 0:
        return 0
    if n == 0:
        return int(g == 0)
    return (
        2 * (2 * n - 1) * H(n - 1, g) + (2 * n - 1) * (n - 1) * (2 * n - 3) * H(n - 2, g - 1)
    ) // (n + 1)


def noAdj(n, g):
    return sum(
        (-1) ** t * (2 * n * comb(2 * n - t, t) // (2 * n - t)) * H(n - t, g) for t in range(n + 1)
    )


def mark(n, g):
    return (
        2
        * n
        * sum(
            (-1) ** t * (t + 1) * comb(2 * n - 4 - t + 1, t + 1) * H(n - 2 - t, g - 1)
            for t in range(n - 1)
        )
    )


def common(p):
    chords = [(x, y) for x, y in enumerate(p) if x < y]
    z = set(range(len(chords)))
    for u, (a, b) in enumerate(chords):
        for v, (c, d) in enumerate(chords):
            if a < c < b < d:
                z.intersection_update((u, v))
    return bool(z)


def trapped(n, G):
    one = {p for p in G if G[p] == 1}
    q = deque(p for p in one if any(G[flip(p, i)] == 0 for i in range(2 * n)))
    good = set(q)
    while q:
        p = q.popleft()
        for i in range(2 * n):
            z = flip(p, i)
            if z in one and z not in good:
                good.add(z)
                q.append(z)
    stars = {p for p in one if common(p)}
    local = {p for p in one if p in stars or any(flip(p, i) in stars for i in range(2 * n))}
    assert local == good
    return len(one), len(one - good)


def survey(n):
    G = {p: genus(p) for p in mates(n)}
    peak = Counter()
    c = Counter()
    d = Counter()
    for p, g in G.items():
        l = distance(p)
        peak[g] = max(peak[g], sum(l))
        if min(l) >= 2:
            c[g] += 1
            d[g] += l.count(2)
    for g in range(n // 2 + 1):
        assert peak[g] == n * n - sum(x * x // 2 for x in sizes(n, g))
        if n >= 3 and g:
            assert c[g] == noAdj(n, g) and d[g] == mark(n, g)
    print(
        "EE-265 to 267",
        n,
        "maximum spans",
        sorted(peak.items()),
        "genus one and trapped",
        trapped(n, G),
        "marks",
        sorted(d.items()),
    )


def row(n, d):
    c = Counter(genus(p) for p in far(n, d))
    assert c[0] == 0
    return [c[i] for i in range(1, n // 2 + 1)]


def disc(a, b, c, d):
    return (
        18 * a * b * c * d
        - 4 * a * c**3
        + b**2 * c**2
        - 4 * d * b**3
        - 27 * a**2 * d**2
    )


def draw(w):
    s = sorted(set(w))
    ids = [s.index(x) % 5 for x in w]
    return ["circle", list(w), [[w.index(x), w.rindex(x), s.index(x) % 5] for x in s], ids]


def examples():
    return {
        265: [
            (
                "All antipodal",
                draw("ABCDEABCDE"),
                "Five diameters have span 25 in total. The surface has genus two.",
            ),
            (
                "Spend one handle",
                draw("ABCDEBADCE"),
                "Reversing two pairs of letters in the second half gives total span 21 at genus one.",
            ),
        ],
        266: [
            (
                "An escape",
                draw("ABCABC"),
                "Switch the first two ends to make C part of every crossing.",
            ),
            ("After the switch", draw("BACABC"), "Now C can slide out of the other two chords."),
            (
                "A trap",
                draw("ABCDBADC"),
                "Each chord crosses two others. No swap starts a route to genus zero without a rise.",
            ),
        ],
        267: [
            (
                "Short and long",
                draw("ABACBC"),
                "Only three pairs are shown. A and C have span two and both cross B.",
            ),
            (
                "Scaled means",
                [
                    "bars",
                    [round(n * n * mark(n, 1) / noAdj(n, 1), 3) for n in range(3, 9)],
                    list("345678"),
                    [],
                ],
                "Genus one. Multiplying the mean by the square of the pair count suggests 12.",
            ),
        ],
        268: [
            (
                "Six pairs",
                ["bars", row(6, 3), list("123"), [1]],
                "Counts by genus after excluding spans one and two.",
            ),
            (
                "Seven pairs",
                ["bars", row(7, 3), list("123"), [2]],
                "The largest count has shifted to genus three.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    big = parser.parse_args().large
    for n in range(2, 8 if big else 7):
        survey(n)
    for g in range(1, 6):
        # Populate in small increments so recursion stays shallow.
        for n in range(1, 301):
            H(n, g - 1)
            H(n, g)
        v = []
        for n in [50, 100, 300]:
            m = F(n * n * mark(n, g), noAdj(n, g))
            v.append(round(float(n * (m / (12 * g * (3 * g - 2)) - 1)), 4))
        print("EE-267", g, "scaled discrepancies at 50, 100, 300", v)
    for n in range(3, 9 if big else 8):
        a = row(n, 3)
        if len(a) == 3:
            assert a[1] ** 2 > 4 * a[0] * a[2]
        if len(a) == 4:
            assert disc(*a) > 0
        print("EE-268", n, a)
    a = row(9, 6)
    assert a == [30, 972, 9689, 12868] and disc(*a) == -6306356099112
    print("EE-268 cutoff six", a, disc(*a))
