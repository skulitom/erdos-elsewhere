"""Exact checks for Moves. Use --large with NumPy for the extended tables."""
from functools import lru_cache, reduce
from operator import xor
import sys


def mex(values):
    n = 0
    while n in values:
        n += 1
    return n


def table(end, ratio=None):
    """No ratio specifies the coin game. Index zero is a sentinel."""
    g = [0]
    for n in range(1, end+1):
        if ratio is None:
            values = {v for d in range(1, (n+1)//2)
                      for v in (g[n-d], g[n-d] ^ g[n-2*d])}
        else:
            values = {g[i] ^ g[n-i] for i in range(1, (n+1)//2)
                      if n-i <= ratio*i}
        g.append(mex(values))
    return g


def extended(end, ratio=None):
    import numpy as np
    g = np.zeros(end+1, dtype=np.int32)
    seen = np.zeros(1 << end.bit_length(), dtype=bool)
    for n in range(3, end+1):
        seen[:n] = False
        if ratio is None:
            d = (n-1)//2
            one = g[n-1:n-d-1:-1]
            two = g[n-2:n-2*d-1:-2]
            seen[one] = True
            seen[one ^ two] = True
        else:
            lo, hi = (n+ratio)//(ratio+1), (n+1)//2
            seen[g[lo:hi] ^ g[n-lo:n-hi:-1]] = True
        # There are fewer than n options, so some entry in this slice is false.
        g[n] = seen[:n].argmin()
        assert not seen[g[n]]
    assert list(g[:1001]) == table(1000, ratio)
    return g.tolist()


@lru_cache(None)
def heads_win(mask):
    for i in range(1, mask.bit_length()+1):
        if mask & (1 << (i-1)):
            for d in range(1, (i+1)//2):
                one = mask ^ (1 << (i-1)) ^ (1 << (i-d-1))
                if not heads_win(one) or not heads_win(one ^ (1 << (i-2*d-1))):
                    return True
    return False


def check_nim(large):
    if large:
        for r, start, last in [(2, 8461, 679), (5, 4767, 592)]:
            end = (r+1)*(start-1)
            g = extended(end, r)
            assert g[start-1] != 1 and all(x == 1 for x in g[start:])
            assert max(i for i, x in enumerate(g) if x == 0) == last
            print("EE-044", r, "tail certificate", start, end, "last zero", last)
        g = extended(80000, 3)
        assert max(i for i, x in enumerate(g) if x == 0) == 3392
    else:
        g = table(2000, 2)
        assert max(i for i, x in enumerate(g) if x == 0) == 679
        print("EE-044 ratio two through 2000. Use --large for tail certificates.")
    g = extended(80000) if large else table(5000)
    for mask in range(1 << 12):
        x = reduce(xor, (g[i+1] for i in range(12) if mask & (1 << i)), 0)
        assert heads_win(mask) == (x != 0)
    zeros = [i for i in range(1, len(g)) if not g[i]]
    expected = [1, 2, 4, 8, 16, 32, 64, 130, 261, 522, 1044, 2091, 4183, 8366, 16735, 33472, 66948]
    assert zeros == [i for i in expected if i < len(g)]
    print("EE-045 losing sizes", zeros)


# One bit per cell, three consecutive bits per column.
TOP = sum(1 << (3*i) for i in range(10))
MID, BOT = TOP << 1, TOP << 2


def neighbors(m):
    return ((m & ~BOT) << 1) | ((m & ~TOP) >> 1) | (m << 3) | (m >> 3)


def moves(m):
    x = m
    while x:
        a = x & -x
        y = neighbors(a) & x
        while y:
            b = y & -y
            yield m ^ a ^ b
            y -= b
        x -= a


def up(m):
    while not m & TOP:
        m >>= 1
    return m


def flip(m):
    return ((m & TOP) << 2) | (m & MID) | ((m & BOT) >> 2)


def parts(m):
    m &= neighbors(m)
    runs = []
    while m:
        c = m & -m
        while True:
            d = c | (neighbors(c) & m)
            if c == d:
                break
            c = d
        m ^= c
        while not c & 7:
            c >>= 3
        v, rev = c, 0
        while v:
            rev = rev*8 + (v & 7)
            v >>= 3
        runs.append(min(up(c), up(rev), up(flip(c)), up(flip(rev))))
    return tuple(sorted(runs))


@lru_cache(maxsize=24000)
def cuts(m):
    return tuple({parts(after) for after in moves(m)})


@lru_cache(None)
def game(state):
    """Both turn orders, with all components competing for the next turn."""
    if not state:
        return 0, 0
    high, low = 0, 100
    for i, piece in enumerate(state):
        if i and piece == state[i-1]:
            continue
        rest = state[:i]+state[i+1:]
        for outcome in cuts(piece):
            a, b = game(tuple(sorted(rest+outcome)))
            high, low = max(high, 1+b), min(low, 1+a)
    return high, low


@lru_cache(None)
def direct(m):
    nxt = [direct(z) for z in moves(m)]
    if not nxt:
        return 0, 0
    return 1+max(b for a, b in nxt), 1+min(a for a, b in nxt)


def display_play(n):
    m = (1 << (3*n))-1
    labels = ["·"]*(3*n)
    turn = 0
    while direct(m)[turn]:
        target = direct(m)[turn]
        nxt = next(z for z in moves(m) if 1+direct(z)[1-turn] == target)
        label = chr(65+sum(x != "·" for x in labels)//2)
        for i in range(3*n):
            if (m ^ nxt) & (1 << i):
                labels[i] = label
        turn, m = 1-turn, nxt
    return ["".join(labels[i::3]) for i in range(3)]


def openings(w):
    # Optimal score difference on all circular intervals of length 1, 2, ...
    diff = list(w)
    n = len(w)
    for step in range(1, n-1):
        diff = [max(x-a, y-b) for x, y, a, b in zip(w, w[step:]+w[:step],
                                                    diff[1:]+diff[:1], diff)]
    total = sum(w)
    return [(total+x-y)//2 for x, y in zip(w, diff[1:]+diff[:1])]


def necklaces(n, ones):
    """One representative per rotation, by extending a repeated prefix."""
    buf = [0]*(n+1)

    def visit(i, period, left):
        if not 0 <= left <= n+1-i:
            return
        if i > n:
            if n % period == 0:
                yield buf[1:]
            return
        buf[i] = buf[i-period]
        yield from visit(i+1, period, left-buf[i])
        if not buf[i-period]:
            buf[i] = 1
            yield from visit(i+1, i, left-1)

    yield from visit(1, 1, ones)


def examples():
    g = table(25, 2)

    def splits(n):
        choices = [(i, n-i) for i in range(1, (n+1)//2) if n-i <= 2*i]
        values = [g[i] ^ g[j] for i, j in choices]
        return (f"Heap {n}", ["segments", [[[0, i, 0, i], [i, n, 1, j]] for i, j in choices]],
                f"Each row is a legal split. Option values are {values}, so the heap value is {g[n]}.")

    def prizes(m):
        w = [1, 0]*m+[0]
        scores = openings(w)
        colors = [1 if x else 3 for x in w]
        t = (4*m+8)//9
        good = [i for i, x in enumerate(scores) if x >= t]
        return (f"{m} prizes", ["circle", scores, [], [0 if i in good else colors[i] for i in range(len(w))]],
                f"Numbers show guaranteed payoffs. Teal marks the {len(good)} openings reaching {t}.")

    return {
        44: [splits(n) for n in (10, 11, 14, 21)],
        45: [(f"From {start}", ["bars", [b-2*a for a, b in zip(z, z[1:])], z[1:]],
              "Each label is a losing size. The bar measures how far it overshoots twice the previous one.")
             for start, z in [(1, [1, 2, 4, 8, 16, 32, 64, 130]),
                              (130, [130, 261, 522, 1044, 2091, 4183, 8366, 16735, 33472, 66948])]],
        46: [(f"Width {n}", ["ribbon", display_play(n)],
              f"Max opens. Each letter marks one domino, in play order. Optimal play stops at {(4*n+1)//3}.")
             for n in (3, 4, 5)],
        47: [prizes(m) for m in (3, 4, 6, 9)]
    }


if __name__ == "__main__":
    from math import comb
    large = "--large" in sys.argv
    check_nim(large)
    for width in range(1, 11 if large else 8):
        board = (1 << (3*width))-1
        answer = game(parts(board))
        assert answer == ((4*width+1)//3,)*2
        if width <= 6:
            assert answer == direct(board)
        print("EE-046", width, answer)
    for m in range(1, 11):
        n = 2*m+1
        words = list(necklaces(n, m))
        # Equal rotations cannot occur since gcd(n, m) = 1.
        assert len(words)*n == comb(n, m)
        t = (4*m+8)//9
        minimum = min(sum(x >= t for x in openings(w)) for w in words)
        w = [1, 0]*m+[0]
        assert openings(w) == [x+min(sum(w[:i]), sum(w[i+1:])) for i, x in enumerate(w)]
        assert minimum == 2*m+3-4*t == sum(x >= t for x in openings(w))
        print("EE-047", m, minimum)
