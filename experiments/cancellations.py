"""Signed paths in ordered graphs. Run --large for the longer parity and signing searches."""
import argparse
from itertools import combinations, product
from math import log2


def mul(A, x):
    y = 0
    while x:
        i = x & -x
        x -= i
        y ^= A[i.bit_length() - 1]
    return y


def cube(n, k, maxmiss):
    """Extend a binary upper triangle by columns. A^k stays zero iff A^(k-1)v=0."""
    best = maxmiss
    U = []

    def back(A, miss, run):
        nonlocal best, U
        i = len(A)
        if i == n:
            if miss < best:
                best = miss
                U = []
            U.append(A)
            return
        F = (1 << i) - 1
        for m in range(best - miss + 1):
            if miss + m > best:
                break
            for C in combinations(range(i), m):
                v = F - sum(1 << j for j in C)
                r = run + 1 if v.bit_length() == i else 0
                # No k consecutive first-superdiagonal entries may all be present.
                if r >= k or miss + m + (n - i - 1 + r) // k > best:
                    continue
                y = v
                for _ in range(k - 1):
                    y = mul(A, y)
                if y:
                    continue
                back(A + (v,), miss + m, r)

    back((0,), 0, 0)
    return best, U


def lift(A, k):
    # columns B[j][q] give column j of D^(q+1) as a coordinate tuple.
    n = len(A)
    B = []
    signs = []

    def back(j):
        if j == n:
            return signs[:]
        C = [i for i in range(j) if (A[j] >> i) & 1]
        D = [tuple(int(i in C) for i in range(j))]
        for q in range(1, k):
            w = [0] * j
            for i in C:
                for h, a in enumerate(B[i][q - 1]):
                    w[h] += a
            D.append(tuple(w))
        if any(D[-1]):
            return
        for sign in [1] if j < 2 or j == n - 1 else [1, -1]:
            signs.append(sign)
            B.append([tuple(sign * x for x in u) for u in D])
            out = back(j + 1)
            B.pop()
            signs.pop()
            if out:
                return out

    return back(0)


def residual(A, k, X):
    n = len(A)
    # Independently compute the signed integer powers, beginning with the identity.
    rows = [[j for j in range(i + 1, n) if A[j] >> i & 1] for i in range(n)]
    H = [[int(i == j) for j in range(n)] for i in range(n)]
    for h in range(k):
        H = [[sum(H[j][z] * X[j] for j in rows[i]) for z in range(n)] for i in range(n)]
    return not any(map(any, H))


from functools import lru_cache


def sign_count(m):
    @lru_cache(None)
    def allowed(row, n):
        # Bit i is one iff the column whose signs are coded by i annihilates this row.
        # Empty diagonals and earlier entries are skipped.
        t = len(row)
        y = sum((a < 0) << j for j, a in enumerate(row))
        d = n - 1 - t
        return sum(1 << i for i in range(1 << (n - 1)) if ((i >> d) ^ y).bit_count() * 2 == t)

    def rec(rows):
        n = len(rows)
        W = (1 << (1 << (n - 1))) - 1
        for row in rows:
            W &= allowed(row, n)
            if W == 0:
                return 0
        if n == 2 * m - 1:
            return W.bit_count()
        V = []
        while W:
            bit = W & -W
            W -= bit
            j = bit.bit_length() - 1
            V.append((1,) + tuple(1 - 2 * (j >> i & 1) for i in range(n - 1)))
        return sum(
            rec(tuple(row + (a, b) for row, a, b in zip(rows, x, y)) + ((), ()))
            for x, y in product(V, repeat=2)
        )

    return rec(((),))


def run(full):
    for kLimit in range(2, 8 if full else 6):
        for n in range(kLimit, 18 if full else 11):
            h = (n - kLimit + 1) // 2
            miss, T = cube(n, kLimit, h)
            assert T and miss == h
            if kLimit == 3 and n >= 4:
                m = n // 2
                assert len(T) == (m if n % 2 else (5 * m * m - 11 * m + 8) // 2)
                print("EE-590", n, h, len(T))
            if kLimit <= 6 and n <= (14 if full else 9):
                for A in T:
                    s = lift(A, kLimit)
                    assert s and residual(A, kLimit, s)
        print("EE-589", kLimit, "through", n)
    A = (0, 1, 3, 3, 15, 23)
    assert not residual(A, 3, [1, -1, 1, -1, 1, -1])
    assert residual(A, 3, [1, 1, 1, -1, -1, 1])
    print("EE-591", lift(A, 3))
    for m in range(1, 8 if full else 6):
        N = sign_count(m)
        assert 2 ** (m * (m - 1) // 2) <= N <= 2 ** ((m - 1) ** 2)
        print("EE-592", m, N)


def examples():
    def board(n, holes, sign=None):
        return [
            "grid",
            [
                "".join(
                    "."
                    if i >= j
                    else ("-" if (i, j) in holes else "*")
                    if not sign
                    else "."
                    if (i, j) in holes
                    else sign[j]
                    for j in range(n)
                )
                for i in range(n)
            ],
        ]

    Z = [(2, 3), (3, 5)]
    return {
        589: [
            (
                "Break the nearest-neighbor runs",
                board(6, [(2, 3)]),
                "Rose marks a deletion. A single break still leaves five paths of length three from 0 to 5.",
            ),
            (
                "Break a longer arrow too",
                board(6, Z),
                "Deleting the arrow from 3 to 5 leaves four such paths. Every endpoint pair now has even count.",
            ),
        ],
        590: [
            (
                "Even size",
                board(8, [(2, 3), (4, 5), (2, 7)]),
                "This pattern uses two deletions from one row. There are 22 valid patterns at size eight.",
            ),
            (
                "Odd size",
                board(9, [(1, 2), (3, 4), (6, 7)]),
                "Four valid patterns at size nine. The extra internal singleton here is vertex five.",
            ),
        ],
        591: [
            (
                "Alternating signs",
                board(6, Z, "+-+-+-"),
                "Gold is positive, rose negative. Three of four paths from 0 to 5 have positive product.",
            ),
            (
                "A successful signing",
                board(6, Z, "+++--+"),
                "Two positive and two negative products. The cancellation holds for all endpoint pairs.",
            ),
        ],
        592: [
            (
                "First counts",
                ["bars", [1, 2, 12, 160], list("1234")],
                "Numbers of signings with the first row fixed positive.",
            ),
            (
                "Leading exponent",
                [
                    "plot",
                    [
                        [
                            round(log2(a) / m**2, 5)
                            for m, a in enumerate([1, 2, 12, 160, 4336, 224576, 21490688], 1)
                        ],
                        [0.5] * 7,
                    ],
                    ["scaled log", "one half"],
                ],
                "Divide the base-two logarithm by m squared. Seven values give only a short view of the growth.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    run(parser.parse_args().large)
