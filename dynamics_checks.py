"""Reproducible finite experiments for Volume 3. Python 3.10+, standard library."""
from functools import cache
from math import isqrt
from pathlib import Path


def check_pixel():
    """Read the tile in the note and update the whole torus simultaneously."""
    note = (Path(__file__).parent / "notes/pixel.md").read_text(encoding="utf-8")
    rows = note.split("```text\n")[1].split("```")[0].strip().splitlines()
    assert len(rows) == 11 and all(len(r) == 11 and set(r) <= set(".#") for r in rows)
    board = [[int(c == "#") for c in row] for row in rows]
    trace = []
    for _ in range(13):
        trace.append(board[5][5])
        board = [[int(board[y][x] + board[y][x-1] + board[y][(x+1) % 11] +
                      board[y-1][x] + board[(y+1) % 11][x] >= 3)
                  for x in range(11)] for y in range(11)]
    assert "".join(map(str, trace)) == "0010011101100"
    assert trace[::2] == [0, 1, 0, 1, 0, 1, 0]
    print("EE-008  Six even-time changes in twelve ticks.")


def check_cups():
    """Count candidate words for EE-009 and replay the witnesses using integers."""
    hits = [0] * 15

    def visit(t, p, a, b, c):
        # The latest pair has numerators (p, p). Each remaining cup is a choice.
        if abs(5*p - (1 << t)) == 1:
            hits[t] += 1
        if t < 14:
            visit(t+1, p+a, 2*p, 2*b, 2*c)
            visit(t+1, p+b, 2*p, 2*a, 2*c)
            visit(t+1, p+c, 2*p, 2*a, 2*b)

    visit(1, 1, 0, 0, 0)
    assert hits[2::2] == [3, 12, 24, 108, 384, 1080, 3672]

    def mix(x, i, j):
        y = [2*v for v in x]
        y[i] = y[j] = x[i] + x[j]
        return y

    words = ["12", "1213", "123142", "12134141", "1213141423",
             "123413414242", "12341314214141"]
    for k, word in enumerate(words, 1):
        x = [1, 0, 0, 0, 0]
        for j in map(int, word):
            x = mix(x, 0, j)
        assert len(word) == 2*k and abs(5*x[0] - 4**k) == 1
        if k == 4:
            assert x == [51, 51, 64, 48, 42]
        for i, j in [(1, 2), (3, 4), (1, 3), (2, 4)]:
            x = mix(x, i, j)
        if k == 4:
            assert x == [816, 820, 820, 820, 820]
        assert max(x) - min(x) == 4
        x = mix(x, 0, 1)
        assert max(x) - min(x) == 4

    # Independent exhaustive check, quotienting only by relabeling.
    states = {(0, 0, 0, 0, 1)}
    for t, best in enumerate([1, 1, 2, 2, 2, 2, 2, 4, 4, 4, 4]):
        assert min(x[-1] - x[0] for x in states) == best
        if t < 10:
            states = {tuple(sorted(mix(x, i, j))) for x in states
                      for j in range(5) for i in range(j)}
    print(f"EE-009  Hits at even times 2 to 14 {hits[2::2]}. "
          "Checked all spreads through 10 moves and witnesses through 19.")


