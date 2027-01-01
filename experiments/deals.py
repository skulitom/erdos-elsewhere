"""Exact win histograms by joining half-words. Use --large through thirteen faces."""
from itertools import product
from fractions import Fraction as F
import argparse
from collections import Counter


def half(h):
    def rec(i, prev, a, b, x, y, t):
        if i > h:
            yield a, b, x, y, t, prev
            return
        if prev != 1:
            yield from rec(i + 1, 1, a + 1, b, x + i, y, t + b)
        if prev != 2:
            yield from rec(i + 1, 2, a, b + 1, x, y + i, t)
        if prev != 3:
            yield from rec(i + 1, 3, a, b, x, y, t)

    return rec(1, 0, 0, 0, 0, 0, 0)


def tally(n):
    h = 3 * n // 2
    s = n * (3 * n + 1) // 2
    # store only tails starting from one side, symmetry handled below
    d = {}
    for a, b, x, y, t, last in half(h):
        d.setdefault((a, b, x, y), []).append(3 * t + last - 1)
    hist = Counter()
    eq = 0
    for a, b, x, y, t, last in half(3 * n - h):
        for z in d.get((n - a, n - b, x + s - a * (3 * n + 1), y + s - b * (3 * n + 1)), ()):
            if z % 3 != last - 1:
                hist[z // 3 - t + n * a] += 1
    return hist


from functools import lru_cache


@lru_cache(None)
def proper(a, b, c, last=0):
    if a + b + c == 0:
        return 1
    return (
        (proper(a - 1, b, c, 1) if a and last != 1 else 0)
        + (proper(a, b - 1, c, 2) if b and last != 2 else 0)
        + (proper(a, b, c - 1, 3) if c and last != 3 else 0)
    )


def score(w, a, b):
    return sum(w[:i].count(b) for i, x in enumerate(w) if x == a)


def results(w):
    return [score(w, x, y) for x, y in ["AB", "BC", "CA"]]


def check_small(n):
    c = Counter()
    q = 0
    for w in product("ABC", repeat=3 * n):
        if any(w.count(x) != n for x in "ABC") or any(x == y for x, y in zip(w, w[1:])):
            continue
        q += 1
        u = results(w)
        v = [sum(i + 1 for i, x in enumerate(w) if x == z) for z in "ABC"]
        assert (len(set(u)) == 1) == (len(set(v)) == 1)
        if len(set(u)) == 1:
            c[u[0]] += 1
    assert proper(n, n, n) == q and c == tally(n)


def walk(w):
    x = y = area = 0
    for letter in w:
        a, b = {"A": (1, 0), "B": (0, 1), "C": (-1, -1)}[letter]
        area += x * b - y * a
        x += a
        y += b
    assert x == y == 0
    return area


def examples():
    w = "ACBCBABAC"
    return {
        269: [
            (
                "Read labels in order",
                ["ribbon", [w]],
                "A has labels 1, 6, 8. Its three faces beat 0, 2 and 3 faces of B.",
            ),
            (
                "Three contests",
                ["bars", results(w), ["AB", "BC", "CA"], []],
                "Each directed contest has five wins among nine equally likely face pairs.",
            ),
        ],
        270: [
            (
                "Six faces",
                ["bars", [15, 168, 15], ["17", "18", "19"], [1]],
                "All 198 balanced deals sit at just three scores.",
            ),
            (
                "Eleven faces",
                ["bars", [295653, 20844, 174, 6], ["61", "62", "63", "64"], [2]],
                "Only the upper half is shown. The last three bars violate log concavity.",
            ),
        ],
        271: [
            (
                "Sort by die",
                ["ribbon", ["168", "357", "249"]],
                "Each row adds up to 15. The totals certify exact balance.",
            ),
            (
                "Two possible margins",
                ["bars", [3, 3], ["4 wins", "5 wins"], []],
                "Among the 174 legal three-face deals there are only six balanced ones.",
            ),
        ],
        272: [
            (
                "Twice the area",
                ["bars", [walk(w), walk(w[::-1])], ["Deal", "Reverse"], []],
                "The determinant sum changes sign when the word is reversed.",
            ),
            (
                "Squared margins",
                ["bars", [(2 * x - 9) ** 2 for x in [4, 5]], ["4 wins", "5 wins"], []],
                "Both three-face outcomes give the same squared margin.",
            ),
        ],
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    big = p.parse_args().large
    for n in [1, 2, 3, 4]:
        check_small(n)
    for w in ["ACBCBABAC", "ACBACACBCBCBCBABABABABACACACACBCB"]:
        t = results(w)
        assert t == [5 if len(w) == 9 else 64] * 3
        assert walk(w) == 3 * ((len(w) // 3) ** 2 - 2 * t[0])
    for n in range(3, 14 if big else 11):
        c = tally(n)
        a = sum(c.values())
        b = proper(n, n, n)
        assert a and all(c[k] == c[n * n - k] for k in c)
        assert all(c[k + 1] <= c[k] for k in range((n * n + 1) // 2, max(c)))
        if n == 11:
            assert c[63] ** 2 < c[62] * c[64]
        if n == 13:
            assert (a, b) == (21505038, 49918950240)
        variance = F(sum((2 * k - n * n) ** 2 * v for k, v in c.items()), a * n * n)
        print("EE-269,270", n, "maximum", max(c), "histogram", sorted(c.items()))
        print(
            "EE-271,272 balanced and total",
            a,
            b,
            "scaled probability",
            n**3 * a / b,
            "second moment",
            variance,
            float(variance),
        )
