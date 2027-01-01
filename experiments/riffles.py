"""Catalan interleavings. Use --large for all rows through n=12 and more trials."""
import argparse
from math import comb
import random
from collections import Counter


def deals(n):
    def gen(a, b, z):
        if b == n:
            yield tuple(z)
            return
        if a < n:
            z.append(n + a)
            yield from gen(a + 1, b, z)
            z.pop()
        if b < a:
            z.append(b)
            yield from gen(a, b + 1, z)
            z.pop()

    return gen(0, 0, [])


def lengths(p):
    r = []
    seen = set()
    for i in range(len(p)):
        if i in seen:
            continue
        t = 0
        while i not in seen:
            seen.add(i)
            t += 1
            i = p[i]
        r.append(t)
    return tuple(r)


def word(p):
    return "".join("A" if i >= len(p) // 2 else "B" for i in p)


def random_deal(n, r):
    p = [1] * n + [-1] * (n + 1)
    r.shuffle(p)
    s = 0
    l = 0
    ix = -1
    for i, x in enumerate(p):
        s += x
        if s < l:
            l = s
            ix = i
    w = p[ix + 1 :] + p[:ix]
    a = n
    b = 0
    o = []
    for x in w:
        if x == 1:
            o.append(a)
            a += 1
        else:
            o.append(b)
            b += 1
    return o


def height(p):
    a = 0
    h = 0
    for x in p:
        a += 1 if x >= len(p) // 2 else -1
        h = max(h, a)
        assert a >= 0
    return h


def partitions(n, least=2):
    if not n:
        yield ()
    for k in range(least, n + 1):
        for t in partitions(n - k, k):
            yield (k,) + t


def picture(w):
    p = next(p for p in deals(len(w) // 2) if word(p) == w)
    colors = [-1] * len(p)
    c = 0
    for i in range(len(p)):
        if colors[i] >= 0:
            continue
        while colors[i] < 0:
            colors[i] = c
            i = p[i]
        c += 1
    return [
        "circle",
        [str(i + 1) for i in range(len(p))],
        [[i, x, colors[i]] for i, x in enumerate(p) if x > i or p[x] != i],
        colors,
    ]


def tail(n):
    d = Counter(len(lengths(p)) for p in deals(n))
    return ["bars", [d[n - j] for j in range(4)], list("0123"), [0, 1, 2]]


def examples():
    return {
        233: [
            (
                "AABABBAB",
                picture("AABABBAB"),
                "Follow the cycles by color. The two lengths are five and three.",
            ),
            (
                "AABBAABB",
                picture("AABBAABB"),
                "Trading two adjacent cards gives four and four at the same maximum lead.",
            ),
        ],
        234: [
            (
                "Six cards per packet",
                tail(6),
                "Read right to left in the cycle distribution, starting at deficit zero.",
            ),
            (
                "Seven per packet",
                tail(7),
                "The first three bars stay at 1, 2 and 10. The last rises from 30 to 38.",
            ),
        ],
        235: [
            (
                "The alternating word",
                picture("ABABAB"),
                "On six cards perfect alternation gives two separate tours.",
            ),
            (
                "A complete tour",
                picture("AABBAB"),
                "Now start at 1 and visit 4, 2, 5, 6 and 3 before returning.",
            ),
        ],
        236: [
            (
                "All paired",
                picture("AAABBB"),
                "A before B throughout gives three pairs. One line represents the two directions.",
            ),
            (
                "One pair",
                picture("AABABB"),
                "Swap the middle two cards to leave just the pair 2 and 5.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    big = parser.parse_args().large
    last = Counter()
    for n in range(1, 13 if big else 10):
        tally = Counter()
        pairs = Counter()
        got = set()
        for p in deals(n):
            v = lengths(p)
            assert min(v) >= 2 and sum(v) == 2 * n
            if n <= 10 and height(p) <= len(v) + 1:
                got.add(tuple(sorted(v)))
            tally[n - len(v)] += 1
            pairs[v.count(2)] += 1
        count = sum(tally.values())
        assert count == comb(2 * n, n) // (n + 1)
        if n <= 10:
            assert got == set(partitions(2 * n))
            print("EE-233", n, len(got), "types")
        for j in range(1, n // 3 + 1):
            if n == 3 * j:
                assert tally[j] > last[j]
            else:
                assert tally[j] == last[j]
        print("EE-234", n, "by deficit", [tally[j] for j in range(n)])
        last = tally
        print(
            "EE-235,236 exact",
            n,
            "out of",
            count,
            "tours",
            tally[n - 1],
            "pair counts",
            dict(sorted(pairs.items())),
        )
    rng = random.Random(59)
    trials = 60000 if big else 1000
    for n in [20, 40, 80, 160]:
        tours = 0
        pairs = Counter()
        for _ in range(trials):
            v = lengths(random_deal(n, rng))
            tours += len(v) == 1
            pairs[v.count(2)] += 1
        print(
            "EE-235,236 sample",
            n,
            trials,
            "trials, scaled tour rate",
            n * tours / trials,
            "pair counts",
            dict(sorted(pairs.items())),
        )
