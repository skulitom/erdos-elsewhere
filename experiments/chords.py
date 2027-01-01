"""Exact enumeration for Chords. Use --large to repeat the 24-point optimization."""
from fractions import Fraction
from functools import lru_cache
from itertools import combinations
import sys


def cross(a, b):
    i, j = a
    x, y = b
    return (i < x < j) != (i < y < j)


def span(n, e):
    i, j = e
    return min(j-i, 2*n-j+i)


def score(m):
    return sum(span(len(m), e)**2 for e in m)


def layout(n, a):
    return [(i, n+a-1-i) for i in range(a)] + [(a+j, 2*n-1-j) for j in range(n-a)]


def legal(remaining, prev=(), neighborhoods=()):
    if not remaining:
        yield prev, neighborhoods
        return
    i = remaining[0]
    for k, j in enumerate(remaining[1:], 1):
        e = (i, j)
        voters = [t for t, b in enumerate(prev) if cross(e, b)]
        mask = sum(1 << t for t in voters)
        if any(mask & neighborhoods[t] for t in voters):
            continue
        new = list(neighborhoods)
        for t in voters:
            new[t] |= 1 << len(prev)
        yield from legal(remaining[1:k]+remaining[k+1:], prev+(e,), tuple(new)+(mask,))


def balances(rows, gap):
    return any(all(abs(2*(m & r).bit_count()-r.bit_count()) <= gap for r in rows)
               for m in range(1 << (len(rows)-1)))


def spectrum(n):
    # Enumerate by decreasing span, so each whole chord inside an arc is
    # charged exactly when it is added. The diameter uses the arc (0,n).
    edges = {}
    for d in range(1, n+1):
        edges[d] = []
        for i in range(2*n):
            if d == n-1 and i != min(i % n, (-d-i) % n):
                continue  # half-turn and reflection preserving the fixed diameter
            j = (i+d) % (2*n)
            inner = sum(1 << ((i+s) % (2*n)) for s in range(1, d))
            edges[d].append(((1 << i) | (1 << j), tuple(sorted((i, j))), inner))
    best, witness = n*n, None

    def visit(d, mask, waste, stack):
        nonlocal best, witness
        if not d:
            best, witness = waste, [x[1] for x in stack]
            return
        for t in edges[d]:
            if mask & t[0]:
                continue
            cost = waste
            for _, _, region in stack:
                if region & t[0] == t[0]:
                    cost += 1
                    if cost >= best:
                        break
            if cost < best:
                visit(d-1, mask | t[0], cost, stack+[t])

    first = edges[n][0]
    visit(n-1, first[0], 0, [first])
    assert sorted(x for e in witness for x in e) == list(range(2*n))
    assert [span(n, e) for e in witness] == list(range(n, 0, -1))
    total = sum(cross(a, b) for a, b in combinations(witness, 2))
    assert 4*(best+total) == n*(n-1)
    return total, witness


@lru_cache(None)
def ways(word):
    if not word:
        return 1
    return sum(ways(word[1:i])*ways(word[i+1:]) for i in range(1, len(word), 2)
               if word[0] != word[i])


def popular(word):
    return max((ways(word[i+1:j])*ways(word[j+1:]+word[:i]), (i, j))
               for i in range(len(word)) for j in range(i+1, len(word), 2)
               if word[i] != word[j])


def representatives(n):
    for choose in combinations(range(1, 2*n), n-1):
        word = "R"+"".join("R" if i in choose else "B" for i in range(1, 2*n))
        if word != "RB"*n and all(word >= word[k:]+word[:k] for k in range(1, 2*n)):
            yield word


CYCLE = [(0, 3), (2, 5), (4, 7), (6, 9), (1, 8)]


def examples():
    def color_frame(word):
        freq, (i, j) = popular(word)
        return (word, ["circle", list(word), [[i, j, 1]], [2 if c == 'R' else 0 for c in word]],
                f"The highlighted chord occurs in {freq} of {ways(word)} matchings, the highest count.")

    def vote_frame(signs):
        votes = [sum(s for b, s in zip(CYCLE, signs) if b != a and cross(a, b)) for a in CYCLE]
        colors = [2 if signs[i] > 0 else 0 for i in range(5)]
        return (str(signs.count(1))+" red", ["circle", list("AEBACBDCED"),
                [[u, v, c] for (u, v), c in zip(CYCLE, colors)],
                [colors[ord(x)-65] for x in "AEBACBDCED"]],
                "Red minus teal among the neighbors of A through E is "+", ".join(map(str, votes))+".")

    hi = [(0, 5), (2, 6), (4, 7), (1, 3), (8, 9)]
    lo = [(0, 5), (2, 6), (1, 8), (7, 9), (3, 4)]
    return {
        36: [(f"{a} + {4-a}", ["circle", list(range(8)),
              [[i, j, int(k >= a)] for k, (i, j) in enumerate(layout(4, a))]],
              f"The squared spans add to {score(layout(4, a))}. Each color is a nested stack.")
             for a in [2, 1, 0]],
        37: [(f"{e} crossings", ["circle", list(range(10)),
              [[i, j, k] for k, (i, j) in enumerate(m)]],
              f"All five lengths occur. Whole chords inside shorter arcs cost {5-e} crossings.")
             for e, m in [(3, lo), (4, hi)]],
        38: [color_frame(w) for w in ["RBRBRBRB", "RBRBBRBR", "RRRRBBBB"]],
        39: [vote_frame(s) for s in [[1]*5, [1, -1, 1, -1, 1], [1, -1, -1, -1, 1]]]
    }


if __name__ == "__main__":
    for n, record in enumerate([1, 8, 17, 40, 75, 136, 203, 304], 1):
        best = count = 0
        for chords, rows in legal(list(range(2*n))):
            count += 1
            best = max(best, score(chords))
            if n <= 7:
                assert balances(rows, 2)
        assert best == record == max(score(layout(n, a)) for a in range(n+1))
        print("EE-036", n, best, "diagrams", count)
    assert sum(cross(a, b) for a, b in combinations(CYCLE, 2)) == 5
    assert not balances([sum(1 << j for j, b in enumerate(CYCLE) if a != b and cross(a, b))
                         for a in CYCLE], 1)
    print("EE-039 checked all legal diagrams through seven chords and the lower bound")
    for n, target in [(4, 2), (5, 4), (8, 12), (9, 15), (12, 28)]:
        if n == 12 and "--large" not in sys.argv:
            continue
        actual, witness = spectrum(n)
        assert target == actual
        print("EE-037", n, actual, witness)
    for n in range(2, 11):
        s = n//2
        arcs = "RB"*s+"BR"*(n-s)
        best = min(Fraction(popular(w)[0], ways(w)) for w in representatives(n))
        assert best == Fraction(s+1, 4*s-2) == Fraction(popular(arcs)[0], ways(arcs))
        print("EE-038", n, best)
