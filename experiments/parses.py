"""Multiplicities and support for leaf-depth grammars."""
import argparse
from collections import Counter
from math import comb


def tab(K, N):
    V = [Counter(), Counter({"a": 1})]
    tt = "".join(chr(97 + i) for i in range(K))

    def rot(A):
        return {w.translate(str.maketrans(tt, tt[1:] + tt[:1])): v for w, v in A.items()}

    R = [{}, rot(V[1])]
    for n in range(2, N + 1):
        A = Counter()
        for i in range(1, n):
            for u, b in R[i].items():
                for v, c in R[n - i].items():
                    A[u + v] += b * c
        V.append(A)
        R.append(rot(A))
    return V


from functools import lru_cache
from itertools import product


def words(n):
    for t in product("ab", repeat=n):
        yield "".join(t)


@lru_cache(None)
def parses(w):
    if len(w) == 1:
        return (1, 0) if w == "a" else (0, 1)
    a = b = 0
    for k in range(1, len(w)):
        u, v = parses(w[:k])
        x, y = parses(w[k:])
        a += v * y
        b += u * x
    return a, b


def triple(a, b, c):
    return parses("".join("b" + "ab" * x for x in (a, b, c))[:-1])[0]


def balance(N):
    for n in range(N + 1):
        for i in range(n + 1):
            for j in range(n - i + 1):
                k = n - i - j
                x = triple(i, j, k)
                if i >= j + 2:
                    assert x < triple(i - 1, j + 1, k), (i, j, k, x, triple(i - 1, j + 1, k))
        if n % 10 == 0:
            print(
                "EE-546 half-gaps sum, balanced count",
                n,
                triple(n // 3, (n + 1) // 3, (n + 2) // 3),
            )


def parity(N):
    A = tab(2, N)
    P = [0]
    for n, T in enumerate(A[1:], 1):
        assert sum(T.values()) == comb(2 * n - 2, n - 1) // n
        for w, v in T.items():
            i = w.count("a")
            assert v <= parses("a" * i + "b" * (n - i))[0]
            if n <= 10:
                assert parses(w)[0] == v
        P.append(sum(v * v for v in T.values()))
        print("EE-545/547 leaves, maximum, pairs", n, max(T.values()), P[-1])
    assert all(P[i] * P[i + 2] > P[i + 1] ** 2 for i in range(1, N - 1))
    assert parses("aabba")[0] == 1 and parses("aaabb")[0] == 2
    return P


from random import Random


def possible(w):
    n = len(w)
    starts = [[0] * (n + 1) for _ in range(3)]
    ends = [[0] * (n + 1) for _ in range(3)]
    for j, a in enumerate(w, 1):
        starts[a][j - 1] |= 1 << j
        ends[a][j] |= 1 << (j - 1)
        for i in reversed(range(j - 1)):
            for c in range(3):
                if starts[c][i] & ends[c][j]:
                    starts[c - 1][i] |= 1 << j
                    ends[c - 1][j] |= 1 << i
                    break
    return bool(ends[0][n] & 1)


def weight(w):
    return sum((1, 4, 2)[c] for c in w) % 7


def failures(n, A):
    R = [1] + [0] * 6
    for _ in range(n):
        R = [sum(R[(j - a) % 7] for a in (1, 4, 2)) for j in range(7)]
    assert R[1] >= len(A)
    return R[1] - len(A)


def thirds(m):
    R = tab(3, m)
    for n, A in enumerate(R[1:], 1):
        assert sum(A.values()) == comb(2 * n - 2, n - 1) // n
        if n <= 7:
            for v in product(range(3), repeat=n):
                w = "".join("abc"[c] for c in v)
                assert possible(v) == (w in A)
                assert not possible(v) or weight(v) == 1
        print("EE-548 length, support, misses", n, len(A), failures(n, A))


def trial(full):
    g = Random(137)
    for n in (12, 24, 36, 48, 64, 96, 128, 192, 256) if full else (12, 24, 36):
        t = 0
        k = 0
        while k < (320 if full else 40):
            w = [g.randrange(3) for _ in range(n)]
            if weight(w) != 1:
                continue
            k += 1
            t += possible(w)
        print("EE-548 random length, parsed, eligible", n, t, k)


def run(full):
    parity(19 if full else 11)
    balance(40 if full else 12)
    parses.cache_clear()
    thirds(13 if full else 8)
    trial(full)


def examples():
    def blocks(w):
        return ["ribbon", [w]]

    def profile(a, b, c):
        w = "".join("b" + "ab" * x for x in (a, b, c))
        return [
            "circle",
            list(w),
            [[i, (i + 1) % len(w), 1 if w[i] == w[(i + 1) % len(w)] else 0] for i in range(len(w))],
            [int(x == "b") for x in w],
        ]

    P = [sum(z * z for z in A.values()) for A in tab(2, 14)[1:]]

    def ratios(S):
        return ["plot", [[a / b for a, b in zip(S[1:], S)]], ["successive ratio"]]

    return {
        545: [
            (
                "Split the a’s",
                blocks("aabba"),
                "One tree has this parity word. An a marks an even depth.",
            ),
            (
                "Collect the a’s",
                blocks("aaabb"),
                "The same three a’s and two b’s now have two parses.",
            ),
        ],
        546: [
            (
                "Gaps 1, 1, 11",
                profile(0, 0, 5),
                "Gold edges join equal letters. Drop the final b before parsing. There is just one parse.",
            ),
            ("Gaps 3, 5, 5", profile(1, 2, 2), "Spreading out the three breaks yields 19 parses."),
        ],
        547: [
            (
                "An early pause",
                ratios(P[:6]),
                "Pair-count ratios up to six leaves. The last two are 22/5 and 98/22.",
            ),
            (
                "The longer sequence",
                ratios(P),
                "Ratios from two through fourteen leaves. All these steps increase.",
            ),
        ],
        548: [
            (
                "A weight-one word",
                blocks("bcc"),
                "One split makes b and cc. The pair cc reduces to b, and bb reduces to a.",
            ),
            (
                "A weight-one failure",
                blocks("abca"),
                "The weights add to 8, yet no two adjacent letters agree. Every tree with at least two leaves needs a pair of siblings.",
            ),
        ],
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    run(p.parse_args().large)
