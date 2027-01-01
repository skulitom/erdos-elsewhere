"""Coverings by seeds of increasing radii, EE-113 through EE-116."""
from itertools import permutations
from collections import Counter
from random import Random
from math import exp, log
from functools import cache
from math import isqrt


def robust(k, d):
    n = k * k // 2

    @cache
    def ok(U, a, b, x, y):
        if not U:
            return () if x == y == n else None
        left = x <= y
        w = x if left else y
        other = b if left else a
        for i in range(k - 1, -1, -1):
            if (1 << i) & U and (x == y or abs(i - other) >= d) and w + 2 * i + 1 <= n:
                z = (
                    ok(U ^ (1 << i), i, b, w + 2 * i + 1, y)
                    if left
                    else ok(U ^ (1 << i), a, i, x, w + 2 * i + 1)
                )
                if z != None:
                    return ((int(not left), w, i),) + z
        return None

    r = ok((1 << k) - 1, -1, -1, 0, 0)
    ok.cache_clear()
    return r


def upper(k):
    return k - 1 - isqrt(k * k // 2 - 1)


def calendar(k, n):
    rows = [
        [
            sum(
                1 << (n * r + x)
                for r in range(k)
                for x in range(n)
                if min((y - x) % n, (x - y) % n) <= (i + r) % k
            )
            for y in range(n)
        ]
        for i in range(k)
    ]

    @cache
    def ok(i, S):
        if not S:
            return (0,) * (k - i)
        if i == k or S.bit_count() > (k - i) * k * k:
            return
        for y in sorted(
            range(n // 2 + 1 if i == 1 else n),
            key=lambda x: (S & rows[i][x]).bit_count(),
            reverse=True,
        ):
            v = ok(i + 1, S & ~rows[i][y])
            if v != None:
                return (y,) + v

    p = ok(1, ((1 << (n * k)) - 1) ^ rows[0][0])
    ok.cache_clear()
    if p != None:
        return (0,) + p


def diamonds(k, n):
    points = range(n * n)

    def dist(x, y):
        return min((x - y) % n, (y - x) % n)

    balls = [
        [
            sum(1 << x for x in points if dist(x % n, c % n) + dist(x // n, c // n) <= i)
            for c in points
        ]
        for i in range(k)
    ]

    def ok(i, M):
        if not M:
            return (0,) * (i + 1)
        if 3 * M.bit_count() > 2 * (i + 1) ** 3 + i + 1:
            return
        choices = (
            [0]
            if i == k - 1
            else (
                [y * n + x for y in range(n // 2 + 1) for x in range(y + 1)]
                if i == k - 2
                else points
            )
        )
        for c in sorted(choices, key=lambda c: (M & balls[i][c]).bit_count(), reverse=True):
            s = ok(i - 1, M & ~balls[i][c])
            if s != None:
                return s + (c,)

    return ok(k - 1, (1 << (n * n)) - 1)


def cd(a, b, n):
    return min((a - b) % n, (b - a) % n)


def gap(p, n):
    # Split wrapped intervals before merging their linear pieces.
    parts = []
    for i, c in enumerate(p):
        if 2 * i + 1 >= n:
            return 0
        a, b = (c - i) % n, (c + i) % n
        if a > b:
            parts.extend([(a, n - 1), (0, b)])
        else:
            parts.append((a, b))
    parts.sort()
    end = parts[0][1]
    best = 0
    for a, b in parts[1:]:
        best = max(best, a - end - 1)
        end = max(end, b)
    return max(best, n + parts[0][0] - end - 1)


def verify_rows(k, d, t):
    assert sorted(i for _, _, i in t) == list(range(k))
    for x in range(k * k // 2):
        a, b = [i for _, w, i in t if w <= x <= w + 2 * i]
        assert abs(a - b) >= d


def histogram(n, k):
    return Counter(gap(p, n) for p in permutations(range(n), k))


def examples():
    t = robust(8, 2)

    def strips(omit):
        return [
            "segments",
            [
                [[x, x + 2 * i + 1, i % 5, str(i)] for a, x, i in t if a == j and i not in omit]
                for j in range(2)
            ],
            ["A", "B"],
        ]

    def season(r):
        p = [0, 8, 16] * 2
        return [
            "grid",
            [
                "".join(
                    "O" if c == x else "*" if cd(x, c, 24) <= (i + r) % 6 else "."
                    for x in range(24)
                )
                for i, c in enumerate(p)
            ],
        ]

    def torus(num):
        p = [29, 17, 105, 63, 59, 0]

        def color(x, y):
            count = sum(
                cd(x, c % 11, 11) + cd(y, c // 11, 11) <= i for i, c in enumerate(p) if i >= 6 - num
            )
            return (
                "O"
                if y * 11 + x in p[6 - num :]
                else "."
                if count == 0
                else "*"
                if count == 1
                else "+"
            )

        return ["grid", ["".join(color(x, y) for x in range(11)) for y in range(11)]]

    def summary(k):
        H = histogram(10, k)
        return [
            "bars",
            [round(100 * H[i] / sum(H.values()), 2) for i in range(max(H) + 1)],
            [str(i) for i in range(max(H) + 1)],
            [0],
        ]

    return {
        113: [
            (
                "Two tilings",
                strips([]),
                "Read the segments as patches and the numbers as their radii. Each of the 32 columns is covered twice.",
            ),
            (
                "Two missed days",
                strips([5, 6]),
                "Remove the plantings of radii five and six. Every gap in one row lies inside a patch in the other.",
            ),
        ],
        114: [
            (
                "Six days",
                season(0),
                "A row shows the reach of one seed on a 24-site cycle. The first and fourth seeds share a center. Every column is covered.",
            ),
            (
                "Shift the start",
                season(2),
                "Shift the ages forward by two days modulo six. The longest row changes, yet the union still fills all 24 columns.",
            ),
        ],
        115: [
            (
                "Largest three",
                torus(3),
                "Patches wrap across the edges. Circles mark their centers, gold cells have multiple coverage, dark cells need another seed.",
            ),
            (
                "All six",
                torus(6),
                "Adding the three smaller patches closes the remaining holes on the 11 by 11 torus.",
            ),
        ],
        116: [
            (
                "Three seeds",
                summary(3),
                "Exact percentages by longest bare run on ten sites. Three patches can cover at most nine sites.",
            ),
            (
                "Four seeds",
                summary(4),
                "The highlighted bar at zero now counts complete covers. All ordered choices of four distinct centers are equally likely.",
            ),
        ],
    }


if __name__ == "__main__":
    for k in range(4, 17, 2):
        d = upper(k)
        p = robust(k, d)
        assert 2 * (k - d) ** 2 >= k * k > 2 * (k - d - 1) ** 2
        verify_rows(k, d, p)
        print("EE-113, k and outage", k, d)
    for k in range(2, 7):
        n = [4, 6, 12, 15, 24][k - 2]
        p = calendar(k, n)
        assert all(
            any(cd(x, c, n) <= (i + r) % k for i, c in enumerate(p))
            for r in range(k)
            for x in range(n)
        )
        print("EE-114, covered", k, n, p)
    for k in range(2, 7):
        n = isqrt((2 * k**3 + k) // 3)
        while not (p := diamonds(k, n)):
            n -= 1
        assert n == [2, 4, 6, 8, 11][k - 2]
        print("EE-115, maximum", k, n, p)
    for k in (3, 4):
        h = histogram(10, k)
        assert h == Counter(
            max(
                min(
                    (x - a) % 10
                    for a in range(10)
                    if any(cd(a, c, 10) <= i for i, c in enumerate(p))
                )
                for x in range(10)
            )
            for p in permutations(range(10), k)
        )
        print("EE-116, ten sites", k, h)
    rng = Random(116)
    for k in (40, 160, 640):
        n = round(k * k / log(k))
        samples = [k * gap(rng.sample(range(n), k), n) / n for _ in range(1200)]
        for x in (0, 1, 2):
            print(
                "k, x, empirical, limiting forecast for lambda=1",
                k,
                x,
                sum(y <= x for y in samples) / len(samples),
                exp(-exp(-x)),
            )
