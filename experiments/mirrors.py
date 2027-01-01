"""Mirror circuits and boundary beams. Use --large for all exact checks and longer sampling."""
import argparse
from fractions import Fraction as F
from random import Random
from statistics import mean, stdev
from collections import Counter


def border(n):
    return (
        [(j, 0) for j in range(n)]
        + [(i * n + n - 1, 1) for i in range(n)]
        + [(n * n - j - 1, 2) for j in range(n)]
        + [((n - i - 1) * n, 3) for i in range(n)]
    )


def trace(n, w, p):
    x, s = p
    arcs = []
    while True:
        t = s ^ (1 if w >> x & 1 else 3)
        arcs.append((x, s, t))
        if (
            (t == 0 and x < n)
            or (t == 1 and x % n == n - 1)
            or (t == 2 and x >= n * (n - 1))
            or (t == 3 and x % n == 0)
        ):
            return arcs, (x, t)
        x += (-n, 1, n, -1)[t]
        s = t ^ 2
        if (x, s) == p:
            return arcs, None


def parts(n, w):
    seen = set()
    arcs = []
    loops = []
    for p in border(n):
        if p in seen:
            continue
        seq, q = trace(n, w, p)
        for x, s, t in seq:
            seen.add((x, s))
            seen.add((x, t))
        arcs.append((p, q, len(seq)))
    for x in range(n * n):
        for side in [0, 2]:
            if (x, side) in seen:
                continue
            seq, q = trace(n, w, (x, side))
            assert q is None
            for y, s, t in seq:
                seen.add((y, s))
                seen.add((y, t))
            loops.append(len(seq))
    return arcs, loops


def bits(n, w):
    return "/".join("".join(str(w >> (i * n + j) & 1) for j in range(n)) for i in range(n))


