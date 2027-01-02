"""Cyclic holes. Search over normalized permutations and sample with a fixed seed."""
import argparse
from random import Random
from math import log


def empty(P):
    n = len(P)
    best = 0
    for start in range(n):
        L = [(i - 1) % n for i in range(n)]
        R = [(i + 1) % n for i in range(n)]
        h = 0
        for k in range(n - 1, 0, -1):
            j = P[(start + k) % n]
            a, b = L[j], R[j]
            R[a] = b
            L[b] = a
            h = max(h, (b - a - 1) % n)
            best = max(best, k * h)
    return best


def sample(ns, m):
    rng = Random(448)
    for n in ns:
        v = list(range(n))
        z = []
        for _ in range(m):
            rng.shuffle(v)
            z.append(empty(v) / n)
        print(
            "random",
            n,
            sum(z) / m,
            log(n) + 3 * log(log(n)),
            round(sum(x <= log(n) + 3 * log(log(n)) for x in z) / m, 3),
        )


def rotation_score(P, k):
    # Only for constant step permutations, whose row intervals are translates.
    n = len(P)
    B = []
    A = 0
    for w in range(1, n + 1):
        T = sorted(P[:w])
        h = (
            n
            if w <= k
            else max(t - s - 1 for s, t in zip(T, T[k + 1 :] + [n + x for x in T[: k + 1]]))
        )
        if w * h >= A:
            if w * h > A:
                B = []
            B.append((w, h))
            A = w * h
    return A, B


def cycle(n, a):
    return [(i * a) % n for i in range(n)]


def enum(n, k, h, limit):
    count = 0
    sample = []
    tabu = {}

    def ok(x):
        if x in tabu:
            return tabu[x]
        w = x.bit_count()
        if w <= k or w * (n - 1) <= h:
            return True
        y = x
        A = []
        while y:
            t = y & -y
            A.append(t.bit_length() - 1)
            y -= t
        b = all(w * (v - u - 1) <= h for u, v in zip(A, A[k + 1 :] + [n + z for z in A[: k + 1]]))
        tabu[x] = b
        return b

    def walk(P, used, prior):
        nonlocal count
        if len(P) == n:
            X = prior[:]
            for s in P:
                X = [1 << s] + [v | 1 << s for v in X[: n - 1]]
                if not all(ok(v) for v in X):
                    return
            count += 1
            sample.append(P)
        else:
            for i in range(n):
                if used >> i & 1:
                    continue
                H = [1 << i] + [v | 1 << i for v in prior]
                if all(ok(v) for v in H):
                    walk(P + [i], used | 1 << i, H)
                    if count >= limit:
                        return

    walk([0], 1, [1])
    return count, sample


def three(n, bound):
    C, L = enum(n, 0, bound, 4000000)
    valid = {tuple(l) for l in L}
    for p in valid:
        for q in valid:
            t = [0] * n
            for i, j in enumerate(p):
                t[j] = q[i]
            if tuple(t) in valid:
                return p, q, t, C


def projections():
    for n in range(4, 10):
        plane = None
        for b in sorted({i * j for i in range(1, n) for j in range(1, n)}):
            if plane is None and enum(n, 0, b, 1)[0]:
                plane = b
            r = three(n, b)
            if r:
                print("three", n, plane, b, r[:2])
                assert (plane == b) == (n in (4, 7, 9))
                break


def examples():
    def board(P, b, h, w):
        n = len(P)
        return [
            "grid",
            [
                "".join(
                    "#"
                    if j == x and i < w and (j - b) % n < h
                    else "o"
                    if j == x
                    else "+"
                    if i < w and (j - b) % n < h
                    else "."
                    for j in range(n)
                )
                for i, x in enumerate(P)
            ],
        ]

    p = cycle(8, 3)
    return {
        445: [
            ("Two rows", board(p, 4, 4, 2), "The highlighted block has eight cells and no marks."),
            (
                "Four rows",
                board(p, 4, 2, 4),
                "The same empty area is attainable with the dimensions reversed.",
            ),
        ],
        446: [
            (
                "One allowed mark",
                board(p, 4, 4, 4),
                "The block contains just one mark, shown as a white square.",
            ),
            (
                "Wrap one more column",
                board(p, 4, 5, 4),
                "Reaching column zero brings in a second mark.",
            ),
        ],
        447: [
            (
                "Before shuffling",
                board(list(range(8)), 4, 4, 4),
                "Four consecutive rows leave four consecutive columns clear.",
            ),
            (
                "A different order",
                board([2, 4, 0, 6, 7, 5, 1, 3], 5, 3, 3),
                "The first three rows leave the last three columns clear. The scan tests every starting row.",
            ),
        ],
        448: [
            ("First and second", board(cycle(7, 2), 3, 4, 2), "Double the row index modulo seven."),
            ("First and third", board(cycle(7, 4), 2, 2, 4), "Quadruple the index modulo seven."),
            (
                "Second and third",
                board(cycle(7, 2), 3, 4, 2),
                "Doubling again is forced. The three worst areas all equal eight.",
            ),
        ],
    }


def main(large):
    a, n = 3, 5
    for _ in range(12 if large else 7):
        P = cycle(n, a)
        records = [rotation_score(P, k) for k in [0, 1]]
        assert records[0][0] == empty(P)
        print("step", n, records)
        for k, (t, dims) in enumerate(records):
            if n <= ([34, 21][k] if large else [13, 8][k]) and not (n == 5 and k):
                assert not enum(n, k, t - 1, 1)[0]
                count, valid = enum(n, k, t, 3)
                assert count == 2 and P in valid and cycle(n, n - a) in valid
                print("verified", k, n, t, count)
        a, n = n, n + a
    projections()
    sample([16, 32, 64, 128, 256] if large else [16, 32, 64], 60 if large else 12)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    main(p.parse_args().large)
