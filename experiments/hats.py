"""Binary hat rules. Exact cycle checks using integer tables."""
from fractions import Fraction as Q
import argparse
from collections import deque


def window(r, w):
    return (w >> (r + 1) << r) + w % 2**r


def right(r, m, w):
    return m >> window(r, w) & 1 == w >> r & 1


def hits(r, m, s):
    t = s * (2 * r + 3)
    return "".join(str(int(right(r, m, int(t[i : i + 2 * r + 1], 2)))) for i in range(len(s)))


def girth(r, m):
    M = 4**r
    best = ""
    for i in range(M):
        q = deque([(i, "")])
        seen = {i}
        while q:
            v, t = q.popleft()
            if best and len(t) + 1 >= len(best):
                break
            for w in [2 * v, 2 * v + 1]:
                if right(r, m, w):
                    continue
                u = w % M
                b = t + str(w % 2)
                if u == i:
                    best = b
                    break
                if u not in seen:
                    q.append((u, b))
                    seen.add(u)
    if best:
        assert "1" not in hits(r, m, best)
    return best


def symmetric(r, m):
    return all(
        (m >> j) & 1 == (m >> int(bin(j)[2:].zfill(2 * r)[::-1], 2)) & 1 for j in range(4**r)
    )


def cycles(r):
    M = 4**r

    def extend(s, v, seen, edges):
        for x in (2 * v, 2 * v + 1):
            u = x % M
            if u == s:
                yield edges + [x]
            elif u > s and u not in seen:
                yield from extend(s, u, seen | {u}, edges + [x])

    return sorted((c for i in range(M) for c in extend(i, i, {i}, [])), key=len)


def checkRate(r, m, a, b):
    M = 4**r
    edges = [(w >> 1, w % M, b * int(right(r, m, w)) - a) for w in range(2 * M)]
    d = [0] * M
    for _ in range(M):
        changed = False
        for i, j, c in edges:
            if d[j] > d[i] + c:
                d[j] = d[i] + c
                changed = True
        if not changed:
            assert all(d[j] <= d[i] + c for i, j, c in edges)
            return True
    return False


def exhaustive(r):
    C = cycles(r)
    best = Q(0)
    winners = survive = longest = mirrors = 0
    for m in range(2 ** (4**r)):
        sym = symmetric(r, m)
        mirrors += sym
        a, b = 1, 1
        for cycle in C:
            h = sum(right(r, m, w) for w in cycle)
            if not h:
                longest = max(longest, len(cycle))
                a = 0
                break
            if h * b < a * len(cycle):
                a, b = h, len(cycle)
        if a:
            survive += 1
            assert not sym
        if a * best.denominator > b * best.numerator:
            best = Q(a, b)
            winners = 0
        if a * best.denominator == b * best.numerator:
            winners += 1
    print(
        "radius,cycles,best,winners,positive,symmetric,latest failure",
        r,
        len(C),
        best,
        winners,
        survive,
        mirrors,
        longest,
    )
    if r == 2:
        assert (best, winners, survive, mirrors, longest) == (Q(1, 4), 280, 3056, 1024, 13)


R2 = 0x8E8E
R3 = 0x9EC103F01FC0C378
R4 = 0xCFB438C3F00F0FE040BFFF00FC0C01C2CFFF380000051DE200FFFF0FF00C050E


def examples():
    def picture(r, m, s):
        t = hits(r, m, s)
        # Convert the window-origin indexing to the hat at the center.
        t = t[-r:] + t[:-r]
        return ["ribbon", [s, "".join("+" if x == "1" else "-" for x in t)]]

    def tile(m, k):
        return [
            "grid",
            ["".join("*" if m >> (i * k + j) & 1 else "-" for j in range(k)) for i in range(k)],
        ]

    return {
        437: [
            (
                "Alternating hats",
                picture(1, 0xA, "01010101"),
                "Reading the right neighbor fails everywhere on this ring. A minus sign marks an error.",
            ),
            (
                "Look two steps",
                picture(2, R2, "0001011"),
                "Three correct guesses on this coloring. The rule guarantees at least one quarter overall.",
            ),
        ],
        438: [
            (
                "Oriented table",
                tile(R2, 4),
                "Rows encode the left pair and columns the right pair. Teal guesses one and salmon guesses zero.",
            ),
            (
                "Mirror table",
                tile(R3, 8),
                "A larger view can recover one quarter without agreeing on clockwise.",
            ),
        ],
        439: [
            (
                "Three consecutive tests",
                picture(4, R4, "01000010011"),
                "Every three consecutive signs include a plus, even across the join.",
            ),
            (
                "Another ring",
                picture(4, R4, "0000111100"),
                "The same rule works at a different ring size.",
            ),
        ],
        440: [
            (
                "Thirteen hats",
                picture(2, 0x9926, "1001110110000"),
                "All thirteen guesses are wrong. No shorter periodic word defeats this rule.",
            ),
            (
                "Delayed failure",
                ["bars", [13, 49], ["r = 2", "r = 3"], [1]],
                "Shortest failure lengths for two specified rules, checked from every start vertex.",
            ),
        ],
    }


def main(large):
    assert checkRate(2, R2, 1, 4)
    assert symmetric(3, R3) and checkRate(3, R3, 1, 4)
    assert checkRate(4, R4, 1, 3)
    for x in range(2**11):
        assert any(right(4, R4, (x >> i) % 512) for i in range(3))
    print("Three players, 2048 windows verified")
    for r, m, n in [(2, 0x9926, 13), (3, 0x94B659696A69B2D6, 49)]:
        t = girth(r, m)
        assert len(t) == n
        print("minimum period", r, len(t), t)
    exhaustive(1)
    if large:
        exhaustive(2)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    main(p.parse_args().large)