def partitions(n, low=1):
    """Yield partitions as nondecreasing tuples, once each."""
    for h in range(low, n // 2 + 1):
        for rest in partitions(n-h, h):
            yield (h,) + rest
    yield (n,)


def pile_step(p):
    # The first copy of each distinct height contributes one card.
    heights = []
    taken = 0
    for i, h in enumerate(p):
        if i == 0 or p[i-1] != h:
            taken += 1
            h -= 1
        if h:
            heights.append(h)
    return tuple(sorted(heights + [taken]))


def check_piles():
    assert pile_step((1, 2, 2, 5)) == (1, 2, 3, 4)
    count = 0
    for n in range(1, 41):
        @cache
        def duration(p):
            q = pile_step(p)
            assert sum(q) == n and (p == q) == (len(set(p)) == p[-1])
            return 0 if p == q else 1 + duration(q)

        k = (isqrt(8*(n-1)+1)-1)//2
        target = k*(k+1)//2
        winners = []
        for p in partitions(n):
            count += 1
            t = duration(p)
            assert t <= p[-1]-1 and t <= target
            if t == target:
                winners.append(p)
        assert winners == [(n,)]
        duration.cache_clear()
    assert count == 215307
    print(f"EE-010  Single pile uniquely slowest among {count:,} starts at sizes 1 to 40.")


def shift(x, n):
    """Bit zero represents the first bulb."""
    return (x >> 1) | ((x & 1) << (n-1))


def rotations(x, n):
    for _ in range(n):
        yield x
        x = shift(x, n)


def bright(n):
    return sum(1 << i for i in range(n) if i % 3 != 1)


def score(x, n):
    total = 0
    for _ in range(n):
        total += x.bit_count()
        x ^= shift(x, n)
    assert x == 0
    return total


def interleave(a, b, m):
    return sum((((a >> i) & 1) + 2*((b >> i) & 1)) << (2*i) for i in range(m))


def extend(near, m):
    """Find all starts within ceil(2m/3) of the record, up to rotation.

    Uses the pencil-and-paper bound on even starts in notes/lights.md.
    In a near record, two of A,C,D must be near records of size m.
    Rotate both together so the first of the two is a representative.
    """
    n = 2*m
    limit = score(bright(n), n) - (n+2)//3
    mask = (1 << m) - 1
    words = {y for x in near for y in rotations(x, m)}
    found = {}

    @cache
    def w(x):
        return score(x, m)

    def test(a, b):
        if a.bit_count() % 2 != 1 or b.bit_count() % 2 != 0:
            return
        total = w(a) + w(b) + w(a ^ b) + w(b ^ shift(a, m))
        if total >= limit:
            x = interleave(a, b, m)
            assert score(x, n) == total
            found[min(rotations(x, n))] = total

    for u in near:
        for v in words:
            test(u, u ^ v)            # A,C
            test(u, shift(u, m) ^ v)  # A,D
            # C,D determine F(A). The two preimages are complements.
            y = u ^ v
            a = 0
            while y:
                a ^= y
                y >>= 1
            assert a ^ shift(a, m) == u ^ v
            test(a, a ^ u)
            test(a ^ mask, a ^ mask ^ u)
    return found


def check_lights():
    for n, best, second, count in [(4, 11, 9, 4), (8, 41, 39, 24), (16, 159, 153, 48)]:
        scores = [score(x, n) for x in range(1 << n)]
        p = bright(n)
        assert max(scores) == best
        assert {x for x, s in enumerate(scores) if s == best} == set(rotations(p, n))
        assert max(s for s in scores if s != best) == scores[p ^ ((1 << n)-1)] == second
        assert scores.count(second) == count
        print(f"EE-011  {n:4} bulbs     best {best:6}    next {second:6}    ties {count:4}")

    # Independent exhaustive 32-bulb check with pruning. For even starts
    # C,D are even and the sum is at most 2*159 + 2*148 = 614.
    assert max(s for x, s in enumerate(scores) if x.bit_count() % 2 == 0) == 148
    odds = [x for x, s in enumerate(scores) if x.bit_count() % 2 and s >= 159-10]
    evens = [x for x, s in enumerate(scores) if not x.bit_count() % 2 and s >= 148-10]
    top = {}
    for a in odds:
        sa = shift(a, 16)
        for b in evens:
            value = scores[a] + scores[b] + scores[a ^ b] + scores[sa ^ b]
            if value >= 615:
                top[interleave(a, b, 16)] = value
    for seed, value in [(bright(32), 625), (bright(32) ^ ((1 << 32)-1), 615)]:
        for x in rotations(seed, 32):
            if (x & 0x55555555).bit_count() % 2:
                assert top.pop(x) == value
    assert not top

    near = {min(rotations(x, 16)) for x, s in enumerate(scores) if s >= 159-6}
    for k in range(5, 11):
        n = 1 << k
        near = extend(near, n//2)
        p = bright(n)
        q = p ^ ((1 << n)-1)
        best, second = score(p, n), score(q, n)
        assert near == {min(rotations(p, n)): best, min(rotations(q, n)): second}
        assert 15*best == 9*n*n + 5*n + (-1)**k
        assert len(set(rotations(q, n))) == n
        print(f"EE-011  {n:4} bulbs     best {best:6}    next {second:6}    ties {n:4}")


if __name__ == "__main__":
    check_pixel()
    check_cups()
    check_piles()
    check_lights()
