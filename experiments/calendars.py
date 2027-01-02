"""Exact prefix feasibility and rewiring costs for permutation calendars."""
import argparse
from functools import lru_cache
from itertools import permutations


def solve(A, n, maxerr=None, limit=None):
    d = sum(A[:n])
    M = d - 1 if maxerr is None else maxerr
    P = [tuple(i * n + j for i, j in enumerate(p)) for p in permutations(range(n))]
    P = [p for p in P if all(A[j] for j in p)]

    @lru_cache(None)
    def go(t, R, used):
        if t == d:
            return ()
        g = [(d - t - 1) * x - d * r for x, r in zip(A, R)]
        must = {i for i, v in enumerate(g) if v < -M}
        if len(must) > n:
            return
        for h, p in enumerate(P):
            if not must.issubset(p) or any(g[j] + d > M or not R[j] for j in p):
                continue
            new = used | (1 << h) if limit else used
            if limit and new.bit_count() > limit:
                continue
            W = list(R)
            for j in p:
                W[j] -= 1
            a = go(t + 1, tuple(W), new)
            if a is not None:
                return (tuple(j % n for j in p),) + a

    return go(0, tuple(A), 0)


def rows(d, n):
    if n == 1:
        yield (d,)
        return
    for i in range(d + 1):
        for p in rows(d - i, n - 1):
            yield (i,) + p


def reps(n, d):
    r = list(rows(d, n))

    def go(left, prev, i):
        if i == n - 1:
            if left <= prev:
                yield left
            return
        for x in r:
            if (
                x > prev
                or any(a > b for a, b in zip(x, left))
                or (i == 0 and x != tuple(sorted(x, reverse=True)))
            ):
                continue
            for y in go(tuple(a - b for a, b in zip(left, x)), x, i + 1):
                yield x + y

    return go((d,) * n, (d,) * n, 0)


def rewiring(A, n):
    P = [tuple(i * n + j for i, j in enumerate(p)) for p in permutations(range(n))]

    @lru_cache(None)
    def go(R, prev):
        if not any(R):
            return 0
        best = None
        for p in P:
            if any(not R[i] for i in p):
                continue
            S = list(R)
            for j in p:
                S[j] -= 1
            v = sum(a != b for a, b in zip(prev, p)) + go(tuple(S), p)
            best = v if best is None else min(v, best)
        assert best is not None
        return best

    return go(A, ())


def optimum(A, n, limit=None):
    d = sum(A[:n])
    for M in range(d + 1):
        w = solve(A, n, M, limit)
        if w:
            assert all(
                sum(p[i] == j for p in w) == A[n * i + j] for i in range(n) for j in range(n)
            )
            assert M == max(
                abs(d * sum(p[i] == j for p in w[:t]) - t * A[n * i + j])
                for t in range(d + 1)
                for i in range(n)
                for j in range(n)
            )
            print(M, d, limit, " ".join("".join(map(str, p)) for p in w))
            return M
    raise AssertionError(A)


def examples():
    def tiles(seq):
        return ["ribbon", ["".join(p[i] for p in seq.split()) for i in range(len(seq.split()[0]))]]

    return {
        481: [
            (
                "Target counts",
                ["ribbon", ["211", "211", "022"]],
                "Each row and column totals four. The bottom left entry is forbidden.",
            ),
            (
                "One column per day",
                tiles("012 201 021 102"),
                "Each row lists one participant's partners. No pair strays a full meeting from pace.",
            ),
        ],
        482: [
            (
                "Four by four",
                ["ribbon", ["3111", "1302", "1230", "1023"]],
                "The diagonal demands three meetings per pair in six days.",
            ),
            (
                "A feasible calendar",
                tiles("0123 0123 1302 0312 2013 3120"),
                "The columns are days. After day two every diagonal pair is one meeting ahead.",
            ),
        ],
        483: [
            (
                "All six patterns",
                tiles("021 102 210 021 102 021 201 012 120 201 021 102 021 210 102 021"),
                "Sixteen columns are sixteen days. Maximum error is nine sixteenths.",
            ),
            (
                "Five patterns",
                tiles("012 201 120 021 021 102 201 012 120 021 102 201 021 012 120 201"),
                "The same totals with pattern 210 omitted. Maximum error rises to fourteen sixteenths.",
            ),
        ],
        484: [
            (
                "A short walk",
                tiles("012 102 120 120 210 201 201"),
                "Only two participants change partners at each change of pattern.",
            ),
            (
                "Daily charges",
                ["bars", [0, 2, 2, 0, 2, 2, 0], list("1234567"), []],
                "No setup cost on the first day. The next six charges add up to eight.",
            ),
        ],
    }


def main(large):
    for d in range(1, 32 if large else 12):
        for count, A in enumerate(reps(3, d), 1):
            assert solve(A, 3)
        print("days, tables after symmetry reduction", d, count)
    assert optimum((2, 1, 1, 2, 1, 1, 0, 2, 2), 3) == 3
    A = (3, 1, 1, 1, 1, 3, 0, 2, 1, 2, 3, 0, 1, 0, 2, 3)
    assert optimum(A, 4) == 6
    for A, s, t in [((5, 4, 3, 4, 5, 3, 3, 3, 6), 8, 10), ((7, 5, 4, 6, 3, 7, 3, 8, 5), 9, 14)]:
        assert optimum(A, 3) == s and optimum(A, 3, 5) == t
    B = (1, 3, 3, 3, 2, 2, 3, 2, 2)
    assert rewiring(B, 3) == 8
    print("rewiring", rewiring(B, 3))
    if large:
        for d in range(2, 8):
            print("largest three-row rewiring", d, max(rewiring(A, 3) for A in reps(3, d)))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    main(parser.parse_args().large)
