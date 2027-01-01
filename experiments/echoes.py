"""Distance lists for EE-105 through EE-108. Pass --large for the longest searches."""
from itertools import combinations, permutations, accumulate
from collections import Counter
import sys


def readings(x):
    return tuple(sorted(b - a for a, b in combinations(x, 2)))


def gaps(x):
    return [b - a for a, b in zip(x, x[1:])]


def reflect(x):
    return tuple(x[-1] - a for a in x[::-1])


def few(n, k=8):
    D = {}

    def visit(S, R, M):
        if len(S) >= k:
            if S > reflect(S):
                return
            if R in D:
                return D[R], S
            D[R] = S
            return
        for j in range(S[-2] + 1, n - k + len(S) + 1):
            bits = sum(1 << (3 * (j - a)) for a in S[:-1]) + (1 << (3 * (n - j)))
            t = R + bits
            if t & (t >> 1) & M or (t >> 2) & M:
                continue
            ret = visit(S[:-1] + (j, n), t, M)
            if ret:
                return ret

    return visit((0, n), 1 << (3 * n), sum(1 << (3 * i) for i in range(n + 1)))


def missing(n, k):
    a = {}
    for h in combinations(range(1, n), k):
        if h > tuple(n - x for x in h[::-1]):
            continue
        u = bytearray([k * k] * (n + 1))
        for x in h:
            u[x] += 1
            u[n - x] += 1
        for x, y in combinations(h, 2):
            u[y - x - 1] += 1
            u[y - x] -= 1
        t = bytes(u[1:])
        if t in a:
            return (a[t], h)
        a[t] = h


def complement(n, h):
    return tuple(i for i in range(n + 1) if i not in h)


def holes(m):
    return complement(3 * m, [1, m, m + 2, 2 * m + 2]), complement(
        3 * m, [1, m + 1, 2 * m, 2 * m + 2]
    )


def bands(k):
    U = list(range(k + 1)) + [2 * k]
    p = 2 * k + 1

    def combine(V):
        return tuple(sorted(p * a + (p + 1) * b for a in U for b in V))

    return combine(U), combine([2 * k - b for b in U])


def ambiguous(u, v):
    assert u != v and reflect(u) != v and readings(u) == readings(v)
    assert len(set(u)) == len(set(v)) == len(u) == len(v)


NINE = ((0, 1, 4, 5, 11, 16, 18, 24, 26), (0, 1, 6, 7, 11, 14, 22, 24, 26))
ROWS = ((5, 6, 2, 3, 7, 1, 4, 8), (5, 7, 1, 4, 6, 2, 3, 8))


def points(w):
    return tuple(accumulate(w, initial=0))


def windows(w, k):
    return sorted(sum(w[i : i + k]) for i in range(len(w) - k + 1))


def shuffle(k):
    seen = {}
    for w in permutations(range(1, k + 1)):
        if w > w[::-1]:
            continue
        d = readings(points(w))
        if d in seen:
            return seen[d], w
        seen[d] = w


def picture(rows):
    return [
        "grid",
        [
            "".join(("+" if i == 1 else "*") if j in w else "." for j in range(w[-1] + 1))
            for i, w in enumerate(rows)
        ],
    ]


def examples():
    def counts(x):
        return ["bars", [readings(x).count(d) for d in range(1, x[-1] + 1)]]

    return {
        105: [
            (
                "Four holes",
                picture(holes(4)),
                "The rows are rulers on 0 through 12. The dark squares are missing. Each row gives the same 36 distances.",
            ),
            (
                "Shift the holes",
                picture(holes(5)),
                "Make the span 15. Erase 1, 5, 7, 12 above and 1, 6, 10, 12 below. The two distance lists agree again.",
            ),
        ],
        106: [
            (
                "Nine marks",
                picture(NINE),
                "The two rows have the same 36 readings. The gap between the second and third marks changes from three to five.",
            ),
            (
                "The shared histogram",
                counts(NINE[0]),
                "From distance 1 on the left to 26 on the right, every distance occurs zero, one or two times.",
            ),
        ],
        107: [
            (
                "Two choices of sign",
                picture(bands(2)),
                "With k = 2, adding produces the top row and subtracting then translating gives the bottom one. Look at the rightmost gap.",
            ),
            (
                "Growing the ruler",
                [
                    "plot",
                    [
                        [max(gaps(bands(k)[0])) / max(gaps(bands(k)[1])) for k in range(2, 17)],
                        [k / 2 for k in range(2, 17)],
                    ],
                    ["Ratio", "k / 2"],
                ],
                "The gap ratio for k from 2 to 16 stays above the gold line.",
            ),
        ],
        108: [
            (
                "Same readings",
                ["ribbon", ["".join(map(str, x)) for x in ROWS]],
                "The two orders have the same list of contiguous sums. Start by looking at blocks of four.",
            ),
            (
                "Trade two readings",
                ["bars", [16, 20, 17, 19], ["A4", "A4", "B4", "B4"], [2, 3]],
                "At length four the first row has extra readings 16 and 20, the second has 17 and 19. Length five swaps the pairs back.",
            ),
        ],
    }


if __name__ == "__main__":
    large = "--large" in sys.argv
    for n in range(12, 55 if large else 31):
        H = missing(n, 4)
        assert bool(H) == (n % 3 == 0), n
        if H:
            ambiguous(*[complement(n, h) for h in H])
            ambiguous(*holes(n // 3))
    print("EE-105 checked up to", n)
    ambiguous(*NINE)
    assert max(Counter(readings(NINE[0])).values()) == 2
    for k, span in [(7, 15), (8, 26), (9, 26)]:
        found = next((n for n in range((k * (k - 1) + 3) // 4, span + 1) if few(n, k)), None)
        assert found == span
        ambiguous(*few(found, k))
        print("EE-106", k, found)
    if large:
        assert all(few(n, 10) is None for n in range(23, 33))
        print("EE-106 no ten-mark example through span 32")
    for k in range(2, 17):
        a, b = bands(k)
        ambiguous(a, b)
        assert 2 * max(gaps(a)) > k * max(gaps(b))
    print("EE-107", k, len(a), max(gaps(a)), max(gaps(b)))
    assert all(shuffle(i) is None for i in range(1, 8))
    assert shuffle(8)
    ambiguous(*map(points, ROWS))
    assert [j for j in range(1, 9) if windows(ROWS[0], j) != windows(ROWS[1], j)] == [4, 5]
    print("EE-108 first ambiguity at eight", ROWS)
