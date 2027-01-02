"""Clean matches, integer elimination and two constructions for moving points."""
import argparse
from math import gcd
from itertools import permutations


def basis(R, n):
    # Each solution variable as a vector of coefficients in the free variables.
    H = {}
    for row in R:
        for j, x in enumerate(row):
            if not x:
                continue
            if j not in H:
                d = gcd(*row)
                H[j] = [y // d for y in row]
                break
            u = H[j]
            # In-place operation keeps the row iterator valid.
            row[j:] = [u[j] * a - x * b for a, b in zip(row[j:], u[j:])]
    T = [j for j in range(n) if j not in H]
    if not T:
        return []
    v = [[int(i == j) for j in T] for i in range(n)]
    for j in sorted(H, reverse=True):
        row = H[j]
        q = [-sum(row[i] * v[i][k] for i in range(j + 1, n)) for k in range(len(T))]
        if row[j] != 1:
            v = [[x * row[j] for x in y] for y in v]
        v[j] = q
    return list(map(tuple, v))


def inspect(P):
    n = len(P[0])
    I = range(n)
    h = [P[0].index(i) for i in I]
    R = []
    for t, p in enumerate(P[1:], 1):
        for i, j in enumerate(p):
            r = [0] * (n * 2)
            r[i] += 1
            r[h[j]] -= 1
            r[n + i] += t
            r[n + j] -= t
            R.append(r)
    for t in (0, n):
        r = [0] * (n * 2)
        r[t] = 1
        R.append(r)
    v = basis(R, 2 * n)
    if not v or len(set(v[n:])) < n:
        return

    def views(t, d=1):
        A = [tuple(d * x + t * y for x, y in zip(v[i], v[n + i])) for i in I]
        B = [tuple(d * x + t * y for x, y in zip(v[h[i]], v[n + i])) for i in I]
        return A, B

    for t, p in enumerate(P):
        A, B = views(t)
        assert A == [B[j] for j in p]
        if len(set(A)) != n:
            return
    a, b = views(3, 2)
    return len(v[0]), sorted(a) == sorted(b)


def survey(n, k):
    ps = list(permutations(range(n)))

    def cycles(p):
        U = set(range(n))
        L = []
        while U:
            i = U.pop()
            r = 1
            while p[i] in U:
                i = p[i]
                U.remove(i)
                r += 1
            L.append(r)
        return tuple(sorted(L))

    def compatible(p, q):
        return all(i != j for i, j in zip(p, q))

    good = [p for p in ps if compatible(p, ps[0])]
    reps = {cycles(p): p for p in good}
    found = {}
    tried = 0

    def search(P, L):
        nonlocal tried
        for p in L:
            if len(P) + 1 == k:
                tried += 1
                v = inspect(P + [p])
                if v:
                    found[v] = found.get(v, 0) + 1
            else:
                search(P + [p], [q for q in L if compatible(p, q)])

    for p in reps.values():
        search([p], [q for q in good if compatible(p, q)])
    return tried, found


A = [(14, 0), (9, 1), (12, 3), (2, 5), (5, 7), (0, 8)]
B = [(12, 0), (14, 1), (5, 3), (9, 5), (0, 7), (2, 8)]


def shift(a, j, d):
    return [(x - j * d, v + d) for x, v in a]


def double(a, b, j, d):
    return a + shift(b, j, d), b + shift(a, j, d)


def view(a, t, q=1):
    return sorted(q * x + t * v for x, v in a)


def verify(a, b, k):
    assert len(a) == len(b) == len(set(v for x, v in a))
    assert set(a).isdisjoint(b)
    assert sorted(v for x, v in a) == sorted(v for x, v in b)
    for t in range(k):
        assert view(a, t) == view(b, t) and len(set(view(a, t))) == len(a)


def grow(k):
    a, b = [(0, 0)], [(1, 0)]
    for j in range(k):
        whole = a + b
        D = 1 + max(
            [max(v for x, v in whole) - min(v for x, v in whole)]
            + [max(view(whole, t)) - min(view(whole, t)) for t in range(k)]
        )
        a, b = double(a, b, j, D)
    return a, b


def binary(k):
    a = []
    b = []
    for v in range(1 << k):
        base = -sum(j * (1 << j) for j in range(k) if v >> j & 1)
        parity = v.bit_count() % 2
        a.append((base + parity, v))
        b.append((base + 1 - parity, v))
    return a, b


def examples():
    c, d = double(A, B, 4, 40)
    a, b = binary(2)
    return {
        493: [
            (
                f"Picture at {t}",
                ["tracks", [A, B], t],
                "The positions agree despite different velocities."
                if t != 4
                else "At time four the two lists have no position in common.",
            )
            for t in [0, 1, 1.5, 2, 3, 4]
        ],
        494: [
            (
                "Before doubling",
                ["tracks", [A, B], 4],
                "Each of the twelve particles occupies a different position.",
            ),
            (
                "After doubling",
                ["tracks", [c, d], 4],
                "The new layers have exchanged roles. All twelve positions now agree.",
            ),
        ],
        495: [
            (
                "Number of trajectories",
                ["bars", [1, 2, 4, 8, 16, 32], list("012345"), []],
                "Each matched picture doubles the size in the recursive construction.",
            ),
            (
                "At five pictures",
                ["bars", [6, 12, 32], ["bound", "example", "doubling"], [1]],
                "The partner count gives six as a lower bound. The special construction uses twelve.",
            ),
        ],
        496: [
            (
                "Distinct starts",
                ["tracks", [a, b], 0],
                "Every speed moves its initial position by exactly one unit.",
            ),
            (
                "Second picture",
                ["bars", [1, 2, 1], list("012"), [1]],
                "Both lists have two particles at the middle position, one at each end.",
            ),
        ],
    }


def main(large):
    verify(A, B, 4)
    assert view(A, 3, 2) == view(B, 3, 2) == [19, 21, 24, 28, 31, 33]
    assert len(set(view(A + B, 4))) == 12
    verify(*double(A, B, 4, 40), 5)
    print("common frames", [(t, view(A, t)) for t in range(4)])
    for k in range(1, 11 if large else 8):
        verify(*grow(k), k)
        a, b = binary(k)
        assert len(set(view(a, 0))) == len(a) and all(
            abs(x - y) == 1 and v == w for (x, v), (y, w) in zip(a, b)
        )
        assert all(view(a, t) == view(b, t) for t in range(k))
        assert all(sum((x - y) * v**j for (x, v), (y, w) in zip(a, b)) == 0 for j in range(k))
    assert survey(5, 4) == (60, {})
    if large:
        for k in [4, 5]:
            out = survey(6, k)
            print("six particles, frames, patterns and surviving families", k, out)
            assert out == (18240, {(2, True): 1} if k == 4 else {})


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    main(p.parse_args().large)
