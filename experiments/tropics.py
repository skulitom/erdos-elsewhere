"""Normalize integer scores, stop at exact repeats and enumerate strong graphs by adding ears."""
import argparse
from math import lcm
from itertools import product


def advance(A, v):
    u = [max(x + y for x, y in zip(row, v)) for row in A]
    m = min(u)
    return tuple(x - m for x in u), m


def orbit(A, v=None):
    if v is None:
        v = (0,) * len(A)
    seen = {}
    loss = []
    vs = []
    while v not in seen:
        seen[v] = len(seen)
        vs.append(v)
        v, m = advance(A, v)
        loss.append(m)
    return seen[v], len(seen) - seen[v], vs, loss


def strings(A):
    return "/".join("".join(map(str, row)) for row in A)


def matrix(s):
    return tuple(tuple(map(int, t)) for t in s.split("/"))


def cycles(*ws):
    a = [[0] * sum(map(len, ws)) for _ in range(sum(map(len, ws)))]
    i = 0
    for w in ws:
        for j, x in enumerate(w):
            a[i + j][i + (j + 1) % len(w)] = int(x)
        i += len(w)
    return a


def stair(r):
    return "1" + "2" * (r - 1)


def code(b, m):
    return (
        "1" + "2" * (b - 1)
        if m == 1
        else "1" + "2" * (b - 2) + "1" + "2" * b + ("1" + "2" * (b - 1)) * (m - 2)
    )


def valid(n, edges):
    for s in [edges, [(b, a) for a, b in edges]]:
        z = {0}
        for _ in range(n - 1):
            z.update(b for a, b in s if a in z)
        if len(z) < n:
            return False
    return True


def smallest(n):
    def more(k, s):
        if k == n:
            yield s
            return
        for m in range(k + 1, n + 1):
            for a in range(k):
                for b in range(k):
                    t = s + [(a, k)] + [(j, j + 1) for j in range(k, m - 1)] + [(m - 1, b)]
                    if all(not valid(m, t[:i] + t[i + 1 :]) for i in range(len(s))):
                        yield from more(m, t)

    for k in range(2, n + 1):
        yield from more(k, [(i, (i + 1) % k) for i in range(k)])


def masks(n):
    a = [0] * n
    b = [0] * n
    for i, v in enumerate(product(range(3), repeat=n)):
        for j, x in enumerate(v):
            if x == 0:
                a[j] |= 1 << i
            if x == 2:
                b[j] |= 1 << i
    return [[x & y for y in b] for x in a]


def fixed(n, E, B):
    z = 0
    for x, y in E:
        z |= B[x][y]
    return 3**n - 2**n - z.bit_count()


def block_periods(n):
    s = {1}

    def extend(d, lo, left, p):
        for a in range(lo, left + 1, d):
            t = lcm(p, a)
            s.add(t)
            extend(d, a, left - a, t)

    for d in range(2, n + 1):
        extend(d, d, n, 1)
    return s


def frames(A):
    t, p, v, _ = orbit(A)
    return ["ribbon", ["".join(map(str, x)) for x in v] + ["".join(map(str, v[t]))]]


def examples():
    return {
        253: [
            (
                "Lengths one and two",
                frames(cycles("1", "12")),
                "Each row is a state. Row three reappears at the end, so the delay is two.",
            ),
            (
                "Lengths two and three",
                frames(cycles("12", "122")),
                "The seventh row recurs after three more updates. Six updates precede it.",
            ),
        ],
        254: [
            (
                "Three scores",
                frames(matrix("000/001/200")),
                "The two final rows agree. This orbit takes four steps to reach its fixed point.",
            ),
            (
                "Four scores",
                frames(matrix("1110/2100/0210/0012")),
                "One more coordinate lets the delay grow to six.",
            ),
        ],
        255: [
            (
                "Length four",
                frames(cycles("1122")),
                "The all-zero state first returns after four updates.",
            ),
            (
                "Four and six",
                frames(cycles("1122", "112212")),
                "Both blocks return together on step twelve, even though there are just ten scores.",
            ),
        ],
        256: [
            (
                "Six vertices",
                ["bars", [258, 244], ["Cycle", "Two hubs"], [0]],
                "The cycle has fourteen more fixed vectors.",
            ),
            (
                "Seven vertices",
                ["bars", [715, 730], ["Cycle", "Two hubs"], [1]],
                "Now the two hubs have fifteen more than the cycle.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    big = parser.parse_args().large
    for b in range(2, 23 if big else 11):
        for a in range(1, b):
            t, p, *_ = orbit(cycles(stair(a), stair(b)))
            assert (t, p) == (a * ((b + b - a - 1) // (b - a)), b)
            assert 4 * t <= (a + b) ** 2 + 4 * (a + b)
    print("EE-253 all pairs through", b)
    for n in range(1, 4):
        best = 0
        s = set()
        for A in product(product(range(3), repeat=n), repeat=n):
            t, p, *_ = orbit(A)
            best = max(best, t)
            s.add(p)
        assert best == 2 * n - 2 and s == block_periods(n)
        print("EE-254,255", n, "maximal delay", best, "periods", sorted(s))
    for b in range(2, 9 if big else 5):
        for m in range(1, 6 if big else 4):
            A = cycles(code(b, m), code(b, m + 1))
            assert orbit(A)[1] == b * m * (m + 1)
    print("EE-255 two-block tests through divisor", b, "and multiplier", m)
    for n in range(3, 9 if big else 7):
        B = masks(n)
        best = max(fixed(n, g, B) for g in smallest(n))
        cycle = fixed(n, [(i, (i + 1) % n) for i in range(n)], B)
        hubs = fixed(n, [(1, 0)] + [(0, i) for i in range(2, n)] + [(i, 1) for i in range(2, n)], B)
        assert hubs == 3 ** (n - 1) + 1 and best == max(hubs, cycle)
        print("EE-256", n, "maximum", best, "cycle", cycle, "hubs", hubs)
