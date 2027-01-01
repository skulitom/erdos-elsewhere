"""EE-285–288. Exact overlap calculations and an independent Markov check.
Use --large for all balanced words through twelve bits and the restricted tests up to twenty.
"""
import argparse
from collections import defaultdict
from itertools import combinations
from fractions import Fraction


def balanced(m):
    for k in combinations(range(2 * m), m):
        yield "".join("1" if i in k else "0" for i in range(2 * m))


def overlap(x, y):
    return sum(1 << i for i in range(1, len(x) + 1) if x[-i:] == y[:i])


def coin(x, y):  # y over x
    a = overlap(x, x) - overlap(x, y)
    b = overlap(y, y) - overlap(y, x)
    return Fraction(a, a + b)


from functools import lru_cache
from math import comb


def mask(x, y):
    return tuple((i, y[:i].count("1")) for i in range(1, len(y)) if x.endswith(y[:i]))


def races(m):
    @lru_cache(None)
    def terms(s):
        poly = [0] * (2 * m + 1)
        for i, j in s:
            for k in range(i + 1):
                poly[m - j + k] += comb(i, k)
        return poly

    def variations(p):
        a = [z for z in p if z]
        return sum(u * v < 0 for u, v in zip(a, a[1:]))

    s = list(balanced(m))

    # Evaluate the polynomial at odds one for fair scores.
    @lru_cache(None)
    def fair(t):
        return sum(1 << i for i, _ in t)

    same = [mask(w, w) for w in s]
    best = [(Fraction(0), []) for _ in s]
    groups = defaultdict(list)
    checked = set()

    def record(i, j, v):
        if v > best[i][0]:
            best[i] = v, [s[j]]
        elif v == best[i][0]:
            best[i][1].append(s[j])
        if v > Fraction(1, 2):
            groups[v].append((i, j))

    for i, x in enumerate(s):
        for j in range(i):
            y = s[j]
            a, b, c, d = same[i], mask(x, y), same[j], mask(y, x)
            u = (1 << (2 * m)) + fair(a) - fair(b)
            v = (1 << (2 * m)) + fair(c) - fair(d)
            record(i, j, Fraction(u, u + v))
            record(j, i, Fraction(v, u + v))
            if (a, b, c, d) not in checked:
                p = [
                    w - x1 - y1 + z for w, x1, y1, z in zip(terms(a), terms(b), terms(c), terms(d))
                ]
                assert sum(p) == u - v
                assert variations(p) <= 1
                checked.add((a, b, c, d))
    print("EE-288", 2 * m, "bits, correlation signatures", len(checked))
    for x, (_, replies) in zip(s, best):
        if x != "01" * m and x != "10" * m:
            assert replies == [x[-1] + x[:-1]]
    print("EE-285", len(s) - 2, "nonalternating words checked")
    small = min(t for t, _ in best)
    safe = [x for x, (t, _) in zip(s, best) if t == small]
    w = pattern(m) if m >= 4 else "01" * m
    assert set(safe) == {w, complement(w)}
    assert (
        small
        == [
            None,
            None,
            Fraction(9, 16),
            Fraction(41, 64),
            Fraction(119, 188),
            Fraction(73, 112),
            Fraction(1911, 3004),
        ][m]
    )
    print("EE-286", m, small, safe)
    if m >= 3:
        ans, cycle = triangle(groups, s)
        assert (
            ans
            == [
                None,
                None,
                None,
                Fraction(5, 9),
                Fraction(121, 218),
                Fraction(61, 110),
                Fraction(5, 9),
            ][m]
        )
        print("EE-287", m, ans, cycle)
        for x, y in zip(cycle, cycle[1:] + cycle[:1]):
            assert markov(x, y) == coin(x, y)


def triangle(groups, s):
    out = [0] * len(s)
    inc = [0] * len(s)
    for v in sorted(groups, reverse=True):
        for i, j in groups[v]:
            t = out[j] & inc[i]
            if t:
                k = (t & -t).bit_length() - 1
                return v, (s[i], s[j], s[k])
            out[i] |= 1 << j
            inc[j] |= 1 << i
    raise AssertionError("no cycle")


