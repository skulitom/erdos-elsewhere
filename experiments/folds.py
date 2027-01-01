"""EE-064 through EE-067. Use --large to extend the three growing tables."""
import sys
from bisect import bisect_left
from functools import cache


def fold(row, right, k, ordered=False):
    assert 0 < 2*k <= len(row)
    w = row[::-1] if right else row
    pairs = zip(w[:k][::-1], w[k:2*k])
    joined = tuple((x[::-1] if ordered else x) + y for x, y in pairs) + w[2*k:]
    return joined[::-1] if right else joined


@cache
def work(w):
    if len(w) == 1:
        return 0
    # Reflecting the whole strip preserves all future costs.
    return min(sum(v[:k]) + work(fold(v, False, k))
               for k in range(1, len(w)//2 + 1) for v in (w, w[::-1]))


def punch(limit):
    possible = [set()]
    for n in range(1, limit+1):
        words = {"0"*i + "1" + "0"*(n-i-1) for i in range(n)}
        for k in range(1, n//2+1):
            for s in possible[n-k]:
                words.add(s[:k][::-1]+s)
                words.add(s+s[-k:][::-1])
        possible.append(words)
    return possible


def reachable(n, ordered=False):
    rows = [set() for _ in range(n+1)]
    rows[n].add(tuple((i,) for i in range(n)) if ordered else (1,)*n)
    for w in range(n, 1, -1):
        for p in rows[w]:
            for k in range(1, w//2+1):
                for b in (False, True):
                    rows[w-k].add(fold(p, b, k, ordered))
        if ordered:
            rows[w].clear()
    return rows


def compositions(n):
    if n == 0:
        yield ()
    for x in range(1, n+1):
        for tail in compositions(n-x):
            yield (x,) + tail


def lis(p):
    tails = []
    for x in p:
        k = bisect_left(tails, x)
        if k == len(tails):
            tails.append(x)
        else:
            tails[k] = x
    return len(tails)


def example_work():
    w = (1,)*7
    yield w, 0
    for side, k in [(False, 2), (False, 1), (True, 2), (True, 1)]:
        paid = sum(w[-k:] if side else w[:k])
        w = fold(w, side, k)
        yield w, paid


def examples():
    return {
        64: [(title, ["bars", list(w)], f"{desc} The move costs {cost}.")
             for (w, cost), (title, desc) in zip(example_work(), [
                 ("Start", "Seven flat panels."),
                 ("Left 2", "Two panels land on the next two."),
                 ("Left 1", "One double layer moves."),
                 ("Right 2", "Two single layers land on the left stacks."),
                 ("Right 1", "The last two panels bring total work to eight."),
             ])],
        65: [
            ("Mirror", ["ribbon", ["010", "010010"]], "Mirror the whole word. The holes are three apart."),
            ("Extend", ["ribbon", ["010", "0010", "01000010"]], "Duplicate the leading zero first. Now the holes are five apart."),
            ("Blocked", ["ribbon", ["010000110010"]], "The runs pass the parity test, but neither end permits a first fold."),
        ],
        66: [
            ("Double", ["bars", [2,4,2,4,2]], "No sequence starting from fourteen panels makes these heights."),
            ("One step left", ["bars", [2,2,2,2,2,6,2,6,4], [], [0,1,2,3]], "With 28 panels, the four highlighted columns can be turned over."),
            ("Scale four", ["bars", [4,8,4,8,4]], "The same ratio becomes possible."),
        ],
        67: [
            ("Six panels", ["ribbon", ["401235"," 01235"]], "Read top to bottom from the left. Skip the 4."),
            ("Ten panels", ["ribbon", ["8401235679","  01235679"]], "Repeat the same three turns. Skip 8 and 4 to keep eight labels."),
        ],
    }


if __name__ == "__main__":
    large = "--large" in sys.argv
    stop = 26 if large else 20
    assert list(example_work())[-1] == ((7,), 2)
    costs = [work((1,)*n) for n in range(1, stop+1)]
    assert (costs[6], costs[7], costs[15]) == (8,10,26)
    if large:
        assert costs[25] == 51
    print("Work", costs)
    work.cache_clear()

    words = punch(stop)
    counts = list(map(len, words))
    assert (counts[12], counts[20]) == (434, 12856)
    assert "010000110010" not in words[12]
    assert all(counts[n]*2**n > 3**n for n in range(2, stop+1))
    if large:
        assert counts[26] == 151764
    print("Punched subsets", counts[1:])
    del words

    missed = []
    for m in range(1, 8):
        rows = reachable(2*m)
        missed.extend(p for p in compositions(m) if tuple(2*x for x in p) not in rows[len(p)])
    assert missed == [(1,2,1,2,1)]
    row = (1,)*28
    for move in (6,1,2,-1,-2,-1,-6,-4):
        row = fold(row, move > 0, abs(move))
    assert row == (4,8,4,8,4)
    print("Missed at double scale", missed, "at scale four", row)

    best = []
    for n in range(1, 16 if large else 13):
        stacks = reachable(n, True)[1]
        best.append(max(lis(p) for p, in stacks))
        assert best[-1] == (3*n+2)//4
    if large:
        assert len(stacks) == 99044
    print("Longest increasing subsequence", best)
