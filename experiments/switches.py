"""Drift cancellation with signs, clearing the positive denominator 100^(n-1)."""
import argparse
from collections import defaultdict
from itertools import combinations


def half(k, m):
    # Gray order so only one contribution changes between words.
    cols = [[(2 * (m - i) - 1) ** p for p in range(k + 1)] for i in range(m)]
    x = [-sum(u[p] for u in cols) for p in range(k + 1)]
    yield tuple(x), 0
    for i in range(1, 1 << m):
        b = i ^ (i >> 1)
        u = cols[(i & -i).bit_length() - 1]
        inc = 2 if b & (i & -i) else -2
        x = [a + inc * t for a, t in zip(x, u)]
        yield tuple(x), b


def trials(n, k):
    m = n // 2
    D = defaultdict(list)
    for z, b in half(k, m):
        if b & 1:
            D[z].append(b)
    for z, b in half(k, m):
        key = tuple(t if i % 2 else -t for i, t in enumerate(z))
        if key in D:
            right = int(bin(b)[2:].zfill(m)[::-1], 2) << m
            for left in D[key]:
                yield left | right


def word(mask, n):
    return "".join("A" if mask >> i & 1 else "B" for i in range(n))


def study(n, k, ms):
    best = {}
    count = 0
    d = 999
    for mask in trials(n, k):
        count += 1
        C = tuple(
            n - j - 2 * (((mask ^ (mask >> j)) % 2 ** (n - j)).bit_count()) for j in range(1, n)
        )
        d = min(d, (n - 1 + C[0]) // 2)
        for x, w in ms.items():
            v = sum(a * b for a, b in zip(w, C))
            if x not in best or v < best[x][0]:
                best[x] = (v, {C}, [mask])
            elif v == best[x][0]:
                best[x][1].add(C)
                best[x][2].append(mask)
    print("designs", n, k, count, d)
    seen = {}
    for x, (v, C, U) in best.items():
        assert len(C) == 1
        seen.setdefault((word(U[0], n), len(U)), []).append(x)
    for (w, c), X in seen.items():
        print(w, c, X[0], X[-1])
    return seen


def weights(n, xx):
    return {x: [x**j * 100 ** (n - 1 - j) for j in range(1, n)] for x in xx}


def sparse(bound):
    # First sign +1. Internal exponents are the repeat boundaries.
    # Even length follows from the zeroth moment.
    tested = 0
    for k in range(5):
        last = 1 if k % 2 else -1
        for E in combinations(range(1, bound), k):
            a = [-2 if (i + j) % 2 == 0 else 2 for j, i in enumerate(E)]
            if 1 + sum(a) + last:
                continue
            n = -last * sum(i * v for i, v in zip(E, a))
            if n <= max(E, default=0) or n > bound or n % 2:
                continue
            tested += 1
            assert any(sum(v * i**d for i, v in zip(E, a)) + last * n**d for d in (2, 3))
    print("no designs with at most four repeats through", bound, "sparse candidates", tested)


def canonical(s):
    return min(
        s,
        s[::-1],
        s.translate(str.maketrans("AB", "BA")),
        s[::-1].translate(str.maketrans("AB", "BA")),
    )


def features(s):
    v = [1 if c == "A" else -1 for c in s]
    return [sum(x * y for x, y in zip(v, v[j:])) for j in range(1, 6)]


winners = [
    "ABABABABBABBABAABABAABABAABABBABBABABABA",
    "ABABBABABABABAABABABABABBAABBABABAABBAAB",
    "ABABBAABBABABABABAABBAABABABABABBAABBABA",
]


def examples():
    def ribbon(s):
        return ["ribbon", [s]]

    def bars(s):
        return ["bars", features(s), list("12345"), [0]]

    a = "ABABBABA"
    b = "ABABBABABABAABAB"
    c = "ABBABAABBAABABBA"
    return {
        441: [
            (
                "An alternating start",
                ribbon("ABABABAB"),
                "Straight alternation has a nonzero linear moment.",
            ),
            (
                "Reverse at halfway",
                ribbon(a),
                "The two halves cancel the slope. The only repeated letter sits at the join.",
            ),
        ],
        442: [
            (
                "Pair orientations",
                ribbon("AABBBBAA"),
                "A stands for an AB pair and B for a BA pair.",
            ),
            (
                "All sixteen readings",
                ribbon(b),
                "Two repeats allow exact cancellation of the first three moments.",
            ),
        ],
        443: [
            (
                "Cubic balance",
                ribbon(c),
                "This word has vanishing moments of degrees zero to three.",
            ),
            (
                "Five missed switches",
                [
                    "bars",
                    [int(a == b) for a, b in zip(c, c[1:])],
                    [str(i) if i % 2 == 0 else "" for i in range(1, len(c))],
                    [],
                ],
                "A unit bar marks two identical neighboring settings.",
            ),
        ],
        444: [
            (t, bars(s), "The first five lag coefficients. " + caption)
            for t, s, caption in zip(
                ["Low correlation", "Middle range", "High correlation"],
                winners,
                ["This word wins at 0.25.", "This word wins at 0.50.", "This word wins at 0.75."],
            )
        ],
    }


def main(large):
    for k, ns in [
        (1, [4, 8, 12, 16, 20, 24] if large else [4, 8, 12, 16]),
        (2, [8, 16, 24, 32] if large else [8, 16]),
    ]:
        for n in ns:
            X = study(n, k, weights(n, [1, 10, 25, 50, 75, 90, 99]))
            want = (
                "AB" * (n // 4) + "BA" * (n // 4)
                if k == 1
                else "AB" * (n // 8) + "BA" * (n // 4) + "AB" * (n // 8)
            )
            assert list(X) == [(want, 1)]
    sparse(72 if large else 36)
    study(16, 3, weights(16, [25, 50, 75]))
    if large:
        X = study(40, 3, weights(40, range(1, 100)))
        assert [canonical(s) for s, c in X] == [canonical(s) for s in winners]
        assert list(X.values()) == [list(range(1, 33)), list(range(33, 65)), list(range(65, 100))]


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    main(p.parse_args().large)
