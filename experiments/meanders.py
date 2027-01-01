"""Loop distributions, rotations and planar reconnections. Pass --large for the full tables."""
import sys
from collections import deque
from functools import cache
from collections import Counter


@cache
def match(n):
    if not n:
        return ((),)
    return tuple(
        (2 * k + 1,) + tuple(t + 1 for t in x) + (0,) + tuple(t + 2 * k + 2 for t in y)
        for k in range(n)
        for x in match(k)
        for y in match(n - k - 1)
    )


def profile(a, b):
    res = []
    seen = set()
    for i in range(0, len(a), 2):
        if i in seen:
            continue
        j = i
        L = 0
        while j not in seen:
            seen.add(j)
            j = b[a[j]]
            L += 1
        res.append(L)
    return tuple(sorted(res))


def rotate(a, k):
    n = len(a)
    return tuple((a[i - k] + k) % n for i in range(n))


def shape(a):
    return "".join("(" if i < j else ")" for i, j in enumerate(a))


def cycles(a):
    n = len(a) // 2
    return Counter(len(profile(a, b)) for b in match(n))


def orbit(a):
    return {rotate(a, j) for j in range(len(a))}


def summary(n):
    out = {}
    seen = set()
    for a in match(n):
        if a in seen:
            continue
        seen.update(orbit(a))
        C = cycles(a)
        out[a] = tuple(C[i] for i in range(1, n + 1))
    return out


def neighbors(n):
    from collections import defaultdict

    H = defaultdict(list)
    for i, a in enumerate(match(n)):
        edges = tuple(j for j in range(2 * n) if j < a[j])
        for u in edges:
            for v in edges:
                if u < v:
                    H[tuple((z, a[z]) for z in edges if z != u and z != v)].append(i)
    D = [set() for a in match(n)]
    for v in H.values():
        if len(v) == 2:
            i, j = v
            D[i].add(j)
            D[j].add(i)
    return D


def check(n):
    D = neighbors(n)
    F = [set.union(*(D[i] for i in S)) for S in D]
    A = match(n)
    seen = set()
    mx = 0
    for a in A:
        if a in seen:
            continue
        seen.update(orbit(a))
        B = {i for i, b in enumerate(A) if len(profile(a, b)) == 1}
        J = {i: F[i] & B for i in B}
        for i in B:
            T = {i}
            U = {i}
            d = 0
            while T:
                for j in T:
                    dist = n - len(profile(A[i], A[j]))
                    assert d <= dist
                    mx = max(mx, 2 * d - dist)
                T = set.union(*(J[p] for p in T)) - U
                U |= T
                d += 1
            if len(U) < len(B):
                return "disconnected"

    return mx


def reading(w):
    return next(a for a in match(len(w) // 2) if shape(a) == w)


def shifts(a):
    return [k for k in range(len(a)) if len(profile(a, rotate(a, k))) == 1]


def arcs(a, b):
    labels = [None] * len(a)
    color = 0
    for i in range(len(a)):
        j = i
        if labels[i] != None:
            continue
        while labels[j] == None:
            labels[j] = labels[a[j]] = color
            j = b[a[j]]
        color += 1
    return ["arches", a, b, labels]


def path(n=6, restricted=True):
    A = match(n)
    top = reading("()()(((())))")
    b = A.index(reading("(((((())))))"))
    c = A.index(reading("(((())))(())"))
    assert len(profile(A[b], A[c])) == 2
    N = neighbors(n)
    waiting = deque([(b, [b])])
    seen = {b}
    while waiting:
        x, p = waiting.popleft()
        if x == c:
            return [A[i] for i in p]
        for y in sorted(N[x]):
            if y in seen:
                continue
            if restricted and len(p) % 2 == 0 and len(profile(top, A[y])) != 1:
                continue
            seen.add(y)
            waiting.append((y, p + [y]))
    raise ValueError("Unreachable drawing")


def examples():
    a = reading("()(((())))(((())))")
    n = 5
    r = tuple(reversed(range(10)))
    p = match(n)[0]
    b = next(t for t in match(n) if len(profile(r, t)) == 1 and len(profile(p, t)) == 3)
    top = reading("()()(((())))")
    seq = path()

    def chart(n):
        return [
            "bars",
            list(dict(sorted(cycles(tuple(reversed(range(2 * n)))).items())).values()),
            list(map(str, range(1, n + 1))),
        ]

    return {
        121: [
            (
                "Neighbor pairs",
                arcs(p, b),
                "Keep the lower arches fixed and pair neighbors above. Trace the three colored loops.",
            ),
            (
                "Fully nested",
                arcs(r, b),
                "The same lower drawing now makes a single loop with the nested upper arches.",
            ),
        ],
        122: [
            (
                f"Shift {i}",
                arcs(a, rotate(a, i)),
                f"Rotate only the lower drawing by {i} positions. This creates {len(profile(a,rotate(a,i)))} "
                + ("loop." if i == 9 else "loops."),
            )
            for i in [5, 9]
        ],
        123: [
            (
                "Six dots",
                chart(3),
                "Two choices give one loop, two give two, and one gives three. The normalized list 2, 1, 1 fails the middle inequality.",
            ),
            (
                "Sixteen dots",
                chart(8),
                "On eight nested pairs, the second and third bars differ by only two choices.",
            ),
        ],
        124: [
            (
                f"After {i} flips",
                arcs(top, u),
                "The endpoint of a pair of moves has one loop."
                if i and i % 2 == 0
                else "A single flip splits the loop in two."
                if i
                else "Start with the lower matching fully nested. The top stays fixed throughout.",
            )
            for i, u in enumerate(seq)
        ],
    }


if __name__ == "__main__":
    large = "--large" in sys.argv
    assert len(path()) == 7 and len(path(restricted=False)) == 5
    assert cycles(match(5)[0]) == Counter({1: 1, 2: 10, 3: 20, 4: 10, 5: 1})
    for n in range(1, 10 if large else 8):
        D = summary(n)
        R = D[min(orbit(tuple(reversed(range(2 * n)))))]
        for S in D.values():
            assert all(sum(S[:j]) <= sum(R[:j]) for j in range(1, n + 1))
            assert all(y * y >= x * z for x, y, z in zip(S, S[1:], S[2:]))
        print("EE-121 and EE-123", n, len(D), R)
    a = reading("()(((())))(((())))")
    assert shifts(a) == [1, 2, 3, 4, 6, 7, 9, 11, 12, 14, 15, 16, 17]
    assert max(len(shifts(m)) for m in match(9)) == 13
    print("EE-122", shifts(a))
    for n in range(3, 9 if large else 7):
        e = check(n)
        assert e == (2 if n >= 6 else 0)
        print("EE-124, n and greatest detour", n, e)
    examples()
