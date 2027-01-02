"""Collisions of binary subsequences. Exact counts, indexed by output length."""
from itertools import combinations
from collections import Counter
from math import comb
from fractions import Fraction
import argparse


def by_length(word):
    # Evaluate the common-subsequence polynomial at a base larger than 4^n.
    # A coefficient counts ordered pairs of embeddings, so no carries occur.
    n = len(word)
    width = 2 * n + 1
    d = [1] * (n + 1)
    for x in word:
        old = 1
        for j, y in enumerate(word, 1):
            t = d[j]
            d[j] += d[j - 1] - old
            if x == y:
                d[j] += old << width
            old = t
    return [(d[-1] >> (width * i)) % (1 << width) for i in range(n + 1)]


def count(x):
    d = [1] * (len(x) + 1)
    for a in x:
        old = 1
        for j, b in enumerate(x, 1):
            prev = d[j]
            d[j] += d[j - 1] - (old if a != b else 0)
            old = prev
    return d[-1]


def triples(s, k=3):
    return Counter("".join(s[i] for i in I) for I in combinations(range(len(s)), k))


def balanced(s):
    lengths = [1]
    for a, b in zip(s, s[1:]):
        if a == b:
            lengths.append(1)
        else:
            lengths[-1] += 1
    adj = [v + int(0 < i < len(lengths) - 1) for i, v in enumerate(lengths)]
    return min(lengths) >= 2 and max(adj) - min(adj) <= 1


def census(n):
    two = three = total = 4**n + 1
    good = None
    for z in range(1 << (n - 1)):
        s = bin(z)[2:].zfill(n)
        p = by_length(s)
        if n <= 7:
            assert p == [sum(k * k for k in triples(s, j).values()) for j in range(n + 1)]
        if p[n - 2] < two:
            two = p[n - 2]
            good = None
        if p[n - 2] == two and balanced(s):
            good = s
        three = min(three, p[n - 3])
        if sum(p) < total:
            total = sum(p)
            assert total == count(s)
    assert good is not None
    print("length/two/good/three/all", n, two, good, three, total)


W = "AABAAABBBBBBBBBAAABBAAAAAABAAABBBBBA"


def examples():
    def hist(s):
        t = triples(s, 2)
        labels = ["00", "01", "10", "11"]
        return [
            "bars",
            [t[x] for x in labels],
            labels,
            [i for i, x in enumerate(labels) if t[x] > 1],
        ]

    return {
        457: [
            (
                "Perfect alternation",
                hist("0101"),
                "One output has three embeddings. Squaring and summing gives 12 collisions.",
            ),
            (
                "Break in the middle",
                hist("0110"),
                "The most frequent outputs occur twice each. The collision count falls to 10.",
            ),
        ],
        458: [
            (
                "Trial word",
                ["ribbon", ["01010010110101"]],
                "Two repeats divide the word into stretches of lengths 5, 4 and 5.",
            ),
            (
                "Extra coincidences",
                ["bars", [195 - comb(14, 2), 1480 - comb(14, 3)], ["d = 2", "d = 3"], []],
                "Excess above the diagonal for the two separate optima at length fourteen.",
            ),
        ],
        459: [
            (
                x,
                ["bars", by_length(x), list("01234"), [2]],
                "Collision counts by output length. The empty output always contributes one.",
            )
            for x in ["0000", "0101", "0110"]
        ],
        460: [
            (
                "One exact word",
                ["ribbon", [W[:18], W[18:]]],
                "Read the two rows consecutively. Each letter occurs eighteen times.",
            ),
            (
                "All triples",
                ["bars", [triples(W)[x] for x in sorted(triples(W))], sorted(triples(W)), [0, 7]],
                "Each constant output has 816 embeddings. All six mixed outputs have 918.",
            ),
        ],
    }


def main(large):
    for n in range(4, 17 if large else 11):
        census(n)
    y = triples(W)
    assert len(y) == 8 and all(v == (816 if k[0] == k[1] == k[2] else 918) for k, v in y.items())
    print(W, dict(y))
    for n in [10, 20, 50, 100, 200, 400]:
        base = sum(Fraction(comb(n, k) ** 2, 2**k) for k in range(n + 1))
        print(
            "ratio to counting bound",
            n,
            [float(count((s * n)[:n]) / base) for s in ["0110", "011001", "01100101100011011001"]],
        )


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    main(p.parse_args().large)