def pattern(m):
    return "0011" * (m // 2) + "01" * (m % 2)


def complement(w):
    return w.translate(str.maketrans("01", "10"))


def restricted(m):
    vals = []
    for x in balanced(m):
        if x[0] == "1":
            continue
        y = x[-1] + x[:-1] if x != "01" * m else "1001" + "01" * (m - 2)
        vals.append((coin(x, y), x))
    v = min(vals)[0]
    assert [x for y, x in vals if y == v] == [pattern(m)]
    print("EE-286 restricted", m, v, pattern(m))


def markov(x, y, p=Fraction(1, 2)):
    """Solve for the chance y appears first, keeping the longest usable suffix."""
    pref = sorted({w[:i] for w in (x, y) for i in range(len(w))}, key=lambda z: (len(z), z))
    n = len(pref)
    rows = [[Fraction(i == j) for j in range(n)] + [Fraction(0)] for i in range(n)]
    for i, t in enumerate(pref):
        for bit, prob in [("1", p), ("0", 1 - p)]:
            z = t + bit
            if z == y:
                rows[i][-1] += prob
            elif z != x:
                k = max(j for j, a in enumerate(pref) if z.endswith(a))
                rows[i][k] -= prob
    for i in range(n):
        q = rows[i][i]
        rows[i] = [z / q for z in rows[i]]
        for j in range(n):
            if i == j:
                continue
            c = rows[j][i]
            if c:
                rows[j] = [a - c * b for a, b in zip(rows[j], rows[i])]
    return rows[0][-1]


def examples():
    a, b, c = "001101", "010011", "110100"
    levels = [Fraction(1, 4), Fraction(1, 2), Fraction(2, 3), Fraction(3, 4), Fraction(7, 8)]
    return {
        285: [
            (
                "Match five bits",
                ["ribbon", [" 001101", "100110 "]],
                "The reply begins one beat earlier. Its last five symbols are the first five of the opening word.",
            ),
            (
                "Alternation changes the answer",
                ["ribbon", ["010101", "101010", "100101"]],
                "The middle row ties the opener. The bottom row beats it with probability 41/64.",
            ),
        ],
        286: [
            (
                "Eight bits",
                ["ribbon", ["00110011", "11001100"]],
                "Both openings hold the best reply to 119/188.",
            ),
            (
                "Ten bits",
                ["ribbon", ["0011001101", "1100110010"]],
                "An extra alternating pair keeps the counts equal. The worst loss is now 73/112.",
            ),
        ],
        287: [
            (
                "Read the rows cyclically",
                ["ribbon", [a, b, c]],
                "Each row beats the row above. The top row beats the bottom one.",
            ),
            (
                "Each new word as a reply",
                [
                    "bars",
                    [float(coin(x, y)) for x, y in [(a, b), (b, c), (c, a)]],
                    ["2 vs 1", "3 vs 2", "1 vs 3"],
                    [0],
                ],
                "The first win has probability 5/9. The other two have probability 29/52.",
            ),
        ],
        288: [
            (
                "A pair with a biased tie",
                ["ribbon", ["0110", "1100"]],
                "The top word has a one-bit self-overlap. Its final three bits start the second word.",
            ),
            (
                "The chance that 1100 wins",
                [
                    "bars",
                    [float(markov("0110", "1100", p)) for p in levels],
                    list(map(str, levels)),
                    [3, 4],
                ],
                "The labels give the chance of a one. The favorite changes between two thirds and three quarters.",
            ),
        ],
    }


def run(large):
    for m in range(2, 7 if large else 5):
        races(m)
    for m in range(7, 11 if large else 8):
        restricted(m)
    for x, y in [("001101", "100110"), ("010101", "100101"), ("00110011", "10011001")]:
        assert markov(x, y) == coin(x, y)
    for times in (1, 2):
        a, b, c = [s * times for s in ("001101", "010011", "110100")]
        odds = [markov(x, y) for x, y in ((a, b), (b, c), (c, a))]
        assert odds == [coin(x, y) for x, y in ((a, b), (b, c), (c, a))]
        assert min(odds) == Fraction(5, 9)
        print("EE-287", times, odds)
    for a in range(1, 20):
        p = Fraction(a, 20)
        assert (markov("0110", "1100", p) > Fraction(1, 2)) == (2 * p * p > 1)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--large", action="store_true")
    run(parser.parse_args().large)
