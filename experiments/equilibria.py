"""EE-293–296. Use --large to reproduce all counts and the seeded samples."""
import argparse
from collections import Counter
from itertools import combinations, product
from random import Random
from math import gcd


def strategy(a):
    # Maximize sum x subject to (2J+A)x <= 1, x>=0.
    # Fraction-free tableau, implicit basic columns. Bland's rule.
    # At an optimum sum x = 1/2: security attains this, and multiplying
    # the inequalities by x gives 2(sum x)^2 <= sum x by skew symmetry.
    n = len(a)
    rows = [[z + 2 for z in row] + [1] for row in a] + [[-1] * n + [0]]
    basic = list(range(n, 2 * n))
    free = list(range(n))
    scale = 1
    while True:
        j = min((j for j in range(n) if rows[n][j] < 0), key=lambda j: free[j], default=None)
        if j is None:
            break
        k = None
        for i, r in enumerate(rows[:-1]):
            if r[j] <= 0:
                continue
            if k is None or (r[-1] * rows[k][j], basic[i]) < (rows[k][-1] * r[j], basic[k]):
                k = i
        assert k is not None
        pivot = rows[k]
        u = pivot[j]
        for i, r in enumerate(rows):
            if i == k:
                continue
            rows[i] = [(u * b - r[j] * c) // scale for b, c in zip(r, pivot)]
            rows[i][j] = -r[j]
        pivot[j] = scale
        basic[k], free[j] = free[j], basic[k]
        scale = u
    w = [0] * n
    for i, k in enumerate(basic):
        if k < n:
            w[k] = rows[i][-1]
    d = gcd(*w)
    w = [z // d for z in w]
    assert min(w) >= 0 and sum(w) > 0
    assert all(sum(b * c for b, c in zip(r, w)) <= 0 for r in a)
    return w


def random_game(n, rng):
    a = [[0] * n for _ in range(n)]
    for i in range(n):
        for j in range(i):
            a[i][j] = rng.choice([1, -1])
            a[j][i] = -a[i][j]
    return a


def switch(a, j):
    return [[-c if (i == j) != (k == j) else c for k, c in enumerate(r)] for i, r in enumerate(a)]


def mass(w):
    return sum(t * t for t in w) / sum(w) ** 2


def regular(n, steps=None):
    if steps is None:
        steps = set(range(1, (n + 1) // 2))
    return [
        [0 if i == j else 1 if (j - i) % n in steps else -1 for j in range(n)] for i in range(n)
    ]


def flip(a, i, j):
    b = [row[:] for row in a]
    b[i][j] *= -1
    b[j][i] *= -1
    return b


def good(a):
    # Count original winners with a complementary rival beating them.
    return sum(
        any(
            a[j][i] == 1 and all(a[i][k] != a[j][k] for k in range(len(a)) if k != j and k != i)
            for j in range(len(a))
        )
        for i in range(len(a))
    )


def regulars(n):
    m = n // 2
    a = [[0] * n for _ in range(n)]

    # fix vertex zero
    def dfs(i):
        if i == n:
            yield a
            return
        t = m - a[i][:i].count(1)
        if not 0 <= t <= n - 1 - i:
            return
        for wins in combinations(range(i + 1, n), t) if i else [tuple(range(1, m + 1))]:
            for j in range(i + 1, n):
                a[i][j] = 1 if j in wins else -1
                a[j][i] = -a[i][j]
            if all(
                a[j][: i + 1].count(1) <= m and a[j][: i + 1].count(-1) <= m
                for j in range(i + 1, n)
            ):
                yield from dfs(i + 1)

    yield from dfs(0)


def good_direct(a):
    n = len(a)
    total = 0
    for i, j in combinations(range(n), 2):
        w = strategy(flip(a, i, j))
        total += max(w) == 1
    return total


def cyclic(n):
    best = n
    for T in product([1, -1], repeat=n // 2 - 1):
        steps = [1] + [(i + 2) * x % n for i, x in enumerate(T)]
        a = regular(n, set(steps))
        for k in steps:
            w = strategy(flip(a, 0, k))
            best = min(best, n - w.count(0))
    return best


def examples():
    return {
        293: [
            (
                "A seven-move carousel",
                ["bars", [1] * 7, [str(i) for i in range(7)]],
                "Each move beats the next three around the circle. Unit weights give every opposing move score zero.",
            ),
            (
                "Two now beats zero",
                ["bars", [0, 1, 1, 1, 0, 1, 1], [str(i) for i in range(7)]],
                "Retain equal weights on five moves. Both excluded moves score −1 against that unnormalized list.",
            ),
        ],
        294: [
            (
                "Weights after the upset",
                ["bars", [0, 1, 3, 1, 0, 0, 3, 1, 0, 1, 1], [str(i) for i in range(11)], [2, 6]],
                "Seven moves remain active. Move six shares the largest weight with the upset winner.",
            ),
            (
                "Opposing scores",
                ["bars", [-1, 0, 0, 0, -1, -1, 0, 0, -3, 0, 0], [str(i) for i in range(11)]],
                "Every score is nonpositive, with equality on the seven active moves.",
            ),
        ],
        295: [
            (
                "Three moves, eight games",
                ["bars", [6, 2], ["winner", "cycle"]],
                "Six tournaments have a champion. The other two require uniform play on the cycle.",
            ),
            (
                "Collision probability",
                ["bars", [1, 1 / 3, 5 / 6], ["winner", "cycle", "mean"]],
                "Weight the first two bars by six and two. The resulting mean is five sixths.",
            ),
        ],
        296: [
            (
                "Support in the cycle",
                ["ribbon", ["012"]],
                "Each move beats one other. The secure strategy uses all three.",
            ),
            (
                "Reverse every result at zero",
                ["ribbon", ["012", " 1 "]],
                "One still beats two and now beats zero. Two moves have left the support.",
            ),
        ],
    }


def run(large):
    for n in [7, 9] if large else [7]:
        h = Counter()
        for i, a in enumerate(regulars(n)):
            c = good(a) * (n // 2)
            if n <= 7 or i < 12:
                assert good_direct(a) == c
            h[c] += 1
        assert sorted(h) == ([0, 9, 21] if n == 7 else [0, 4, 8, 12, 20, 36])
        assert sum(h.values()) == (132 if n == 7 else 46144)
        print("EE-293", n, sorted(h.items()))
    for n, target in zip(range(5, 22 if large else 12, 2), [3, 5, 7, 7, 9, 11, 13, 17, 15]):
        x = cyclic(n)
        assert x == target
        print("EE-294", n, x)
    assert strategy(flip(regular(11, {1, 2, 3, 4, 6}), 0, 2)) == [0, 1, 3, 1, 0, 0, 3, 1, 0, 1, 1]
    rng = Random(202701)
    for n, k in [(3, 400), (7, 500), (13, 350), (21, 150), (31, 80)]:
        if not large:
            k = 12
        s = []
        h = []
        for _ in range(k):
            a = random_game(n, rng)
            w = strategy(a)
            u = strategy(switch(a, 0))
            s.append(n * mass(w))
            h.append(sum((x > 0) != (y > 0) for x, y in zip(w, u)))
        print("EE-295,296", n, "games", k, "means", sum(s) / k, sum(h) / k)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--large", action="store_true")
    run(parser.parse_args().large)
