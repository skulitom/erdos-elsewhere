"""Exact telephone schedules for EE-092 through EE-095. Use --large for the two 16-person layouts."""
from itertools import permutations, combinations, product
from collections import Counter
from math import factorial


def matching(n):
    p = [-1] * n

    def rec():
        if -1 not in p:
            yield tuple(p)
            return
        i = p.index(-1)
        for j in range(i + 1, n):
            if p[j] < 0:
                p[i] = j
                p[j] = i
                yield from rec()
                p[i] = p[j] = -1

    return list(rec())


def ok(S):
    n = len(S[0])
    A = [1 << i for i in range(n)]
    for p in S:
        A = [A[i] | A[j] for i, j in enumerate(p)]
    return all(x == (1 << n) - 1 for x in A)


def squares(S):
    n = len(S[0])
    G = [set(p[i] for p in S) for i in range(n)]
    return sum(len(G[i] & G[j]) * (len(G[i] & G[j]) - 1) for i, j in combinations(range(n), 2)) // 4


def costs(S):
    return [sum(abs(i - j) for i, j in enumerate(p)) // 2 for p in S]


def miss(S):
    return all(ok(S[:i] + S[i + 1 :]) for i in range(len(S)))


FOUR = [
    [1, 0, 3, 2, 5, 4, 7, 6, 9, 8, 11, 10, 13, 12, 15, 14],
    [6, 7, 4, 5, 2, 3, 0, 1, 11, 13, 15, 8, 14, 9, 12, 10],
    [2, 5, 0, 6, 7, 1, 3, 4, 12, 10, 9, 14, 8, 15, 11, 13],
    [9, 15, 12, 13, 14, 10, 11, 8, 7, 0, 5, 6, 2, 3, 4, 1],
]
EXTRA = [
    [1, 0, 3, 2, 5, 4, 7, 6, 12, 13, 15, 14, 8, 9, 11, 10],
    [5, 4, 6, 7, 1, 0, 2, 3, 10, 14, 8, 13, 15, 11, 9, 12],
    [3, 7, 5, 0, 6, 2, 4, 1, 13, 12, 11, 10, 9, 8, 15, 14],
    [8, 9, 10, 11, 12, 13, 14, 15, 0, 1, 2, 3, 4, 5, 6, 7],
    [14, 10, 9, 12, 11, 15, 8, 13, 6, 2, 1, 4, 3, 7, 0, 5],
]


def orders(S):
    return [
        "".join(str(i + 1) for i in w) for w in permutations(range(len(S))) if ok([S[i] for i in w])
    ]


def layout(S):
    # Each edge pays once for every cut it spans. Optimize over all vertex orders.
    n = len(S[0])
    dp = [0]
    for mask in range(1, 1 << n):
        left = [i for i in range(n) if mask >> i & 1]
        crossing = sum(1 for i in left for p in S if not (mask >> p[i] & 1))
        dp.append(crossing + min(dp[mask ^ (1 << i)] for i in left))
    return dp[-1]


def picture(S):
    return [
        "circle",
        list(range(len(S[0]))),
        [[i, j, k] for k, p in enumerate(S) for i, j in enumerate(p) if i < j],
    ]


def examples():
    cube = [[i ^ (1 << k) for i in range(8)] for k in range(3)]
    twist = [[i ^ (1 << k) for i in range(8)] for k in range(2)] + [[4, 6, 7, 5, 0, 3, 1, 2]]
    return {
        92: [
            ("Cube", picture(cube), "Each color is one round. This graph has six four-cycles."),
            ("Twist", picture(twist), "Changing the last round leaves four distinct four-cycles."),
        ],
        93: [
            (
                "Eight",
                ["bars", [6, len(orders(twist))], ["Cube", "Twist"]],
                "The cube accepts all round orders. The altered schedule accepts four.",
            ),
            (
                "Sixteen",
                ["ribbon", orders(FOUR)],
                "Four orders succeed out of 24. Each row lists the rounds in execution order.",
            ),
        ],
        94: [
            (
                "Eight",
                ["bars", costs(cube), ["1", "2", "3"]],
                "On a line the three coordinate rounds cost four, eight and sixteen.",
            ),
            (
                "Sixteen",
                ["bars", [8, 16, 32, 64], ["1", "2", "3", "4"]],
                "Flipping one binary digit per round costs 120 in all.",
            ),
        ],
        95: [
            (
                "Miss one",
                ["ribbon", ["2345", "1345", "1245", "1235", "1234"]],
                "Each single deletion leaves a successful four-round schedule in the displayed 16-person example.",
            ),
            (
                "Failed orders",
                ["ribbon", ["14253", "15243", "34251", "35241"]],
                "Exactly these four permutations fail, although all cyclic shifts work.",
            ),
        ],
    }


if __name__ == "__main__":
    import sys

    for n in (4, 8):
        L = matching(n)
        d = n.bit_length() - 1
        complete = [S for rest in product(L, repeat=d - 1) if ok(S := (L[0],) + rest)]
        print(n, len(complete), "schedules with first pairing fixed")
        print(
            "Four-cycles and valid round orders",
            Counter((squares(S), len(orders(S))) for S in complete),
        )
        assert all(squares(S) > 0 and len(orders(S)) >= 2 for S in complete)
        if n == 8:
            assert min(map(lambda s: len(orders(s)), complete)) == 4
        assert all(layout(S) == n * (n - 1) // 2 for S in complete)
        extra = [S + (p,) for S in complete for p in L if miss(S + (p,))]
        assert all(len(orders(S)) == factorial(d + 1) for S in extra)
        print("Surviving schedules with one extra round", len(extra))
    for S in (FOUR, EXTRA):
        assert all(p[j] == i and j != i for p in S for i, j in enumerate(p))
    assert orders(FOUR) == ["1234", "3214", "4123", "4321"]
    assert miss(EXTRA)
    good = orders(EXTRA)
    bad = sorted(set(map("".join, permutations("12345"))) - set(good))
    assert bad == ["14253", "15243", "34251", "35241"]
    assert all(ok(EXTRA[i:] + EXTRA[:i]) for i in range(5))
    print("Sixteen people. Four-round successes", orders(FOUR), "five-round failures", bad)
    if "--large" in sys.argv:
        for S in (FOUR, EXTRA[:-1]):
            print("Optimal line cost at 16", layout(S))
