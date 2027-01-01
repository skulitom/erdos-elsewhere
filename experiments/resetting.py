"""EE-373 to EE-376. Exact breadth-first searches. Use --large through n=19, 65 and 10 respectively."""
import argparse
from collections import deque


def reverse(n, d, kind):
    # Backward preimages, starting at all possible common destinations.
    full = (1 << n) - 1
    a = 1 | (1 << d)
    b = 1 << ((d + 1) % n)
    q = deque(1 << j for j in range(n))
    dist = {m: 0 for m in q}
    amount = {m: 1 for m in q}
    while q:
        u = q.popleft()
        if u == full:
            return dist[u], amount[u]
        r = (u >> 1) | ((u & 1) << (n - 1))
        v = u & ~a
        if u & 2:
            v |= 1
        if u & (2 if kind == 0 else b):
            v |= 1 << d
        for m in [r, v]:
            if m not in dist:
                dist[m] = dist[u] + 1
                amount[m] = amount[u]
                q.append(m)
            elif dist[m] == dist[u] + 1:
                amount[m] += amount[u]
    return None


def robust(n, t):
    full = (1 << n) - 1

    def effect(u, j):
        if not j:
            return ((u << 1) & full) | (u >> (n - 1))
        v = u
        for i, k in t:
            v &= ~(1 << i)
        for i, k in t:
            if u >> i & 1:
                v |= 1 << k
        return v

    root = (full, 0)
    Q = deque([root])
    H = {root: ""}
    while Q:
        u, v = Q.popleft()
        q = u | v
        if q & (q - 1) == 0:
            return H[u, v]
        for j in (0, 1):
            child = (effect(u, j), effect(v, j) | u)
            if child not in H:
                H[child] = H[u, v] + "AB"[j]
                Q.append(child)


def result(n, d, w):
    u = list(range(n))
    for c in w:
        if c == "A":
            u = [(i + 1) % n for i in u]
        else:
            u = [1 if i == 0 else d - 1 if i == d else i for i in u]
    return set(u)


def deletion(n, d):
    w = "B" + "ABB" * (n - 2)
    least = robust(n, [(0, 1), (d, d - 1)])
    assert len(least) == len(w) == 3 * n - 5
    assert result(n, d, w) == {d - 1}
    assert all(result(n, d, w[:j] + w[j + 1 :]) == {d - 1} for j in range(len(w)))


def study(n):
    results = {d: reverse(n, d, 0) for d in range(2, n)}
    t = (n - 1) * (n - 2) // 2 + (n % 2 == 0)
    assert max(x for x, c in results.values()) == results[n // 2 + 1][0] == t
    pick = max(results, key=lambda j: results[j][1])
    print("n", n, "largest length", t, "most choices at", pick, "length/count", results[pick])
    if n >= 15:
        assert results[pick][1] ** 3 >= 2**n


def ring(n, d, v):
    return [
        "circle",
        list(map(str, range(n))),
        [[i, j, 2] for i, j in ((0, 1), (d, 1))],
        [0 if i in v else 3 for i in range(n)],
    ]


def examples():
    return {
        373: [
            (
                "First B",
                ring(7, 4, [1, 2, 3, 5, 6]),
                "Teal states remain possible. The red edges show what B does.",
            ),
            (
                "After six As and B",
                ring(7, 4, [1, 2, 5]),
                "Repeat the seven-letter block once more to reach state 1.",
            ),
        ],
        374: [
            (
                "Two shortest words",
                ["ribbon", ["BAAAABAABAAAAB", "BAABAAAABAAAAB"]],
                "Two blocks exchange lengths on a seven-state dial.",
            ),
            (
                "Highest count",
                ["bars", [25, 75, 88, 165, 541, 616], list(map(str, range(14, 20)))],
                "Number of shortest words at the most prolific d for each n.",
            ),
        ],
        375: [
            (
                "Odd dial",
                ["bars", [reverse(9, d, 1)[1] for d in range(1, 5)], list("1234")],
                "One shortest word at every smaller separation on nine states.",
            ),
            (
                "Even dial",
                ["bars", [reverse(10, d, 1)[1] for d in range(1, 5)], list("1234")],
                "Each increment of the separation costs two words.",
            ),
        ],
        376: [
            (
                "Planned and missed",
                ["ribbon", ["BABBABBABB", "BABB BBABB", "BABBA BABB"]],
                "The two blanks mark a missed A or B. All three readings end at 2.",
            ),
            (
                "Shortest lengths",
                ["bars", [3 * n - 5 for n in range(4, 11)], list(map(str, range(4, 11)))],
                "The deletion requirement gives the same optimum at every tested separation.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    big = parser.parse_args().large
    for n in range(5, 20 if big else 13):
        study(n)
    for n in range(3, 66 if big else 16):
        for d in range(1, (n + 1) // 2):
            length, count = reverse(n, d, 1)
            assert count == (1 if n % 2 else n + 1 - 2 * d)
    print("parity counts through", n)
    for n in range(4, 11 if big else 9):
        for d in range(2, n):
            deletion(n, d)
    print("all single losses through", n)