def sole(n, k):
    w = sum(1 << i for i in range(n * n) if (i // n + i % n) % 2)
    faces = sorted(
        ((i, j) for i in range(n - 1) for j in range(n - 1) if not (i + j) % 2),
        key=lambda p: max(p),
    )
    for i, j in faces[1:k]:
        w ^= 1 << ((i + int(i == 0)) * n + j + int(j == 0))
    for i, j in reversed(faces[k:]):
        w ^= 1 << ((i + 1) * n + j + 1)
    return w


from collections import defaultdict


def polynomial(n):
    def canon(z):
        d = {0: 0}
        return tuple(d.setdefault(x, len(d)) for x in z)

    # Each loop variable is encoded in a digit in base 2^(n*n+1).
    h = n * n + 1
    dp = {(0,) * (n + 1): 1}

    def release(z):
        if z[0]:
            a = z[0]
            z = [x if x != a else 0 for x in z]
        return canon(z)

    for i in range(n):
        for j in range(1, n + 1):
            new = defaultdict(int)
            for s, v in dp.items():
                a = s[0]
                b = s[j]
                z = list(s)
                z[0], z[j] = b, a
                new[release(z) if j == n else canon(z)] += v
                z = list(s)
                loop = a == b and a > 0
                if a != b:
                    z = [min(a, b) if x in (a, b) else x for x in z]
                z[0] = z[j] = max(z) + 1
                new[release(z) if j == n else canon(z)] += v << h if loop else v
            dp = new
    a = sum(dp.values())
    ans = []
    while a:
        ans.append(a % 2**h)
        a >>= h
    assert sum(ans) == 2 ** (n * n)
    return ans


def quick(n):
    return 0 if n % 2 else (1 << ((n // 2 - 1) * (n + 1))) + (1 << ((n // 2) * (n + 1)))


def exposed(n, w):
    seen = set()
    s = 0
    for p in border(n):
        if p in seen:
            continue
        a, q = trace(n, w, p)
        seen.add(q)
        s += len(a)
    return s


def display(n, w, highlight="loops"):
    route = [[0, 0] for _ in range(n * n)]

    def color(arcs, c):
        for x, s, t in arcs:
            route[x][(t if s % 2 else s) // 2] = c

    for x in range(n * n):
        for s in [0, 2]:
            a, q = trace(n, w, (x, s))
            if q is None:
                color(a, 1)
    if highlight == "long":
        choices = [trace(n, w, p)[0] for p in border(n)]
        color(max(choices, key=len), 2)
    return ["mirrors", bits(n, w).split("/"), route]


def examples():
    return {
        249: [
            (
                "Little circuits",
                display(4, int("0101101001011010", 2)),
                "Five gold circuits have length four each.",
            ),
            (
                "Join the first three",
                display(4, sole(4, 3)),
                "A 12-arc circuit remains. The other paths reach the boundary.",
            ),
            (
                "Use all five",
                display(4, sole(4, 5)),
                "One gold path now accounts for 20 of the 32 arcs.",
            ),
        ],
        250: [
            (
                "Parallel zigzags",
                display(4, 0, "long"),
                "The highlighted route crosses seven tiles.",
            ),
            (
                "Two central switches",
                display(4, quick(4), "long"),
                "Every ray now escapes within six visits. One of the longest is highlighted.",
            ),
        ],
        251: [
            (
                "Side three",
                ["bars", polynomial(3), list("012"), [1]],
                "Exactly 120 boards have one closed loop.",
            ),
            (
                "Side four",
                ["bars", polynomial(4), list("012345"), [1]],
                "The number drops from 48 at four circuits to 1 at five circuits.",
            ),
        ],
        252: [
            (
                "A room with a blind spot",
                display(2, 6),
                "Four of the eight arcs are sealed off in gold.",
            ),
            (
                "Open the room",
                display(2, 7),
                "Flip the first tile and the entire room can be traced from outside.",
            ),
        ],
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    big = p.parse_args().large
    for n in range(1, 22 if big else 10):
        U = ((n - 1) ** 2 + 1) // 2
        for k in range(1, U + 1):
            assert parts(n, sole(n, k))[1] == [4 * k]
        a, b = parts(n, quick(n))
        M = 2 * n - 2 + n % 2
        assert not b and max(x[-1] for x in a) == M
        if n <= 4:
            dist = Counter()
            best = 2 * n * n
            spec = set()
            total = 0
            for w in range(1 << (n * n)):
                a, b = parts(n, w)
                assert sum(x[-1] for x in a) + sum(b) == 2 * n * n
                if not b:
                    best = min(best, max(x[-1] for x in a))
                if len(b) == 1:
                    spec.add(b[0])
                dist[len(b)] += 1
                total += 2 * n * n - sum(b)
            assert spec == set(range(4, 4 * U + 1, 4)) and best == M
            assert [dist[i] for i in range(len(dist))] == polynomial(n)
            means = [0, 2, F(31, 4), F(135, 8), F(476875, 16384)]
            assert F(total, 2 ** (n * n)) == means[n]
            print(
                "EE-249 to 252 exact",
                n,
                sorted(spec),
                best,
                "loop histogram",
                sorted(dist.items()),
                "M",
                F(total, 2 ** (n * n)),
            )
    print("EE-249,250 constructions checked through", n)
    for n in range(1, 12 if big else 9):
        a = polynomial(n)
        assert all(x * x > p * q for p, x, q in zip(a, a[1:], a[2:]))
        print("EE-251", n, "number of coefficients", len(a), "last coefficient", a[-1])
    rng = Random(63)
    for n in [8, 16, 32, 64, 128] if big else [8, 16, 32]:
        v = [
            exposed(n, rng.getrandbits(n * n))
            for _ in range((300 if n <= 64 else 100) if big else 40)
        ]
        print(
            "EE-252 sample",
            n,
            len(v),
            "trials, M",
            mean(v),
            "standard error",
            stdev(v) / len(v) ** 0.5,
            "scaled fraction",
            mean(v) / (2 * n**1.75),
        )
