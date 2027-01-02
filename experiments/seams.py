"""Sew a strip by a permutation. Pass --large to reproduce all ranges."""
import argparse
from itertools import permutations
import heapq


def cycles(v):
    unseen = set(range(len(v)))
    ans = []
    while unseen:
        j = unseen.pop()
        k = v[j]
        a = 1
        while k != j:
            unseen.remove(k)
            a += 1
            k = v[k]
        ans.append(a)
    return tuple(sorted(ans))


def corner(v):
    z = [0] * len(v)
    for i, j in enumerate(v):
        z[j] = (v[i - 1] + 1) % len(v)
    return tuple(z)


def profile(v):
    return tuple(len(cycles(tuple((x + t) % len(v) for x in v))) for t in range(len(v)))


def strips(n):
    for w in permutations(range(1, n)):
        yield (0,) + w


def genus(v):
    return (len(v) - len(cycles(corner(v)))) // 2


def moves(v):
    n = len(v)
    for i in range(n):
        w = list(v)
        w[i], w[i - 1] = w[i - 1], w[i]
        yield tuple((x - w[0]) % n for x in w)


def flood(n):
    D = {v: genus(v) for v in strips(n)}
    zero = tuple(range(n))
    f = {zero: 0}
    q = [(0, zero)]
    while q:
        h, w = heapq.heappop(q)
        for v in moves(w):
            if v in f:
                continue
            f[v] = max(h, D[v])
            heapq.heappush(q, (f[v], v))

    assert len(f) == len(D) and all(h <= D[v] + 1 for v, h in f.items())
    print("EE-520", n, len(D), "states,", sum(h > D[v] for v, h in f.items()), "need a rise")


def leanest(n):
    v = [0]
    Y = set(range(1, n))
    D = set(Y)

    def rec():
        i = len(v)
        if i == n:
            yield tuple(v)
            return
        for j in list(Y):
            d = (j - i) % n
            if d not in D:
                continue
            if n > 3 and any((a + x - i - j) % n == 0 for a, x in enumerate(v)):
                continue
            # Once a partial circuit closes, it must be a fixed point or contain n-1 squares.
            good = True
            for t in range(n):
                x = (j + t) % n
                if x == i:
                    continue
                z = 1
                while x < i:
                    z += 1
                    x = (v[x] + t) % n
                if x == i and z != n - 1:
                    good = False
                    break
            if good:
                Y.remove(j)
                D.remove(d)
                v.append(j)
                yield from rec()
                v.pop()
                Y.add(j)
                D.add(d)

    return list(rec())


def gaps(n, r, w=()):
    # One gap list up to cyclic shifts and reversal.
    if r == 0:
        if n == 0 and all(w <= row[i:] + row[:i] for row in (w, w[::-1]) for i in range(len(w))):
            yield w
    else:
        b = w[0] if w else 2
        for x in range(b, n - b * (r - 1) + 1):
            if not w and x * r > n:
                break
            yield from gaps(n - x, r - 1, w + (x,))


def sweep(n, d):
    r = len(d)
    v = list(range(n))
    z = 0
    for a in d:
        v[z], v[z + 1] = v[z + 1], v[z]
        z += a
    ans = 0
    for t in range(1, (n + 1) // 2):
        c = 1
        j = (v[0] + t) % n
        while j:
            c += 1
            j = (v[j] + t) % n
        ans += c == n
    return ans * 2


def best(n, r):
    return max((sweep(n, d), d) for d in gaps(n, r))


def sew(n, starts):
    v = list(range(n))
    for i in starts:
        v[i], v[i + 1] = v[i + 1], v[i]
    return v


def prime(n):
    return all(n % x != 0 for x in range(2, n) if x * x <= n)


def run(big):
    for n in range(5, 140 if big else 30, 2):
        if not prime(n):
            continue
        for r in range(2, n // 2 + 1, 2):
            if (
                r > 2
                and n > (31 if big else 17)
                and not (big and (r == 4 and n <= 71 or r == 6 and n <= 47))
            ):
                break
            t, d = best(n, r)
            k = r // 2
            assert t <= 2 * (n * k // (r + 1))
            if r == 2:
                assert t == sweep(n, (n // 2, n - n // 2)) == 2 * (n // 3)
                if n <= 29:
                    for x in range(2, n // 2 + 1):
                        assert profile(sew(n, (0, x))).count(1) == sweep(n, (x, n - x))
            if n <= 13:
                print("EE-517/518", n, r, t, d)
    for n in range(3, 20 if big else 12, 2):
        L = leanest(n)
        assert all(
            prime(n) and all(v[i] == i * v[1] % n for i in range(n)) and set(profile(v)) == {2}
            for v in L
        )
        if n <= 9:
            assert sorted(L) == [
                v
                for v in strips(n)
                if all(cycles([(x + t) % n for x in v]) == (1, n - 1) for t in range(n))
            ]
        print("EE-519", n, len(L), "solutions with v(0)=0")
    for n in range(1, 11 if big else 9):
        flood(n)
    v = [0, 1, 5, 3, 4, 2]
    assert set(genus(w) for w in moves(v)) == {2}
    for i in [2, 3, 4, 3, 2]:
        v[i], v[i + 1] = v[i + 1], v[i]
        assert genus(v) <= 2
    assert genus(v) == 0


def examples():
    def bar(v):
        p = profile(v)
        return ["bars", p, list(map(str, range(len(v)))), [i for i, a in enumerate(p) if a == 1]]

    def loop(a):
        v = [(i * a) % 7 for i in range(7)]
        return ["circle", list("0123456"), [[i, v[i], 0] for i in range(1, 7)], [1] + [0] * 6]

    def moveset():
        w = list("015342")
        yield "".join(w)
        for i in [2, 3, 4, 3, 2]:
            w[i], w[i + 1] = w[i + 1], w[i]
            yield "".join(w)

    W = list(moveset())
    return {
        517: [
            (
                "Swaps at 0 and 2",
                bar(sew(7, [0, 2])),
                "Heights count circuits. Only shifts two and five give a single tour.",
            ),
            (
                "Move one swap",
                bar(sew(7, [0, 3])),
                "Four shifts now work. They appear in opposite pairs.",
            ),
        ],
        518: [
            (
                "Two neighboring pairs",
                bar(sew(11, [0, 5])),
                "Six complete tours, the best possible with two swaps here.",
            ),
            (
                "Four neighboring pairs",
                bar(sew(11, [0, 2, 5, 8])),
                "Eight shifts work, meeting the proposed ceiling.",
            ),
        ],
        519: [
            (
                "Multiply by two",
                loop(2),
                "At shift zero, the nonzero squares form two triangles. The gold square is stationary.",
            ),
            (
                "Multiply by three",
                loop(3),
                "Six squares now form one circuit. Adding a constant just changes the stationary label and translates the picture.",
            ),
        ],
        520: [
            (
                "Every first move goes up",
                ["bars", [2] + [3] * 6, ["start"] + list("012345"), [0]],
                "Genus for the initial gluing and each possible first swap.",
            ),
            (
                "Three swaps",
                ["ribbon", W[:4]],
                "Each digit gives the destination of a top edge. Swap at 2, 3 and 4, counting from zero.",
            ),
            (
                "Two swaps back",
                ["ribbon", W[3:]],
                "Swap at 3 and then 2. Each top now meets its own bottom.",
            ),
        ],
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    run(p.parse_args().large)
