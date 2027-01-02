"""Maximal integer Vandermonde products, by points and by omissions."""
import argparse
from math import prod, comb, isqrt
from itertools import combinations, product


def score(v):
    return prod(y - x for i, y in enumerate(v) for x in v[:i])


def best(V):
    M = 0
    L = []
    for v in V:
        z = score(v)
        if z > M:
            M = z
            L = []
        if z == M:
            L.append(v)
    return M, L


def brute(n, k):
    return best((0,) + v + (n,) for v in combinations(range(1, n), k - 2))


def extend(v, lock):
    def gen(t, i):
        if i == len(v):
            yield t
            return
        a = v[i]
        for b in (a,) if lock and i == 0 else (a + 1,) if lock and i == len(v) - 1 else (a, a + 1):
            if not t or b > t[-1]:
                yield from gen(t + (b,), i + 1)

    yield from gen((), 0)


def catalogs(N, k, holes=False):
    """A maximizer on the next grid must lie in a binary box. See EE-553."""
    P = [tuple(range(k))]
    for n in range(k - 1, N + 1):
        if n > k - 1:
            score0 = 0
            V = []
            B = {i: comb(n, i) for j in P[0] for i in (j, j + 1)} if holes else None
            for t in extend(P[0], not holes):
                z = score(t)
                if holes:
                    z *= prod(B[i] for i in t)
                if z > score0:
                    score0 = z
                    V = []
                if z == score0:
                    V.append(t)
            P = V
        yield n, P


def complement(n, h):
    return tuple(i for i in range(n + 1) if i not in h)


def census(full):
    C = {}
    for holes in (False, True):
        for k in range(1 if holes else 2, 13 if full else 9):
            for n, P in catalogs((270 if holes else 120) if full else 24, k, holes):
                size = n + 1 - k if holes else k
                if size < 2:
                    continue
                if holes:
                    V = {complement(n, h) for h in P}
                else:
                    V = set(P)
                assert len(V) <= 4, (n, k, V)
                if (n, size) in C:
                    assert V == C[n, size]
                if n <= (17 if full else 11):
                    assert V == set(brute(n, size)[1])
                C[n, size] = V
    count = 0
    for (n, k), V in C.items():
        for v in V:
            for w in C.get((n, k + 1), set()):
                assert all(w[j] <= x <= w[j + 1] for j, x in enumerate(v))
                count += 1
    print(
        "EE-553/554 grid-size pairs, comparisons, fourfold ties",
        len(C),
        count,
        [key for key in C if len(C[key]) == 4],
    )
    if full:
        h = min(complement(239, v) for v in C[239, 233])
        assert h == (99, 106, 113, 119, 125, 132, 140)
        # Directly evaluate all 255 neighboring shifts on the 233 retained sites.
        S = {
            tuple(x + d for x, d in zip(h, delta))
            for sign in (1, -1)
            for delta in product((0, sign), repeat=7)
        }
        m, V = best(complement(239, h) for h in S)
        assert set(V) == C[239, 233] and m.bit_length() == 156580
        print("EE-553 optimal omissions", sorted(complement(239, v) for v in V))


def run(full):
    census(full)
    L = []
    for n, P in catalogs(100000 if full else 250, 4):
        s = 5 * n * n - 4
        assert (len(P) == 3) == (isqrt(s) ** 2 == s)
        if len(P) == 3:
            L.append(n)
    print("EE-555 through", n, L)
    L = []
    for n, P in catalogs(1300 if full else 110, 4, True):
        if n >= 5 and len(P) >= 3:
            L.append(n)
        if n == 104:
            print("EE-556 size 104", P)
    assert L == [17, 38, 67]
    print("EE-556 through", n, L)


def examples():
    def strands(n, V, a=0):
        return ["grid", ["".join("+" if x in v else "." for x in range(a, n + 1)) for v in V]]

    H = [
        (99, 106, 113, 119, 125, 132, 140),
        (99, 106, 113, 119, 126, 132, 140),
        (99, 107, 113, 120, 126, 133, 140),
        (99, 107, 114, 120, 126, 133, 140),
    ]
    return {
        553: [
            (
                "Three choices",
                strands(5, brute(5, 4)[1]),
                "Gold marks the four retained sites in each maximizer on 0 through 5.",
            ),
            (
                "Four choices",
                strands(140, H, 99),
                "Gold now marks omitted sites. The window runs from 99 to 140 on the grid ending at 239.",
            ),
        ],
        554: [
            (
                "Shared interior sites",
                strands(10, brute(10, 6)[1] + brute(10, 7)[1]),
                "Either six-point row interlaces the bottom seven-point row. Equality can occur inside the interval.",
            ),
            (
                "Room in each gap",
                strands(14, brute(14, 6)[1] + brute(14, 7)[1]),
                "The two rows alternate strictly in the interior on this grid.",
            ),
        ],
        555: [
            (
                "End at five",
                strands(5, brute(5, 4)[1]),
                "Three equal products at the first admissible endpoint with a triple tie.",
            ),
            (
                "End at thirteen",
                strands(13, brute(13, 4)[1]),
                "The middle arrangement is symmetric. The other two reflect into each other.",
            ),
        ],
        556: [
            (
                "Omissions at 17",
                strands(17, list(catalogs(17, 4, True))[-1][1]),
                "Gold marks the four omissions in each of three optimal sets.",
            ),
            (
                "Omissions at 104",
                strands(62, list(catalogs(104, 4, True))[-1][1], 42),
                "A close view from 42 to 62. Only two choices survive the fourth predicted tie.",
            ),
        ],
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    run(p.parse_args().large)
