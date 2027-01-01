"""EE-361 to EE-364. Count ownership patterns by exact bit sets. --large exhausts four colors."""
import argparse
from itertools import combinations
from functools import cache


def prep(k):
    n = 4 * k
    rows = []
    for t in range(1, k + 1):
        for c in combinations(range(1, n), t):
            a = (0,) + c + (n,)
            gaps = tuple(y - x for x, y in zip(a, a[1:]))
            if sum(gaps[::2]) == 2 * k:
                b = sum(((1 << d) - 1) << x for x, d in zip(a[1::2], gaps[1::2]))
                rows.append((b, max(gaps), gaps.count(1)))
    cols = [sum(1 << i for i, v in enumerate(rows) if v[0] >> j & 1) for j in range(n)]
    ok = {}
    for I in combinations(range(n), 4):
        a, b, c, d = [cols[j] for j in I]
        ok[sum(1 << i for i in I)] = ~(a ^ b ^ c ^ d) & ((a ^ b) | (a ^ c) | (a ^ d))

    def band(i, x):
        return sum(1 << j for j, r in enumerate(rows) if r[i] <= x)

    cuts = [None] + [[band(i, x) for x in range(0, 2 * k + 1 if i == 1 else k)] for i in (1, 2)]

    def stats(w):
        u = -1
        v = [0] * k
        for i, x in enumerate(w):
            v[x] += 1 << i
        for x in v:
            u &= ok[x]
        return summary(u)

    def summary(u):
        return (u.bit_count(),) + tuple(
            next(a for a, m in enumerate(cut) if m & u) for cut in cuts[1:]
        )

    return rows, ok, summary, stats


def exhaust(k):
    n = 4 * k
    rows, ok, summary, stats = prep(k)

    def bits(x):
        while x:
            f = x & -x
            yield f
            x -= f

    @cache
    def step(m):
        low = m & -m
        return [
            (m - x, ok[x]) for a, b, c in combinations(bits(m - low), 3) for x in [low + a + b + c]
        ]

    def gen(m, t):
        if m.bit_count() == 4:
            yield t & ok[m]
            return
        for y, b in step(m):
            yield from gen(y, t & b)

    count = 0
    top = [0] * 3
    for mask in gen((1 << n) - 1, -1):
        count += 1
        assert mask
        for j, x in enumerate(summary(mask)):
            if x > top[j]:
                top[j] = x
    print(
        "colors, distinct necklaces, max choices, worst best longest piece, worst best singleton count",
        k,
        count,
        *top
    )
    assert tuple(top) == [(1, 2, 0), (4, 4, 1), (17, 5, 2), (62, 7, 2)][k - 1]


def word(w):
    return [ord(x) - 65 for x in w]


def test(w):
    rows, ok, summary, stats = prep(len(w) // 4)
    assert all(w.count(x) == 4 for x in set(w)) and len(set(w)) * 4 == len(w)
    result = stats(word(w))
    print(w, result)
    return result


def repair(w, j, owners):
    k = len(w) // 4
    n = 4 * k
    rows, ok, summary, stats = prep(k)

    def answers(w):
        t = -1
        for x in set(w):
            t &= ok[sum(1 << i for i, y in enumerate(w) if x == y)]
        return [b for i, (b, h, s) in enumerate(rows) if t >> i & 1]

    v = int(owners[::-1], 2)
    assert v in answers(w) and w[j - 1] != w[j]
    z = w[: j - 1] + w[j] + w[j - 1] + w[j + 1 :]
    choices = answers(z)
    print("swap", w, j, z, "number of choices", len(choices))
    assert choices and all((v ^ b).bit_count() == n // 2 for b in choices)


def examples():
    return {
        361: [
            (
                "Two colors",
                ["ribbon", ["AABBAABB", "00001111", "01111000", "00111100", "00011110"]],
                "Four fair assignments start with zero and use at most two cuts.",
            ),
            (
                "Most choices",
                ["bars", [1, 4, 17, 62], list("1234"), [2]],
                "The three-color maximum exceeds 4².",
            ),
        ],
        362: [
            (
                "Only one split",
                ["ribbon", ["AAAABCBBBCCC", "001111100001"]],
                "Five of one recipient’s beads are consecutive.",
            ),
            (
                "Seven in a row",
                ["ribbon", ["AAABBCDCABCBDDDC", "0111110000000111"]],
                "Twelve possibilities, yet none avoids a piece of length seven.",
            ),
        ],
        363: [
            (
                "Loose ends",
                ["ribbon", ["AAABCBBABCCC", "011111000001"]],
                "Each person gets one isolated bead and one long piece.",
            ),
            (
                "Lengths",
                ["bars", [1, 5, 5, 1], list("1234"), [0, 3]],
                "Even an endpoint counts as a singleton.",
            ),
        ],
        364: [
            ("Before", ["ribbon", ["AABABBAB", "00011110"]], "Swap the third and fourth beads."),
            (
                "After",
                ["ribbon", ["AAABBBAB", "01111000"]],
                "Four positions change owner. Reversing the labels still changes four.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    big = parser.parse_args().large
    for k in range(1, 5 if big else 4):
        exhaust(k)
    for w in [
        "ABCABACBCABC",
        "ABCADBCADCBDACBD",
        "AAABBCDCABCBDDDC",
        "AAAEBDDCCCBBBDADCEEE",
        "EEBAEDDCCCAAADDCEBBB",
        "ACDEBCADEBADEBCDEBCA",
    ]:
        test(w)
    if big:
        assert test("EDCBACDEFABFEDCBAFEDCABF")[0] == 813
        assert test("FACGBEDGBEDFACGBEDACGBEDFCAF")[0] == 3115
    for args in [
        ("AABABBAB", 3, "00011110"),
        ("AAAABBCCBCCB", 8, "001111110000"),
        ("AAAABBBBCCDDCDDC", 12, "0110001111110000"),
        ("AAAABBBBCCCCDDEEDEED", 16, "00110011110000001111"),
    ]:
        repair(*args)
