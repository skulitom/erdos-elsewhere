"""Exact knockout brackets for EE-149 to EE-152."""
from itertools import permutations, combinations, product
from functools import cache
from math import factorial


def local(m):
    A = tuple(combinations(range(m), 2))
    seen = set()
    for flags in product((0, 1), repeat=len(A)):
        e = tuple(p if f else p[::-1] for p, f in zip(A, flags))
        if tuple(sorted(e)) in seen:
            continue
        for P in permutations(range(m)):
            seen.add(tuple(sorted((P[x], P[y]) for x, y in e)))
        yield e


def pointed(n):
    for a in (n // 2 - 1, n // 2):
        b = n - 1 - a
        W = range(1, 1 + a)
        L = range(1 + a, n)
        for u, v in product(local(a), local(b)):
            Q = [[0] * n for _ in range(n)]
            for i in W:
                Q[0][i] = 1
            for j in L:
                Q[j][0] = 1
            for i, j in u:
                Q[i + 1][j + 1] = 1
            for i, j in v:
                Q[i + 1 + a][j + 1 + a] = 1
            for flags in product((0, 1), repeat=a * b):
                for (i, j), h in zip(product(W, L), flags):
                    Q[i][j] = h
                    Q[j][i] = 1 - h
                if all(sum(r) in (n // 2 - 1, n // 2) for r in Q):
                    yield tuple(map(tuple, Q))


def distribution(T):
    n = len(T)

    @cache
    def count(S):
        if len(S) == 1:
            return {S[0]: 1}
        R = {}
        for A in combinations(S, len(S) // 2):
            B = tuple(x for x in S if x not in A)
            for x, i in count(A).items():
                for y, j in count(B).items():
                    who = x if T[x][y] else y
                    R[who] = R.get(who, 0) + i * j
        return R

    return count(tuple(range(n)))


def base(n, up):
    E = set(up)
    return tuple(tuple((i < j) ^ ((min(i, j), max(i, j)) in E) for j in range(n)) for i in range(n))


def all_wins(T):
    @cache
    def wins(S):
        if len(S) == 1:
            return set(S)
        R = set()
        for half in combinations(S[1:], len(S) // 2 - 1):
            A = (S[0],) + half
            B = tuple(x for x in S if x not in A)
            for x in wins(A):
                for y in wins(B):
                    R.add(x if T[x][y] else y)
            if len(R) == len(S):
                break
        return R

    return wins(tuple(range(len(T))))


def royal(d):
    n = 2**d
    return [(i, n - 1 - j) for j in range(d) for i in range(d - j)]


def winner(T, P):
    while len(P) > 1:
        P = [a if T[a][b] else b for a, b in zip(P[::2], P[1::2])]
    return P[0]


def pivot(T):
    P = list(range(len(T)))
    result = []
    for j in P.copy():
        P[0], P[j] = P[j], P[0]
        result.append(winner(T, P))
        P[0], P[j] = P[j], P[0]
    return result


def eight():
    return base(
        8,
        [
            (0, 1),
            (0, 2),
            (0, 3),
            (0, 5),
            (0, 6),
            (0, 7),
            (1, 2),
            (1, 4),
            (1, 5),
            (1, 6),
            (2, 3),
            (2, 5),
            (3, 4),
            (3, 5),
            (3, 6),
            (4, 6),
            (4, 7),
            (5, 6),
            (6, 7),
        ],
    )


def tree(T, P):
    rows = [list(P)]
    while len(P) > 1:
        P = [a if T[a][b] else b for a, b in zip(P[::2], P[1::2])]
        rows.append(P)
    return ["bracket", rows]


def examples():
    T = base(8, royal(3))
    R = base(4, [(0, 3)])
    examples8 = [(0, 3, 1, 7, 2, 4, 5, 6), (0, 3, 1, 6, 2, 7, 4, 5)]

    def swapped(i):
        q = list(range(8))
        q[0], q[i] = q[i], q[0]
        return q

    return {
        149: [
            (
                "Four players",
                ["bars", [distribution(R).get(i, 0) for i in range(4)], list("0123")],
                "Winning permutations out of 24. The first two players have two wins each in the field but different title counts.",
            ),
            (
                "Eight players",
                ["bars", [1024, 4608, 4224, 11904], ["3 lo", "3 hi", "4 lo", "4 hi"], [1, 2]],
                "Extreme title counts out of 40,320 draws for players with three or four wins. The two ranges overlap.",
            ),
        ],
        150: [
            (
                f"Player {i}",
                tree(T, P),
                f"The same six reversed results allow player {i} to win this bracket. The winner’s route is gold.",
            )
            for i, P in zip((7, 4), examples8)
        ],
        151: [
            (
                "Original" if i == 0 else f"Swap with {i}",
                tree(eight(), swapped(i)),
                f"Move slot zero to slot {i}. Player {winner(eight(),swapped(i))} wins. Pairwise results stay fixed.",
            )
            for i in (0, 2, 3, 4, 5, 6, 7)
        ],
        152: [
            (
                "Pair 0 with " + str(p[1]),
                tree(R, p),
                "Only a first-round meeting with 3 eliminates player 0 early enough for player 1 to win.",
            )
            for p in ((0, 1, 2, 3), (0, 2, 1, 3), (0, 3, 1, 2))
        ],
    }


if __name__ == "__main__":
    for n in (4, 8):
        W = []
        for T in pointed(n):
            r = distribution(T)
            assert sum(r.values()) == factorial(n)
            W.append((sum(T[0]), r.get(0, 0)))
        for i in (n // 2 - 1, n // 2):
            S = [x for j, x in W if i == j]
            print("EE-149, n, degree, range", n, i, min(S), max(S))
            if n == 8:
                assert (min(S), max(S)) == {3: (1024, 4608), 4: (4224, 11904)}[i]
    print("EE-152, fewest successful brackets", min(x for _, x in W) // 128)
    assert all_wins(base(8, royal(3))) == set(range(8))
    S = all_wins(base(16, royal(4)))
    assert set(range(16)) - S == {10, 11}
    print("EE-150, winners at sixteen", sorted(S))
    assert pivot(base(4, [(0, 1), (1, 3), (2, 3)])) == [3, 3, 1, 0]
    assert pivot(eight()) == [1, 1, 3, 2, 4, 5, 7, 6]
    print("EE-151", pivot(eight()))
    assert [r[1][1][-1][0] for r in examples()[152]] == [0, 0, 1]
