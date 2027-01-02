"""Exact buyer surplus for indivisible markets. Use --large for deeper searches."""
import argparse
from heapq import heappush, heappop
from functools import lru_cache


def profit(v):
    r, p = max((x * (len(v) - i), -x) for i, x in enumerate(v))
    p = -p
    return sum(x - p for x in v if x >= p), p


def labels(n, w):
    return tuple(i + 1 for i in range(n) if w >> i & 1)


def tables(n):
    U = [(0, 0)]
    for w in range(1, 2**n):
        U.append(profit(labels(n, w)))
    return U


def optimum(n, U=None):
    if U is None:
        U = tables(n)
    F = (1 << n) - 1
    L = [[] for _ in range(n)]
    for w in range(1, F + 1):
        i = (w & -w).bit_length() - 1
        if i + 1 == U[w][1]:
            L[i].append(w)

    @lru_cache(None)
    def rec(w):
        if not w:
            return (0, 0, 1, ())
        i = (w & -w).bit_length() - 1
        B = 0
        Z = n + 1
        M = 0
        for x in L[i]:
            if x & w == x:
                b, z, m, t = rec(w ^ x)
                b += U[x][0]
                z += 1
                if b > B:
                    B = b
                    M = 0
                    Z = n + 1
                if b == B:
                    M += m
                    if z < Z:
                        Z = z
                        E = (x,) + t
        return B, Z, M, E

    return rec(F)


def two(n, U):
    F = (1 << n) - 1
    return max((U[w][0] + U[F ^ w][0], w) for w in range(2 ** (n - 1)))


