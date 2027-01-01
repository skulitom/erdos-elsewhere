"""EE-281–284. Add --large to repeat the full ranges, including the larger graphs."""
import argparse
import itertools
from collections import Counter
from functools import lru_cache


@lru_cache(None)
def moves(s, m):
    return tuple(steps(s, m))


def steps(s, m):
    if 0 not in s:
        yield 0, tuple(i - 1 for i in s)
    else:
        for a in range(1, m + 1):
            if a not in s:
                yield a, tuple(sorted([i - 1 for i in s[1:]] + [a - 1]))


states = list(itertools.combinations(range(4), 2))


def transitions(quiet):
    return [
        [int(any(z == y and (a == 0) == quiet for a, z in moves(x, 4))) for y in states]
        for x in states
    ]


def mul(a, b):
    return [[sum(x * y for x, y in zip(row, col)) for col in zip(*b)] for row in a]


def trace(a):
    return sum(row[i] for i, row in enumerate(a))


def gaps(n):
    a = transitions(False)
    g = [None, transitions(True)]
    for i in range(1, n):
        g.append(mul(g[-1], a))
    return g


def search(n, k, g):
    def dfs(left, count, xs, p):
        if count == 1:
            if left < xs[0]:
                return
            yield sum(p[i][j] * g[left][j][i] for i in range(6) for j in range(6)), tuple(
                xs + [left]
            )
        else:
            for d in range(xs[0], left - (count - 1) * xs[0] + 1):
                yield from dfs(left - d, count - 1, xs + [d], mul(p, g[d]))

    for first in range(1, n // k + 1):
        yield from dfs(n - first, k - 1, [first], g[first])


def target(n, k, g):
    x = g[n - 4 * (k - 1)]
    for j in range(k - 1):
        x = mul(x, g[4])
    return trace(x)


def single(a):
    n = len(a)
    i = 1
    seen = set()
    while i not in seen:
        seen.add(i)
        i = (i + a[i]) % n
    return len(seen) == n - 1


def low(n, k):
    used = {0}
    c = [0]
    s = {0}

    def dfs(i):
        if i == n:
            if single(c):
                yield c[:]
            return
        # After leaving zero, the remaining heights and the endpoints
        # 0 and c[-1] must still be connected by jumps of size at most k.
        if i > 1 and not any(x not in used for x in range(1, k + 1)):
            return
        lo = max(c[-1] - k, 1)
        hi = min(n - 1, c[-1] + k, (n - i) * k)
        for a in range(lo, hi + 1):
            if a in used:
                continue
            y = (i + a) % n
            if y in s:
                continue
            if i < n - 1:
                x = y
                while x < i:
                    x = (x + c[x]) % n
                if x == i:
                    continue
            used.add(a)
            s.add(y)
            c.append(a)
            yield from dfs(i + 1)
            used.remove(a)
            s.remove(y)
            c.pop()

    return dfs(1)


def histograms(N, b, m):
    # Each (state, number of rests) is counted separately. Record
    # returns to the starting state after every possible period.
    tables = [Counter() for _ in range(N + 1)]
    for x in itertools.combinations(range(m), b):
        d = Counter({(x, 0): 1})
        for n in range(1, N + 1):
            e = Counter()
            for (y, k), c in d.items():
                for a, z in moves(y, m):
                    e[z, k + (a == 0)] += c
            d = e
            for (y, k), c in d.items():
                if y == x:
                    tables[n][k] += c
    return tables


def adj(w, m):
    n = len(w)
    for i, a in enumerate(w):
        j = (i + 1) % n
        b = w[j]
        if a and b < m:
            v = list(w)
            v[i] = b + 1
            v[j] = a - 1
            yield tuple(v)


def dist(x, m):
    d = {x: 0}
    q = [x]
    for y in q:
        for z in adj(y, m):
            if z not in d:
                d[z] = 1 + d[y]
                q.append(z)
    return d


def diameter(n, total):
    d = dist((2,) * n, 4)
    assert len(d) == total
    r = max(d.values())
    best = 0
    for x, dd in sorted(d.items(), key=lambda e: -e[1]):
        if dd + r <= best:
            break
        if x != min(x[i:] + x[:i] for i in range(n)):
            continue
        best = max(best, max(dist(x, 4).values()))
    return best


def examples():
    w = [0, 1, 5, 7, 2, 3, 8, 6, 4]
    circuit = [1, 2, 7, 4, 6, 5, 8, 3]
    g = gaps(12)

    def counts(n):
        return [
            "bars",
            [trace(mul(g[i], g[n - i])) for i in range(1, n // 2 + 1)],
            [str(i) for i in range(1, n // 2 + 1)],
            [3],
        ]

    return {
        281: [
            (
                "Changes at nine beats",
                ["bars", w, [str(i) for i in range(9)], [3, 4]],
                "The biggest change is from a seven-beat throw to a two-beat throw.",
            ),
            (
                "Follow the landings",
                [
                    "circle",
                    [str(i) for i in range(9)],
                    [[i, (i + w[i]) % 9, 0] for i in circuit],
                    [1] + [0] * 8,
                ],
                "Start at one. The orbit visits 2, 7, 4, 6, 5, 8 and 3 before returning.",
            ),
        ],
        282: [
            (
                "Ten beats, two rests",
                counts(10),
                "The bars count completions by the distance between the two rests. Four beats apart wins.",
            ),
            (
                "Twelve beats, two rests",
                counts(12),
                "The most distant pair allows 169 routines. A gap of four allows 186.",
            ),
        ],
        283: [
            (
                "Before averaging",
                ["bars", [11, 16, 6], ["0", "1", "2"]],
                "At length four, the most frequent number of rests is one.",
            ),
            (
                "Per rest set",
                ["bars", [11, 4, 1], ["0", "1", "2"]],
                "Divide by one, four and six placements. The middle entry squared is larger than the product of its neighbors.",
            ),
        ],
        284: [
            (
                "Exchange at the cut",
                ["ribbon", ["0404", "3401", "3131"]],
                "Read down. The last and first throws change together, then the middle two trade destinations.",
            ),
            (
                "The last four moves",
                ["ribbon", ["2411", "2420", "2330", "4130", "4400"]],
                "The path reaches 4400 after eight exchanges in total.",
            ),
        ],
    }


def run(large):
    for n, want in zip(range(3, 24 if large else 14, 2), [2, 3, 4, 5, 5, 5, 5, 6, 6, 5, 5]):
        for k in range(2, 7):
            w = next(low(n, k), None)
            if w:
                break
        assert w and k == want
        print("EE-281", n, k, w)
    g = gaps(44)
    for k, end in enumerate([44, 36, 30, 26] if large else [15, 15], 2):
        for n in range(4 * k, end + 1):
            assert max(search(n, k, g))[0] == target(n, k, g)
        print("EE-282", k, "through", end)
    for m in range(3, 7 if large else 5):
        for b in range(2, m):
            N = (80 if (b, m) == (2, 4) else 32) if large else 12
            rows = histograms(N, b, m)
            if (b, m) == (2, 4):
                special = rows
            for n in range(2, N + 1):
                r = rows[n]
                for k in range(1, n):
                    if r[k - 1] and r[k + 1]:
                        assert k * (n - k) * r[k] ** 2 > (k + 1) * (n - k + 1) * r[k - 1] * r[k + 1]
            print("EE-283", b, m, "through", N)
    for n, want in enumerate([8, 8, 12, 14, 16, 16, 20, 22, 24, 25, 28, 30], 4):
        if not large and n > 8:
            break
        d = diameter(n, sum(special[n].values()))
        assert d == want
        print("EE-284", n, d)
    assert dist((0, 4, 0, 4), 4)[4, 4, 0, 0] == 8


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--large", action="store_true")
    run(parser.parse_args().large)
