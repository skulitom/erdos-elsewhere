"""Visibility on a line of equally spaced samples. Use --large for the stated ranges."""
import argparse
from fractions import Fraction as F
from math import prod, factorial
from itertools import product


def edges(v, strict=True):
    for i, x in enumerate(v):
        a, b = None, 0
        for j in range(i + 1, len(v)):
            c, d = v[j] - x, j - i
            if not b or c * b > a * d or (not strict and c * b == a * d):
                yield i, j
                a, b = c, d


def valley(n):
    for v in product([0, 1], repeat=n - 2):
        L = [i + 1 for i, x in enumerate(v) if x == 0]
        R = [i + 1 for i, x in enumerate(v) if x == 1]
        yield tuple(L[::-1] + [0] + R + [n - 1])


def total(v):
    return sum(1 for _ in edges(v))


def opt(n):
    t, w = max((total(v), v) for v in valley(n))

    def go(v, W, U, left):
        k = len(v)
        if not W:
            return v
        # Previously visited sites need to see the new endpoint. Track slopes.
        for x in W:
            if k == n - 1 and v[0] > x:
                continue
            remain = left
            T = []
            for j, (a, b) in enumerate(U):
                h = x - v[j]
                d = k - j
                if not b or h * b > a * d:
                    T.append((h, d))
                else:
                    T.append((a, b))
                    remain -= 1
            if remain < 0:
                continue
            V = W - {x}
            for j, (a, b) in enumerate(T):
                d = k + 1 - j if a >= 0 else n - 1 - j
                # Missing edges whose old blockers already suffice.
                remain -= sum((y - v[j]) * b <= a * d for y in V)
                if remain < 0:
                    break
            if remain < 0:
                continue
            T.append((0, 0))
            z = go(
                v + (x,),
                V,
                T,
                left - sum((x - v[j]) * b <= a * (k - j) for j, (a, b) in enumerate(U) if b),
            )
            if z:
                return z

    bad = go((), set(range(n)), [], n * (n - 1) // 2 - t - 1)
    assert bad is None
    print("EE-533", n, t, w)


def contin(k):
    # X < Y, integral by setting X=Yu
    S = [1]
    for i in range(1, k - 1):
        S = [a * i + b * (k - 1 - i) for a, b in zip(S + [0], [0] + S)]
    return F(2, k * (k - 1) ** (k - 2)) * sum(F(a, j + 1) for j, a in enumerate(S))


def block(k, N):
    a = 0
    P = []
    for b in range(k, N + 1):
        for u in range(1, b):
            w = 1
            for j in range(k - 2, 0, -1):
                w *= max(0, u + ((b - u) * j - 1) // (k - 1) - j)
                if not w:
                    break
            a += 2 * w
        P.append(F(a, prod(range(b - k + 1, b + 1))))
    return P


def word(q, d):
    a = b = 1
    for j in range(1, d):
        a *= (j * q + d - 1) // d - j
        b *= q - j
    return F(a, b)


def base(d):
    return F(factorial(d), d**d)


def scaled(q, M):
    return q * sum(base(d) - word(q, d) for d in range(1, min(q, M) + 1))


def signs(N):
    V = []
    den = 10**180
    for r in range(N + 1):
        v = contin(r + 2)
        V.append(v.numerator * den // v.denominator)
    for r in range(N + 1):
        z = V[0]
        if r <= 27:
            assert z > 2**r
        else:
            assert z < -(2**r)
        if r in (27, 28, N):
            print(r, z / den)
        V = [a - b for a, b in zip(V, V[1:])]


def clouds(N):
    M = 36
    X = sorted(scaled(q, M) for q in range(2, N + 2))
    delta = 2 * (N + 1) * base(M + 1)
    ans = []
    for a in [10, 100, 1000, 10000]:
        W = F(1, a) + delta
        i = s = 0
        for j, x in enumerate(X):
            while x - X[i] > W:
                i += 1
            s = max(s, j + 1 - i)
        ans.append(s)
    print(N, ans, float(delta))


def examples():
    def profile(v):
        return [
            "graph",
            [(i, x * 0.58) for i, x in enumerate(v)],
            [(i, j, 0 if j == i + 1 else 1) for i, j in edges(v)],
            list(map(str, v)),
        ]

    def steps(m):
        D = [contin(j + 2) for j in range(m + 1)]
        A = []
        for k in range(m + 1):
            A.append(float(D[0]) * 1000000)
            D = [a - b for a, b in zip(D, D[1:])]
        return A

    def powers(k):
        return ["plot", [[float(t) for t in block(k, k + 7)]], ["endpoint visibility"]]

    return {
        533: [
            (
                "Long straight slopes",
                profile([8, 6, 4, 2, 0, 1, 3, 5, 7]),
                "Gold lines show non-neighbor sight lines. A point on the segment blocks the view.",
            ),
            (
                "Unequal sides",
                profile([7, 5, 3, 2, 1, 0, 4, 6, 8]),
                "This arrangement reaches 29 visible pairs including neighbors.",
            ),
        ],
        534: [
            (
                "Four positions",
                powers(4),
                "Using four through eleven levels. The first two probabilities coincide.",
            ),
            (
                "Six positions",
                powers(6),
                "Using six through thirteen levels. The first three probabilities are 41/360.",
            ),
        ],
        535: [
            (
                "Orders 24 to 32",
                ["bars", [round(z, 2) for z in steps(32)[24:]], list(map(str, range(24, 33))), [4]],
                "Multiply differences by one million to see the first negative value at order 28.",
            ),
            (
                "After the crossing",
                ["plot", [steps(52)[28:], [0] * 25], ["difference × 10⁶", "zero"]],
                "Orders 28 through 52 remain negative.",
            ),
        ],
        536: [
            (
                "Consecutive sizes",
                ["plot", [[float(scaled(q, 18)) for q in range(2, 40)]], ["correction"]],
                "First 38 corrections, shown using the first 18 terms. The oscillation persists as the size grows.",
            ),
            (
                "Zoom in",
                ["bars", [2133, 364, 56, 12], ["0.1", "0.01", "0.001", "0.0001"]],
                "Upper counts for the first 16,384 corrections in a sliding interval of each width.",
            ),
        ],
    }


def run(full):
    for n in range(3, 14 if full else 10):
        opt(n)
    for k in range(3, 115 if full else 18):
        A = block(k, 130 if full else 25)
        assert all(a <= b for a, b in zip(A, A[1:]))
        assert max(A) <= contin(k)
    print("EE-534 checked through k =", k)
    signs(410 if full else 40)
    for q in range(2, 25):
        u = block(q + 1, q + 1)[0]
        assert u * q * (q + 1) / 2 == sum(word(q, d) for d in range(1, q + 1))
    for N in [256, 2048, 16384] if full else [256]:
        clouds(N)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    run(p.parse_args().large)
