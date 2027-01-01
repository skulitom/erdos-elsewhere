"""Uniform linear extensions by dynamic programming on order ideals."""
from functools import lru_cache
from fractions import Fraction
from math import comb
import sys


def orders(n):
    """Append an element whose predecessors form a downward closed set."""
    def visit(pred, ideals):
        i = len(pred)
        if i == n:
            yield pred
            return
        for p in ideals:
            extra = [s | (1 << i) for s in ideals if s & p == p]
            yield from visit(pred+(p,), ideals+extra)
    yield from visit((), [0])


@lru_cache(None)
def members(mask):
    return tuple(i for i in range(mask.bit_length()) if mask >> i & 1)


def stats(pred):
    n = len(pred)
    full = (1 << n)-1

    @lru_cache(None)
    def ready(s):
        return tuple(i for i in members(s) if not s & pred[i])

    @lru_cache(None)
    def suffixes(s):
        return 1 if not s else sum(suffixes(s ^ (1 << i)) for i in ready(s))

    count = suffixes(full)
    first = [suffixes(full ^ (1 << i)) if not pred[i] else 0 for i in range(n)]
    states = {full: 1}
    before = [[0]*n for _ in range(n)]
    ranks = [0]*n
    width = jumps = 0
    while states:
        nxt = {}
        for s, ways in states.items():
            choices = ready(s)
            width = max(width, len(choices))
            for i in choices:
                r = s ^ (1 << i)
                through = ways*suffixes(r)
                ranks[i] += (n-r.bit_count())*through
                for j in members(r):
                    before[i][j] += through
                for j in choices:
                    if i != j:
                        jumps += ways*suffixes(r ^ (1 << j))
                nxt[r] = nxt.get(r, 0)+ways
        states = nxt
    assert sum(first) == count and sum(ranks) == n*(n+1)//2*count
    return count, first, ranks, before, jumps, width


def has_matching(edges, k, used=0, start=0):
    if k == 0:
        return True
    for t in range(start, len(edges)):
        i, j = edges[t]
        b = (1 << i) | (1 << j)
        if not b & used and has_matching(edges, k-1, used | b, t+1):
            return True
    return False


def chains(pred):
    # An equivalence relation has identical neighborhoods at adjacent points.
    rel = [(1 << i) | p | sum(1 << j for j, q in enumerate(pred) if q >> i & 1)
           for i, p in enumerate(pred)]
    return all(rel[i] == rel[j] for i, s in enumerate(rel) for j in members(s))


def two_chains(a, b):
    m = comb(a+b, a)
    total = 0
    for i in range(1, a+1):
        for j in range(1, b+1):
            r = i+j-1
            x = sum(comb(r, k)*comb(a+b-r, a-k) for k in range(i, min(a, r)+1))
            total += 2*x*(m-x)
    return Fraction(total, a*b*m*m)


def check(n):
    limit = two_chains(n//2, n-n//2)
    peak = Fraction(1)
    equality = checked = 0
    for p in orders(n):
        checked += 1
        m, first, ranks, b, jumps, width = stats(p)
        free = [(i, j) for j in range(n) for i in range(j) if not (p[j] >> i & 1)]
        for i, j in free:
            assert b[i][j]+b[j][i] == m
        edges = [(i, j) for i, j in free if m <= 4*min(b[i][j], b[j][i])]
        assert has_matching(edges, width//2), ("EE-060", p)
        diff = n*jumps-2*len(free)*m
        assert diff >= 0 and (diff == 0) == chains(p), ("EE-061", p)
        equality += diff == 0
        a = min(first[i] for i in range(n) if ranks[i] == min(ranks))
        y = max(first)
        assert 2*a >= y and 4*n*(2*a-y)**2 >= y*y, ("EE-062", p)
        if free:
            d = sum(2*b[i][j]*b[j][i] for i, j in free)
            peak = min(peak, Fraction(d, len(free)*m*m))
    assert limit == peak, ("EE-063", n, limit, peak)
    print("n", n, "orders", checked, "jump equalities", equality, "minimum distance", peak)


def examples():
    pred = (0, 0, 0, 0, 1, 14, 14)
    size, first, ranks, *_ = stats(pred)
    letters = list("ABCDEFG")
    return {
        60: [("One constraint", ["ribbon", ["ABC", "ACB", "BAC"]],
              "A must precede C. There are exactly three legal rankings."),
             ("Before B", ["bars", [2, 1], ["A before B", "C before B"]],
              "Counts out of three. Each comparison is informative, but they share B."),
             ("Two chains", ["ribbon", ["ABC", "DEF"]],
              "Pair A with D. Interchanging the chains reverses this comparison in exactly half the rankings.")],
        61: [("A precedes both", ["ribbon", ["ABC", "ACB"]],
              "The last two items can trade places in either ranking. The mean is one swap."),
             ("Only A before C", ["ribbon", ["ABC", "ACB", "BAC"]],
              "There are two possible swaps in the top row and one in each other row. The mean is 4/3.")],
        62: [("The constraints", ["graph", [[0, 0], [2, 0], [3, 0], [4, 0], [0, 1.5], [2.3, 1.5], [3.7, 1.5]],
               [[0, 4, 1], [1, 5], [1, 6], [2, 5], [2, 6], [3, 5], [3, 6]], letters, [1, 0, 0, 0, 1, 0, 0]],
              "Read upward along the links. A precedes E. Each of B, C and D precedes both F and G."),
             ("Expected rank", ["bars", [x/size for x in ranks], letters, [0, 1, 2, 3]],
              "A, B, C and D all average rank 8/3."),
             ("First places", ["bars", first, letters, [0]], "Out of 252 rankings, A leads 72 and each of B, C and D leads 60.")],
        63: [("Two and two", ["ribbon", ["AABB", "ABAB", "ABBA", "BAAB", "BABA", "BBAA"]],
              "The six ways to interleave two ordered pairs. The expected fraction of disagreements is 7/18."),
             ("Larger chains", ["bars", [float(two_chains(n//2, n-n//2)) for n in range(2, 11)], list(range(2, 11))],
              "Expected fraction of disagreements between independent rankings, by total number of items.")]
    }


if __name__ == "__main__":
    m, first, ranks, *_ = stats((0, 0, 0, 0, 1, 14, 14))
    assert (m, first, ranks) == (252, [72, 60, 60, 60, 0, 0, 0], [672]*4+[1344, 1512, 1512])
    assert [two_chains(i//2, i-i//2) for i in (4, 5, 6)] == [Fraction(7, 18), Fraction(9, 25), Fraction(33, 100)]
    for n in range(2, 8 if "--large" in sys.argv else 7):
        check(n)