def optimum2(n):
    w = (n + 1) ** 2 // 4
    best = profit(tuple(range(1, n + 1)))[0]
    T = []
    # E is the largest feasible suffix demand for group A before checking group B.
    # Prune by upper bounds on welfare less the uniform monopoly revenue.
    for a in sorted(range(1, n + 1), key=lambda z: abs(z * 10 - 3 * n)):
        for r in reversed(range(1, min(n - a + 1, a + 1) + 1)):
            R = a * r
            if (n - a + 1) * (n + a) // 2 - w <= best:
                continue
            U = [0] + [(R - (x < a)) // x for x in range(1, n + 1)] + [0]
            for x in reversed(range(1, n + 1)):
                U[x] = min(U[x], U[x + 1] + 1)
            if U[a] != r:
                continue
            for b in sorted(range(a, n + 1), key=lambda z: abs(z * 10 - 4 * n)):
                if R + b * min(n + 1 - b, b + 1) < w:
                    continue
                mx = min(n + 1 - a, r + min(n + 1 - b, b + 1))
                if mx * (2 * n + 1 - mx) // 2 - w <= best:
                    continue
                for h in range(
                    max(0, r + a - b, n - 2 * b), min(U[b], r - 1 if a < b else r, n - b) + 1
                ):
                    t = n + 1 - b - h
                    if R + b * t < w:
                        break
                    if (r + t) * (2 * n + 1 - r - t) // 2 - R - b * t <= best:
                        continue
                    E = U[:]
                    E[b] = h
                    for x in reversed(range(1, b)):
                        E[x] = min(E[x], E[x + 1] + 1)
                    for x in range(2, n + 1):
                        E[x] = min(E[x], E[x - 1])
                    if E[a] != r or E[b] != h:
                        continue
                    if any(x * (n - x + 1 - E[x]) > b * t - (x < b) for x in range(1, n + 1)):
                        continue
                    z = sum(E[a + 1 : b + 1]) + (n - b) * (n - b + 1) // 2
                    if z > best:
                        best = z
                        T = []
                    if z == best:
                        T.append((a, r, b, t, tuple(i for i in range(1, n + 1) if E[i] > E[i + 1])))
    return best, T


from math import lcm


def reps(n, r, limit=10**6):
    h = (n + 1) // 2
    D = h if n % 2 else h * (h + 1)
    R = r * h * (n + 1 - h)

    # A[p-1] is the total revenue in the row selling at p.
    # Check that slots restricted to each value interval fit in its supply.
    def valid(A):
        for j in range(1, n + 1):
            z = j * r
            for p in range(min(j, h), 0, -1):
                z -= A[p - 1] // p - (A[p - 1] // (j + 1) if j < n else 0)
                if z < (p - 1) * r:
                    return False
        return True

    def dfs(S, R, V):
        nonlocal limit
        p = len(S) + 1
        if p == h:
            if V + R // h == n * r and valid(S + [R]):
                return S + [R]
            return
        limit -= 1
        if limit < 0:
            raise OverflowError
        step = lcm(D, p)
        # Remaining revenue buys between R/h and R/p slots. After p the cheapest price is p+1.
        L = max(0, (p * r - V) * p, ((n * r - V) * (p + 1) - R) * p)
        H = min(p * (p + 1) * r, R, ((n * r - V) * h - R) * p // (h - p))
        T = list(range((L + step - 1) // step * step, H + 1, step))
        for x in sorted(T, key=lambda x: abs(x - (2 * p * r * 7 // 8))):
            y = V + x // p
            B = S + [x]
            if y - sum(z // (p + 1) for z in B) > p * r:
                continue
            if sum(z // (h + 1) for z in B) + (R - x) // (h + 1) < (n - h) * r:
                continue
            ans = dfs(B, R - x, y)
            if ans:
                return ans

    return dfs([], R, 0)


def realize(n, r, A):
    # Give each row a slot for its k-th highest value with deadline floor(A_p/k).
    heap = []
    rows = [[] for w in A]
    for v in range(1, n + 1):
        if v <= len(A):
            w = A[v - 1]
            assert w % v == 0
            for k in range(1, w // v + 1):
                heappush(heap, (w // k, v - 1))
        for _ in range(r):
            deadline, p = heappop(heap)
            assert deadline >= v
            rows[p].append(v)
    assert not heap
    assert sum(profit(row)[0] for row in rows if row) == r * (n * n // 4)
    assert all(not row or profit(row)[1] == p for p, row in enumerate(rows, 1))
    return rows


def run(full):
    for n in range(3, 18 if full else 13):
        U = tables(n)
        b, z, m, T = optimum(n, U)
        y, w = two(n, U)
        assert y == optimum2(n)[0] and b >= y
        print("EE-569/570", n, y, b, "loss", n * n // 4 - b, [labels(n, x) for x in T])
    for n in list(range(3, 151 if full else 32)) + (
        [159, 160, 181, 200, 250, 300, 301, 500] if full else [60]
    ):
        b, T = optimum2(n)
        assert abs(200 * b - 41 * n * n) <= 100 * n
        if n == 60:
            assert b == 715
        if n in (9, 60, 100, 300, 500):
            print("EE-569", n, b, T[0][:4])
    for m in range(1, 15 if full else 9):
        for n, r in [(2 * m, m * (m + 1) // 2), (2 * m - 1, m * m.bit_length())]:
            A = reps(n, r)
            rows = realize(n, r, A)
            print("EE-571" if n % 2 == 0 else "EE-572", n, r, "prices", [v[0] for v in rows if v])
    for m in range(2, 11 if full else 7):
        n = 2 * m - 1
        for r in range((m + 1) // 2, 2 * m + 1):
            A = reps(n, r)
            if A:
                realize(n, r, A)
                print("EE-572", n, "first", r)
                break
        else:
            raise AssertionError(n)


def examples():
    def curve(v):
        return [
            "bars",
            [x * sum(y >= x for y in v) for x in range(1, 10)],
            list("123456789"),
            [profit(v)[1] - 1],
        ]

    return {
        569: [
            (
                "First group",
                curve([1, 2, 3, 4, 6, 9]),
                "Revenue by price. Three, four and six tie, so the seller charges three.",
            ),
            (
                "Second group",
                curve([5, 7, 8]),
                "Price five earns 15. Across both groups, the nine buyers gain 15.",
            ),
        ],
        570: [
            (
                "Surplus ceiling",
                ["bars", [n * n // 4 for n in range(3, 13)], list(map(str, range(3, 13)))],
                "Total value less uniform monopoly revenue, for three to twelve buyers.",
            ),
            (
                "Lost surplus",
                ["bars", [1, 1, 2, 2, 3, 3, 4, 6, 5, 7], list(map(str, range(3, 13))), [7, 8]],
                "The optimal loss falls between ten and eleven buyers.",
            ),
        ],
        571: [
            (
                "Three copies of each value",
                ["ribbon", ["111233", "223444"]],
                "The first row sells at one and the second at two.",
            ),
            (
                "Revenue of both rows",
                ["plot", [[6, 6, 6, 0], [6, 12, 12, 12]], ["first", "second"]],
                "Read prices one through four from left to right. Two and three maximize revenue in both rows.",
            ),
        ],
        572: [
            (
                "Odd markets",
                ["bars", [2, 3, 6, 7, 8, 12, 12, 14, 15], list(map(str, range(3, 20, 2)))],
                "Smallest successful copy counts for odd numbers of values from 3 to 19.",
            ),
            (
                "One winning assignment",
                ["ribbon", ["1123", "23"]],
                "Two copies of each of three values. Both groups tie at the uniform price two.",
            ),
        ],
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    run(p.parse_args().large)
