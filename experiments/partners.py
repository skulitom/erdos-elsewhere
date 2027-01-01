"""Latin preferences, EE-068 through EE-071. Add --large for all 9,408 order-six boards."""
import sys
from collections import Counter
from fractions import Fraction
from itertools import groupby, permutations
from math import comb, factorial


def board(*rows):
    n = len(rows)
    a = tuple(tuple(int(x, 16) for x in r) for r in rows)
    assert all(sorted(r) == list(range(n)) for r in a + tuple(zip(*a)))
    return a


EIGHT = board("01234567", "10325476", "23146705", "32417650",
              "45673012", "54760321", "67051243", "76502134")
ELEVEN = board("0123457869A", "20153467A89", "120453967A8", "345268A9017",
               "5346278A901", "4639A251870", "75689A40132", "679A8015324",
               "89A17602543", "A8701923465", "9A870134256")
VETO = board("012345", "103254", "254103", "345012", "430521", "521430")
MARKS = [(0,0),(0,1),(0,2),(1,2),(1,4),(1,5)]
EQUAL = board("0123", "1032", "2310", "3201")


def reduced(n):
    options = [[] for _ in range(n)]
    for row in permutations(range(n)):
        options[row[0]].append(row)

    def fill(rows):
        if len(rows) == n:
            yield rows
            return
        for r in options[len(rows)]:
            if all(all(i != j for i, j in zip(r, q)) for q in rows):
                yield from fill(rows+(r,))
    yield from fill((tuple(range(n)),))


def stable(a, p):
    return all(not a[i][p[i]] > a[i][p[j]] > a[j][p[j]]
               for i in range(len(a)) for j in range(len(a)))


def cuts(a):
    """Bit masks for unions of cycles at each threshold."""
    n = len(a)
    f = [[r.index(t) for r in a] for t in range(n)]
    for t in range(n-1):
        choices = [0]
        seen = set()
        for i in range(n):
            if i in seen:
                continue
            mask = 0
            while i not in seen:
                seen.add(i)
                mask |= 1 << i
                i = f[t].index(f[t+1][i])
            choices += [s | mask for s in choices]
        yield choices


def solutions(a, choices):
    # Stable selections give nested masks. For the converse we check stability directly.
    n = len(a)

    def visit(seq, last):
        if len(seq) == n-1:
            p = tuple(row.index(sum(s >> i & 1 for s in seq)) for i, row in enumerate(a))
            if len(set(p)) == n and stable(a, p):
                yield p
            return
        for x in choices[len(seq)]:
            if x & last == x:
                yield from visit(seq + [x], x)
    return list(visit([], (1 << n)-1))


def can_hit(a, matchings, cap):
    def visit(t, missed, rows, cols):
        if t == len(a):
            return not missed
        for i, row in enumerate(a):
            j = row.index(t)
            if rows.count(i) < cap and cols.count(j) < cap:
                if visit(t+1, [p for p in missed if p[i] != j], rows+[i], cols+[j]):
                    return True
        return False
    return visit(0, matchings, [], [])


def inspect(n):
    count = exceptional = uniform = span = 0
    for a in reduced(n):
        count += 1
        choices = list(cuts(a))
        ps = solutions(a, choices)
        if n <= 5 or a == VETO:
            assert set(ps) == {p for p in permutations(range(n)) if stable(a,p)}
        for p in ps:
            vals = [row[j] for row, j in zip(a, p)]
            span = max(span, max(vals)-min(vals))
        if not can_hit(a, ps, 2):
            exceptional += 1
            assert can_hit(a, ps, 3)
        freq = Counter((i,j) for p in ps for i,j in enumerate(p))
        if len(freq) == n*n and len(set(freq.values())) == 1:
            uniform += 1
            assert any(len(c) == 2 for c in choices)
    return count, exceptional, uniform, span


def shifts(w):
    if len(w) == 1:
        return 1
    return sum(shifts(tuple(x//2 for x in run))**2
               for _, run in groupby(w, lambda x: x%2))


def mean(n):
    if n == 2:
        return Fraction(2)
    h, total = n//2, Fraction(0)
    for k in range(1,h+1):
        # Parity words with a distinguished run of length k, at an end or in the interior.
        ways = 2*(2*comb(n-k-1,h-k) + (n-k-1)*comb(n-k-2,h-k))
        squares = sum(shifts(t)**2 for t in permutations(range(h), k))
        total += Fraction(ways*squares*factorial(h-k), comb(n,h)*factorial(h))
    return total


def render(a):
    return ["ribbon", ["".join("0123456789A"[x] for x in row) for row in a]]


def examples():
    return {
        68: [
            ("Eight", render(EIGHT), "Select the main diagonal. The ranks run from zero up to four."),
            ("Eleven", render(ELEVEN), "A stands for ten. The diagonal ranges from zero to six."),
            ("Ranks", ["bars", [r[i] for i,r in enumerate(ELEVEN)]], "The eleven selected values leave two intermediate numbers unused."),
        ],
        69: [
            ("Board", render(VETO), "One of the two reduced six-by-six boards that need a third mark in a line."),
            ("Marks", ["grid", ["".join("+" if (i,j) in MARKS else "." for j in range(6)) for i in range(6)]],
             "These six marks touch all 48 stable matchings. Each of the first two rows has three marks."),
        ],
        70: [
            ("Numbers", render(EQUAL), "Each number occurs once per row and column."),
            ("Cut", ["grid", ["".join("*" if x < 2 else "+" for x in r) for r in EQUAL]],
             "Each of the eight stable matchings stays in one color. Every cell occurs twice."),
        ],
        71: [
            ("Four", ["ribbon", ["0123","0213"]], "The first order gives four stable matchings. The second gives eight."),
            ("Eight", ["ribbon", ["01234567","04261537"]], "At order eight the alternating parity order gives eight. The recursively grouped order gives 128."),
        ],
    }


if __name__ == "__main__":
    for a in (EIGHT, ELEVEN):
        assert stable(a, list(range(len(a))))
        print("Stable diagonal", [r[i] for i,r in enumerate(a)])
    ps = solutions(VETO, list(cuts(VETO)))
    assert len(ps) == 48 and not can_hit(VETO, ps, 2)
    assert sorted(VETO[i][j] for i,j in MARKS) == list(range(6))
    assert all(any(p[i] == j for i,j in MARKS) for p in ps)
    assert len(solutions(EQUAL, list(cuts(EQUAL)))) == 8
    for n in range(2, 7 if "--large" in sys.argv else 6):
        result = inspect(n)
        print(n, "boards, cap-two failures, uniform boards, maximum span", result)
        if n == 6:
            assert result == (9408, 2, 430, 2)

    for n in (2,4,8,16):
        q = mean(n)
        print("Mean at", n, q)
        if n <= 8:
            assert q == Fraction(sum(map(shifts, permutations(range(n)))), factorial(n))
        if n <= 4:
            for w in permutations(range(n)):
                a = [[w.index((j-i)%n) for j in range(n)] for i in range(n)]
                assert shifts(w) == sum(stable(a,p) for p in permutations(range(n)))
    assert mean(16) == Fraction(3451216,6825)
