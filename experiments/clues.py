"""Position clues for 321- and 231-avoiding permutations. Use --large to reach n=12."""
import argparse
from math import comb
from functools import lru_cache
from collections import Counter
from itertools import combinations


@lru_cache(None)
def avoid(n, k):
    if not n:
        return [()]
    if k == 231:
        return [
            L + (n,) + tuple(a + i for a in R)
            for i in range(n)
            for L in avoid(i, k)
            for R in avoid(n - i - 1, k)
        ]
    return [
        L[:i] + (n,) + L[i:]
        for L in avoid(n - 1, k)
        for i in range(n)
        if L[i:] == tuple(sorted(L[i:]))
    ]


def worst(n, k, d):
    """Targets with no teaching set of size n-d. Try permutations of hidden values when few targets remain."""
    assert n < 16
    V = avoid(n, k)
    U = [(1 << 4) - 1 << (4 * i) for i in range(n)]
    Z = [sum(x << (4 * i) for i, x in enumerate(v)) for v in V]
    M = set(Z)
    R = set(Z)
    from itertools import permutations

    for I in sorted(
        combinations(range(n), d), key=lambda t: sum((x - y) ** 2 for x, y in zip(t, t[1:]))
    ):
        mask = sum(U[i] for i in I)
        if len(R) * 6 > len(V):
            A = [x & ~mask for x in Z]
            C = Counter(A)
            R = {x for x in R if C[x & ~mask] > 1}
        else:
            for x in list(R):
                P = [4 * i for i in I]
                for J in permutations(P):
                    y = (x & ~mask) | sum(((x >> i) & 15) << j for i, j in zip(P, J))
                    if x != y and y in M:
                        break
                else:
                    R.remove(x)
        if not R:
            break
    return [v for v, x in zip(V, Z) if x in R]


def survey(n, k):
    # One bit per target in each byte. Supersets precede subsets.
    V = avoid(n, k)
    Z = [sum(x << (4 * i) for i, x in enumerate(v)) for v in V]
    U = [15 << (4 * i) for i in range(n)]
    A = [0] * (2**n)
    F = int.from_bytes(bytes([1]) * len(V), "little")
    hard = [F for _ in range(n + 1)]
    counts = Counter()
    for I in reversed(range(2**n)):
        mask = sum(x for i, x in enumerate(U) if I >> i & 1)
        Y = [x & mask for x in Z]
        C = Counter(Y)
        ambiguous = int.from_bytes(bytes(C[x] > 1 for x in Y), "little")
        A[I] = ambiguous
        hard[I.bit_count()] &= ambiguous
        for i in range(n):
            if not I >> i & 1:
                ambiguous &= ~A[I | (1 << i)]
        if ambiguous:
            # Retain only masks where any extra true entry singles out the target.
            for x, hit in zip(Y, ambiguous.to_bytes(len(V), "little")):
                if hit:
                    assert C[x] == 2
            counts[n - I.bit_count()] += ambiguous.bit_count()
    t = next(i for i, x in enumerate(hard) if not x)
    return t, hard[t - 1].bit_count(), counts


def direct(n, k):
    from itertools import permutations

    return {
        v
        for v in permutations(range(1, n + 1))
        if not any((z < x < y if k == 231 else z < y < x) for x, y, z in combinations(v, 3))
    }


def run(full):
    for n in range(2, 13 if full else 9):
        for k in (321, 231):
            if n <= 7:
                assert direct(n, k) == set(avoid(n, k))
            if n <= 10:
                t, z, C = survey(n, k)
                assert t == 3 * n // 4
                print("EE-583", n, k, "one clue left", sum(C.values()))
                if k == 231 and n % 2 and n >= 5:
                    h = (n + 1) // 2
                    assert max(C) == h and C[h] == 2 ** (h - 1)
                    print("EE-584", n, h, C[h])
            else:
                t = 3 * n // 4
                assert not worst(n, k, n - t)
                z = len(worst(n, k, n - t + 1))
            assert z
            print("EE-581", n, k, t, z)
            if n % 4 == 0:
                h = n // 4
                assert z == (4 ** (h - 1) if k == 321 else comb(3 * h, h) // (2 * h + 1))
                print("EE-582", h, k, z)


def examples():
    return {
        581: [
            (
                "Forbid 321",
                ["ribbon", ["2143", "2134"]],
                "Revealing the first two positions still allows a swap of the last two.",
            ),
            (
                "Forbid 231",
                ["ribbon", ["4123", "4132"]],
                "The same ambiguity survives. Both targets on the top rows cost three clues.",
            ),
        ],
        582: [
            (
                "Counted examples",
                ["plot", [[1, 4, 16], [1, 3, 12]], ["321", "231"]],
                "Exact counts at lengths four, eight and twelve.",
            ),
            (
                "Predicted reversal",
                ["plot", [[1, 4, 16, 64, 256], [1, 3, 12, 55, 273]], ["321", "231"]],
                "The last two points on each line come from the conjectured formulas.",
            ),
        ],
        583: [
            (
                "Three unknown entries",
                ["ribbon", ["·4·2·", "14523", "34125"]],
                "Forbid 321. Both completions agree exactly where the clues were given.",
            ),
            (
                "Six unknown entries",
                ["ribbon", ["6·8·····", "61823457", "67812345"]],
                "Reveal any hidden entry to choose between the two candidates.",
            ),
        ],
        584: [
            (
                "Positions two and three",
                ["ribbon", ["·42··", "14235", "54213"]],
                "Forbid 231. Each filled word is a possible target.",
            ),
            (
                "Positions two and four",
                ["ribbon", ["·4·3·", "14235", "54132"]],
                "The same middle row now has a different rival.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    run(parser.parse_args().large)
