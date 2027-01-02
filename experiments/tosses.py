"""Fair payouts for known and unknown coins. Use --large to reproduce the ranges."""
from math import comb
from functools import lru_cache


def weight(s):
    return sum(x << j for j, x in enumerate(s))


def flip(s):
    return tuple(x + y for x, y in zip(s + (0,), (0,) + s))


def payout(s, m, h):
    # h per outcome
    used = 0
    w = list(s)
    for j in reversed(range(len(s))):
        take = min(s[j], m * (h >> j) - (used >> j))
        w[j] -= take
        used += take << j
    if used != m * h:
        return None
    while not w[-1]:
        w.pop()
    return tuple(w)


def top(s, m):
    cap = weight(s)
    h = cap // m
    for j in reversed(range(len(s))):
        cap -= s[j] << j
        if h % (1 << j) > cap // m:
            h = h // (1 << j) * (1 << j) + cap // m
    return h


def greedy(s, m):
    t = flip(s)
    return payout(t, m, top(t, m))


def size(n):
    return tuple(comb(n, j) for j in range(n + 1))


def single(m, n):
    s = size(n)
    return 3**n - m * top(s, m)


def deadline(L):
    count = 0
    for n in range(3, L + 1):
        s = size(n)
        for m in range(2, min(3**n // (2**n), 45001)):
            if n > 35 and m > 256:
                break
            r = 0
            S = 1
            while S < m << r:
                r += 1
                S += s[r] << r
            h = (3**n // (m << r)) << r
            assert h == top(s, m) and payout(s, m, h) != None, (m, n, h, r)
            count += 1
    print("EE-521", count)


def bias(L):
    C = [[comb(n, j) for j in range(n + 1)] for n in range(L + 1)]
    count = 0
    for n in range(2, L + 1):
        D = [[C[j][k] if j >= k else 0 for j in range(n + 1)] for k in range(n + 1)]
        for m in range(2, min(C[n][n // 2], C[n][n // 2] if n <= 19 else 512) + 1):
            R = [x % m for x in C[n]]
            A = [sum(a * b for a, b in zip(row, R)) for row in D]
            assert 4 * A[2] > (n - 1) * A[1] and all(
                2 * (k + 1) * A[k + 1] >= (n - k) * A[k] for k in range(n)
            ), (m, n)
            count += 1
    print("EE-523", count)


def plan(m, H):
    @lru_cache(None)
    def solve(s, n):
        if n == 0:
            return 0, ()
        cost = weight(s) * 3**n
        if n == 1:
            return cost, (weight(s),)
        b = flip(s)
        budget = None
        for h in range(top(b, m), -1, -2):
            # Compare headroom before computing another subtree.
            if budget != None and (weight(b) - m * h) * 3 ** (n - 1) >= budget:
                break
            w = payout(b, m, h)
            if w == None:
                continue
            if budget != None:
                lo = 0
                u = w
                for j in range(n - 1):
                    mass = weight(u) - (m * top(u, m) if j else 0)
                    lo += mass * 3 ** (n - 1 - j)
                    if lo >= budget:
                        break
                    u = flip(u)
                if lo >= budget:
                    continue
            z, r = solve(w, n - 1)
            if budget == None or z < budget:
                budget = z
                route = r
        return cost + budget, (weight(s),) + route

    L = [solve((1,), n) for n in range(H + 1)]
    print("EE-522", m, H, L[-1])
    solve.cache_clear()
    return L


def doubling(L):
    n = 68
    R = [[comb(i, j) for j in range(i + 1)] for i in range(n + 1)]
    U = 1 << n
    best = 0
    high = 0
    for m in range(2, L + 1):
        q = m.bit_length() - 1
        d = m * sum(sum((x // m) % 2 for x in r) << (n - i) for i, r in enumerate(R))
        b = d + (n + 3) * m
        v = q * max((d - U) ** 2, (b - U) ** 2)
        if best < v:
            best = v
            high = m
        if m in [3, 7, 57, 1620]:
            print(m, d / U, b / U)
        assert 1000 * v < 1781 * U**2
    print("EE-524", best / U**2, "at", high)


def examples():
    return {
        521: [
            (
                "Six tosses",
                ["bars", [1, 6, 15, 20, 15, 6, 1], ["1", "2", "4", "8", "16", "32", "64"]],
                "Number of words at each weight. Only six words have weight two.",
            ),
            (
                "Eight purses",
                ["bars", [91, 90, 88], ["raw", "even", "works"], [2]],
                "The average allows 91 per face. The shortage of small words brings it down to 88.",
            ),
        ],
        522: [
            (
                "Try four faces early",
                ["ribbon", ["12242448", "X001X23X"]],
                "Top row gives weights. Pay four units to each of 0, 1, 2 and 3. Keep the three X histories.",
            ),
            (
                "Wait until toss four",
                ["bars", [20, 20, 20, 20, 1], ["0", "1", "2", "3", "retry"], [4]],
                "One undecided unit now remains out of 81. A fresh start is possible.",
            ),
        ],
        523: [
            (
                "Four tosses and five faces",
                ["bars", [1, 4, 6, 4, 1], list("01234"), [2]],
                "Only the two-head class has enough words to pay all five faces.",
            ),
            (
                "Left for a retry",
                ["bars", [1, 4, 1, 4, 1], list("01234")],
                "The coefficients left over are symmetric. Each class has fewer than five unused words.",
            ),
        ],
        524: [
            (
                "Three tosses",
                ["bars", [1, 3, 3, 1], list("0123"), [1, 2]],
                "For two faces the middle classes have odd quotient. Each contributes two extra words when going to four faces.",
            ),
            (
                "Extra tosses",
                ["bars", [1.7595, 0.9561, 0.7687, 1.422], ["3", "7", "57", "1620"]],
                "Starting die sizes appear below. Bar heights show the extra mean wait after doubling.",
            ),
        ],
    }


if __name__ == "__main__":
    import argparse

    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    big = p.parse_args().large
    deadline(90 if big else 18)
    for m, d, a, k in [
        (2, 2, 18, 0),
        (3, 2, 26, 1),
        (4, 4, 324, 3),
        (5, 4, 324, 0),
        (6, 4, 404, 5),
        (7, 6, 3702, 5),
    ]:
        F = plan(m, 12 if big else 9)
        for h in range(k, len(F) - d):
            assert F[h + d][0] == a * 3**h + F[h][0]
    bias(72 if big else 12)
    doubling(8192 if big else 66)
