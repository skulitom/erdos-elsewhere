"""Exact small forward networks for EE-153 to EE-156. Use --large for ten stops."""
import sys
from functools import cache
from itertools import combinations


@cache
def hubs(n, k=1):
    if n <= k:
        return tuple(combinations(range(n), 2))
    m = (n - k) // 2
    return (
        tuple((i, j) for i, j in combinations(range(n), 2) if m <= i < m + k or m <= j < m + k)
        + hubs(m, k)
        + tuple((i + m + k, j + m + k) for i, j in hubs(n - m - k, k))
    )


def objective(G, n, mode):
    if mode == "total":
        return sum(j - i for i, j in G)
    if mode == "size":
        return len(G)
    if mode == "capacity":
        return max(sum(i <= q < j for i, j in G) for q in range(n))
    return max(sum(i == q for i, j in G) for q in range(n))


def shortest(n, mode="total", k=1):
    best = hubs(n, k)
    cap = objective(best, n, mode)
    pairs = sorted(combinations(range(n), 2), key=lambda t: t[1] - t[0])
    seen = set()

    def solve(E, s):
        nonlocal best, cap
        if E in seen or objective(E, n, mode) >= cap:
            return
        seen.add(E)
        for i in range(s, len(pairs)):
            a, b = pairs[i]
            if (a, b) in E:
                continue
            ways = [frozenset(((a, j), (j, b))) - E for j in range(a + 1, b)]
            if ways.count(frozenset()) >= k:
                continue
            X = {frozenset([(a, b)])}
            for subset in combinations(ways, k):
                X.add(frozenset().union(*subset))
            for Y in sorted(X, key=lambda T: (len(T), sorted(T))):
                solve(E | Y, i + 1)
            return
        best, cap = tuple(sorted(E)), objective(E, n, mode)

    solve(frozenset((i, i + 1) for i in range(n - 1)), 0)
    return cap, len(seen), best


full = [
    (0, 1),
    (0, 4),
    (0, 8),
    (1, 2),
    (1, 3),
    (1, 7),
    (2, 3),
    (2, 5),
    (2, 9),
    (3, 4),
    (3, 6),
    (3, 11),
    (4, 5),
    (4, 6),
    (4, 10),
    (5, 6),
    (5, 7),
    (5, 8),
    (6, 7),
    (6, 8),
    (6, 9),
    (7, 8),
    (7, 10),
    (7, 12),
    (8, 9),
    (8, 11),
    (8, 12),
    (9, 10),
    (9, 11),
    (9, 12),
    (10, 11),
    (10, 12),
    (11, 12),
]


def valid(E, n, k=1):
    E = set(E)
    return all(0 <= i < j < n for i, j in E) and all(
        (i, j) in E or sum((i, l) in E and (l, j) in E for l in range(i + 1, j)) >= k
        for i, j in combinations(range(n), 2)
    )


def closures(E, n):
    return all(
        (i, j) in E or any(t != x and (i, t) in E and (t, j) in E for t in range(i + 1, j))
        for i, j in combinations(range(n), 2)
        for x in range(n)
        if x != i and x != j
    )


def examples():
    a = hubs(7)
    b = shortest(9, "capacity")[2]
    q = hubs(9)

    def load(w):
        return [sum(i <= k < j for i, j in w) for k in range(8)]

    return {
        153: [
            (
                "From the middle",
                ["rail", 7, [[i, j, int(j == 3)] for i, j in a if i == 3 or j == 3]],
                "Read every arc from left to right. Connect earlier stops to 3, then connect 3 to all later stops.",
            ),
            (
                "Finish the sides",
                ["rail", 7, [[i, j, int(j == 3) if i == 3 or j == 3 else 2] for i, j in a]],
                "Four additional local links finish the seven-stop plan. The total length is sixteen.",
            ),
        ],
        154: [
            (
                "Recursive plan",
                ["bars", load(q), list("12345678")],
                "Numbers of links crossing each gap on nine stops using the recursive median construction.",
            ),
            (
                "Lower peak",
                ["bars", load(b), list("12345678")],
                "Changing links on the two sides reduces the busiest load from five to four.",
            ),
        ],
        155: [
            (
                "Direct service",
                ["rail", 13, [[i, j, 0] for i, j in full if i == 0]],
                "From zero the three direct links reach 1, 4 and 8.",
            ),
            (
                "One transfer",
                [
                    "rail",
                    13,
                    [[i, j, {0: 0, 1: 1, 4: 2, 8: 3}[i]] for i, j in full if i in (0, 1, 4, 8)],
                ],
                "Each transfer stop adds three new destinations. All twelve later stops are covered with no duplication.",
            ),
        ],
        156: [
            (
                "Length one and two",
                [
                    "rail",
                    7,
                    [[i, j, j - i - 1] for i, j in combinations(range(7), 2) if j - i <= 2],
                ],
                "Every one of these eleven short links is forced by resilience to a closure.",
            ),
            (
                "Two detours",
                ["rail", 7, [[0, 2, 0], [2, 6, 0], [0, 4, 1], [4, 6, 1]]],
                "Add three links of length four. These are the two resulting routes from 0 to 6, through different transfer stops.",
            ),
        ],
    }


if __name__ == "__main__":
    assert valid(full, 13) and objective(full, 13, "out") == 3
    assert valid(hubs(3), 3) and objective(hubs(3), 3, "out") == 1
    assert shortest(7, "out")[0] == 2
    print("EE-155, thirteen stops", full)
    for n in range(3, 11 if "--large" in sys.argv else 10):
        row = []
        for mode, k in (("total", 1), ("capacity", 1), ("size", 2)):
            assert valid(hubs(n, k), n, k)
            v, seen, E = shortest(n, mode, k)
            assert valid(E, n, k) and objective(E, n, mode) == v
            if k == 2:
                assert closures(E, n)
            row.append(v)
        print("EE-153/154/156, n, miles, peak, closure-safe size", n, row)
        if n >= 7:
            assert row == [[16, 3, 14], [23, 4, 18], [30, 4, 22], [38, 6, 26]][n - 7]
    assert closures([(i, j) for i, j in combinations(range(7), 2) if j - i in (1, 2, 4)], 7)
