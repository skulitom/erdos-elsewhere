"""EE-405 to EE-408. Use --large for 17 gaps, weight samples through m=8 and the family at 242 gaps."""
import argparse
from itertools import combinations, accumulate
from collections import defaultdict
from math import prod


def profiles(n, S=(0, 1), H=(1,), w=""):
    if not n:
        yield w, S
        return
    for g in (1, 2):
        J = tuple(a + 2 * g * b for a, b in zip(H + (0,), S))
        T = (0,) + tuple(a + b for a, b in zip(J, S[1:] + (0,)))
        yield from profiles(n - 1, T, J, w + str(g))


def poly(w):
    s = [0, 1]
    h = [1]
    for d in map(int, w):
        h = [x + 2 * d * y for x, y in zip(h + [0], s)]
        s = [0] + [x + y for x, y in zip(h, s[1:] + [0])]
    return tuple(s)


def direct(w):
    pos = list(accumulate(map(int, w), initial=0))
    return (0,) + tuple(
        sum(prod(2 * (y - x) for x, y in zip(r, r[1:])) for r in combinations(pos, k))
        for k in range(1, len(pos) + 1)
    )


def survey(n):
    D = defaultdict(list)
    mx = -1
    mn = []
    Q = []
    for b in range(n + 1):
        w = "2" * (b // 2) + "1" * (n - b) + "2" * (b - b // 2)
        mn.append(poly(w))
    for w, p in profiles(n):
        if n <= 8:
            assert p == direct(w)
        D[p].append(w)
        b = w.count("2")
        assert all(x >= y for x, y in zip(p, mn[b]))
        if b * 2 == n:
            v = sum(p)
            if v > mx:
                mx = v
                Q = []
            if v == mx:
                Q.append(w)
    if n % 2 == 0:
        m = n // 2
        word = "12" * ((m + 1) // 2) + "21" * (m // 2)
        assert set(Q) == {word, word[::-1]}
    print(
        n,
        "gaps, largest family",
        max(map(len, D.values())),
        "best balanced designs",
        Q,
        "count",
        mx if Q else None,
    )


def winners(m):
    C = {p: w for w, p in profiles(2 * m) if w.count("1") == m}
    W = {}
    for a in [
        1,
        2,
        3,
        5,
        8,
        12,
        18,
        24,
        32,
        40,
        50,
        60,
        70,
        80,
        100,
        120,
        140,
        160,
        180,
        200,
        220,
        240,
        250,
        260,
        270,
        280,
        290,
        300,
        320,
        340,
        360,
        380,
        400,
        420,
        450,
        480,
        500,
        530,
        560,
        600,
        650,
        700,
        750,
        800,
        850,
        900,
        1000,
        1250,
        1500,
        2000,
        2500,
        3000,
        5000,
        10000,
    ]:

        def value(p):
            t = 0
            for j in range(len(p) - 1, -1, -1):
                t = t * a + p[j] * powers[len(p) - 1 - j]
            return t

        powers = [1000**j for j in range(2 * m + 2)]
        M = max(map(value, C))
        Q = [w for p, w in C.items() if value(p) == M]
        if len(Q) == 1:
            W.setdefault(min(Q[0], Q[0][::-1]), []).append(a)
    print(m, len(C), len(W), [(w, min(x), max(x)) for w, x in W.items()])
    assert len(W) == [1, 2, 2, 4, 5, 8, 7][m - 2]


def family(r):
    if r == 1:
        return ["12", "21"]
    return [w + a + w + b + w for w in family(r - 1) for a, b in ["12", "21"]]


def ladder(word):
    L = sum(map(int, word))
    pts = [[i, 2 * j] for j in range(2) for i in range(L + 1)]
    edges = [[i, i + 1, 0] for i in range(2 * L + 2) if i % (L + 1) != L]
    edges.extend([i, i + L + 1, 1] for i in accumulate(map(int, word), initial=0))
    return ["graph", pts, edges]


def examples():
    return {
        405: [
            ("Long gaps outside", ladder("2112"), "The five rungs sit at 0, 2, 3, 4 and 6."),
            (
                "Trees by rungs used",
                ["bars", list(poly("2112")[1:]), list("12345")],
                "Exactly 56 of the 493 trees use two rungs.",
            ),
        ],
        406: [
            (
                "Pure alternation",
                ladder("1212"),
                "The first gap is short and the last long. There are 505 trees.",
            ),
            (
                "Meet in the middle",
                ladder("1221"),
                "Move the last long gap inside. The total climbs to 513.",
            ),
        ],
        407: [
            (
                "Nine rungs",
                ladder("12112212"),
                "Start with three copies of 12. Separate them by a short and then a long gap.",
            ),
            (
                "Exchange the separators",
                ladder("12212112"),
                "The new ladder keeps every coefficient. Neither end-for-end reversal nor equality explains the match.",
            ),
            (
                "One common list",
                ["bars", list(poly("12112212")[1:]), list("123456789")],
                "The sum is 241385 on both ladders.",
            ),
        ],
        408: [
            (
                "A pair trades places",
                ["ribbon", ["112221", "121221"]],
                "The upper row wins at weight 0.1, the lower row at weight 1.",
            ),
            (
                "Certified winners",
                ["bars", [1, 2, 2, 4, 5, 8, 7], list("2345678")],
                "Lower bounds by number of gaps of each length, using positive rational weights.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    large = parser.parse_args().large
    for n in range(1, 18 if large else 10):
        survey(n)
    for r in range(1, 6 if large else 4):
        X = family(r)
        assert (
            len(set(X)) == 2**r
            and all(len(w) == 3**r - 1 for w in X)
            and len({poly(w) for w in X}) == 1
        )
        print("common list", r, len(set(X)), len(X[0]))
    for m in range(2, 9 if large else 6):
        winners(m)
