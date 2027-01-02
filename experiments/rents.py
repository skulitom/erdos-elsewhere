"""Integer envy-free rents. All profiles up to relabeling fixing roommate zero."""
from itertools import product, permutations
import argparse
from math import factorial, log, exp
from fractions import Fraction as Q


def estimate(n):
    scale = factorial(n - 1)
    z = 0

    def rec(h, k, terms, fac):
        nonlocal z
        j = len(h)
        if k == 0:
            z += terms * (factorial(n) // fac)
            return
        if j == n:
            return
        p = scale
        low = sum(h[:-1])
        for i in range(1, j):
            if n - i <= low:
                p = 0
                break
            p = p * (n - i - low) // (n - i)
            low -= h[j - 1 - i]
        if j > 0 and p:
            rec(h + [0], k, terms, fac)
        if p:
            for r in range(1, k + 1):
                rec(h + [r], k - r, terms * p**r, fac * factorial(r))

    rec([], n, 1, 1)
    a = Q(z, scale**n)
    return a


def peak(n):
    return sum(factorial(n) // i for i in range(1, n + 1))


def bridge(n):
    d = [1] + [0] * n
    for _ in range(n):
        d = [sum(d[max(0, j - 3) : j + 1]) for j in range(n + 1)]
    return d[n]


def shared(n):
    return tuple(tuple(j for j in range(n) if j != i) for i in range(n))


def circle(n):
    return tuple(
        tuple((i + (j + 1) // 2 * (1 if j % 2 else -1)) % n for j in range(1, n)) for i in range(n)
    )


def reverse_two(n):
    return tuple(w[:-2] + w[-2:][::-1] if i in (0, n - 1) else w for i, w in enumerate(shared(n)))


def fair(p, v):
    return all(p[i] <= p[j] + r for i, w in enumerate(v) for r, j in enumerate(w, 1))


def box(n):
    return [p for p in product(range(n), repeat=n) if min(p) == 0]


def histogram(v):
    n = len(v)
    r = [0] * n
    for p in box(n):
        if fair(p, v):
            r[sum(p) % n] += 1
    return r


def exhaustive(n):
    P = box(n)
    M = []
    for i, w in enumerate(shared(n)):
        # Relabel the alternatives of room zero in order of preference.
        ws = [w] if i == 0 else permutations(w)
        M.append(
            {
                v: sum(
                    1 << k
                    for k, p in enumerate(P)
                    if all(p[i] <= p[j] + r for r, j in enumerate(v, 1))
                )
                for v in ws
            }
        )
    R = [sum(1 << i for i, p in enumerate(P) if sum(p) % n == r) for r in range(n)]
    lo, hi, best = len(P), 0, 0
    mass = total = 0
    maxima = set()
    for V in product(*M):
        t = -1
        for i, w in enumerate(V):
            t &= M[i][w]
        c = t.bit_count()
        lo = min(lo, c)
        if c > hi:
            hi = c
            maxima.clear()
        if c == hi:
            maxima.add(V)
        if c > best and c % n == 0 and all((t & m).bit_count() == c // n for m in R):
            best = c
        total += 1
        mass += c
    common = set()
    for i in range(n):
        L = list(range(1, n))
        L.insert(i, 0)
        common.add(tuple(tuple(x for x in L if x != j) for j in range(n)))
    assert maxima == common and hi == peak(n)
    assert Q(mass, total) == estimate(n)
    if n >= 3:
        assert lo == bridge(n)
    if n >= 4:
        assert best == n * peak(n - 1)
    print("all", n, total, lo, hi, "balanced", best, "mean", Q(mass, total))


def heuristic(h):
    """Coordinate maximization for h possible levels, with floating point arithmetic."""
    w = [(h - i) / h for i in range(h + 1)]
    for _ in range(250):
        for j in range(1, h):
            l, r = w[j + 1], w[j - 1]
            for _ in range(40):
                t = (l + r) / 2
                if t <= w[j + 1] or t >= w[j - 1]:
                    break
                slope = log((w[j - 1] - t) / (t - w[j + 1])) + log(w[j - 1]) + w[j + 1] / t
                if slope > 0:
                    l = t
                else:
                    r = t
            w[j] = (l + r) / 2
    return exp(sum(-(x - y) * log(x - y) + y * log(x) for x, y in zip(w, w[1:])))


def examples():
    def bars(a, names, mark=()):
        return ["bars", a, list(map(str, names)), list(mark)]

    return {
        421: [
            (
                "Shared order",
                ["ribbon", ["12", "02", "01"]],
                "Read each row from best to worst alternative, after removing its home room.",
            ),
            (
                "Four extra choices",
                ["ribbon", ["102", "120", "210", "220"]],
                "Alongside seven binary vectors, four fair vectors have a rent of two.",
            ),
        ],
        422: [
            (
                "Five rooms",
                ["circle", list("01234"), [[i, (i + 1) % 5, 0] for i in range(5)], []],
                "Each person ranks the clockwise neighbor first and the other neighbor second.",
            ),
            (
                "Price differences",
                bars([1, 2, 3, 2, 1], "01234", [2]),
                "The forward increments are 1, 1, −1, −1 and 0. Subtract the minimum to normalize.",
            ),
        ],
        423: [
            (
                "Before reversing",
                bars(histogram(shared(4)), range(4)),
                "Fair vector counts by residue of total rent for a shared list.",
            ),
            (
                "After two reversals",
                bars(histogram(reverse_two(4)), range(4)),
                "All four residues now have exactly eleven fair vectors.",
            ),
        ],
        424: [
            (
                "Possible rent levels",
                bars([3, 2, 1, 1], range(4)),
                "Seven roommates with three paying zero. The most expensive room has few safe first choices.",
            ),
            (
                "Mean growth",
                [
                    "plot",
                    [[round(float(estimate(n + 1) / estimate(n)), 5) for n in range(2, 8)]],
                    ["ratio"],
                ],
                "Ratios of consecutive means from two to eight rooms.",
            ),
        ],
    }


def main(large):
    for n in range(2, 6 if large else 5):
        exhaustive(n)
    for n in range(4, 7 if large else 6):
        r = histogram(reverse_two(n))
        print("examples", n, histogram(shared(n)), histogram(circle(n)), r)
        assert r == [peak(n - 1)] * n
        assert sum(histogram(circle(n))) == bridge(n)
    prev = estimate(1)
    for n in range(2, 13 if large else 9):
        a = estimate(n)
        print("mean", n, float(a), "ratio", float(a / prev))
        prev = a
    for h in [3, 6, 11]:
        print("fixed-level trial", h, heuristic(h))


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    main(p.parse_args().large)
