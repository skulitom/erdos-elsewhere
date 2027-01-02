"""Finite coloured orders, set-valued types and a compressed frame certificate."""
import argparse
from itertools import product
from collections import defaultdict
from functools import lru_cache

# A type is interned by its exact set, with a separate dictionary per depth.
codes = [{} for _ in range(7)]
sets = [[] for _ in range(7)]


def record(r, a):
    h = frozenset(a)
    if h not in codes[r]:
        codes[r][h] = len(sets[r])
        sets[r].append(h)
    return codes[r][h]


for j in range(7):
    record(j, [])


@lru_cache(None)
def drop(r, i):
    if r <= 1:
        return 0
    return record(r - 1, ((drop(r - 1, s), x, drop(r - 1, t)) for s, x, t in sets[r][i]))


@lru_cache(None)
def append(r, i, b):
    if not r:
        return 0
    z = [(s, x, append(r - 1, t, b)) for s, x, t in sets[r][i]]
    z.append((drop(r, i), b, 0))
    return record(r, z)


def extend(r, w, i=0):
    for b in w:
        i = append(r, i, b)
    return i


G = "0101011100010011011111010100000"


def certificate():
    H = G + G[::-1]
    assert G.startswith("010101") and len(G) == 31
    A = G[4:]
    blocks = {A[i : i + 5] for i in range(len(A) - 4)}
    assert len(blocks | {w[::-1] for w in blocks}) == 32
    start = extend(3, H)
    for k in range(6):
        for t in product("01", repeat=k):
            assert extend(3, G + "".join(t) + G[::-1]) == start
    # Close H under arbitrary right extensions.
    pool = [start]
    seen = {start}
    for q in pool:
        for b in "01":
            z = append(3, q, b)
            if z not in seen:
                seen.add(z)
                pool.append(z)
    assert len(pool) == 4320
    resets = {}
    for bits in product("01", repeat=8):
        w = "".join(bits)
        if all(w[i] != w[i + 1] for i in (2, 4, 6)):
            out = {extend(3, w, q) for q in pool}
            assert len(out) == 1
            resets[next(iter(out))] = w
    assert len(resets) == 32
    queue = list(resets)
    for q in queue:
        for b in "01":
            z = append(3, q, b)
            if z not in resets:
                resets[z] = resets[q] + b
                queue.append(z)
    assert set(resets) == seen
    M = len(pool)
    L = sum(map(len, resets.values()))
    bounds = M * (M + 1), 2 * len(H) + M * (M + 1) + 2 * (M + 1) * L
    assert L == 80328 and bounds == (18666720, 712861420)
    print("states, sum of reset lengths, frame bounds", M, L, bounds)


def words(n, brief):
    if not n:
        yield ""
        return
    for s in words(n - 1, brief):
        for b in "01":
            if not brief or not s.endswith(b + b):
                yield s + b


def classify(n, r, brief=False):
    groups = defaultdict(list)
    for s in words(n, brief):
        groups[extend(r, s)].append(s)
    pairs = [(a, b) for group in groups.values() for a in group for b in group if a < b]
    distance = max((sum(i != j for i, j in zip(a, b)) for a, b in pairs), default=0)
    return len(pairs), distance


def alternate(k):
    return ("01" * k)[:k]


def examples():
    def display(a, b):
        return ["ribbon", [a, b]]

    return {
        489: [
            (
                "One marker",
                display("00000001000000", "00000010000000"),
                "Despite the displacement, these two words agree at depth three.",
            ),
            (
                "Exchange the letters",
                display("11111110111111", "11111101111111"),
                "The complement supplies the only other shortest unordered pair at depth three.",
            ),
        ],
        490: [
            ("Depth two", display("010101", "011001"), "Neither word has a run of three."),
            (
                "Depth three",
                display("010101010110101010", "010101011010101010"),
                "Eight alternating letters on either side of the two exchanged letters.",
            ),
        ],
        491: [
            (
                "Distance four",
                display("00010100", "00101000"),
                "The first and last two letters agree. Every other position differs.",
            ),
            (
                "Three lengths",
                ["bars", [2, 3, 4], list("678"), []],
                "Largest depth-two Hamming distance at each length.",
            ),
        ],
        492: [
            (
                "A three-round frame",
                display(G[:16], G[16:]),
                "Read the two rows in sequence for the word G. Place its reversal after the insert.",
            ),
            (
                "Four-round bounds",
                ["bars", [18.667, 100, 712.861], ["lower", "target", "upper"], [1]],
                "Frame lengths in millions of letters. The construction is specified by its short pieces.",
            ),
        ],
    }


def main(large):
    for n in range(1, 9):
        p, h = classify(n, 2)
        print("depth 2, length, pairs, maximum distance", n, p, h)
        assert h == max(0, n - 4) if n >= 6 else h == 0
    for n in range(1, 16):
        p, h = classify(n, 3)
        if n < 14:
            assert p == 0
        if n == 14:
            assert (p, h) == (2, 2)
        if n >= 14:
            print("depth 3, length, pairs, maximum distance", n, p, h)
    for n in range(14, 19):
        p, h = classify(n, 3, True)
        assert bool(p) == (n == 18)
        print("no triples", n, p, h)
    for r in range(2, 6 if large else 5):
        k = 2**r - 2
        marker = "0" * k + "1" + "0" * (k + 1)
        assert extend(r, marker) == extend(r, marker[::-1])
        for h in range(2, 11):
            P = "0" * k
            R = str(h % 2) * k
            assert extend(r, P + alternate(h) + R) == extend(r, P + alternate(h + 1)[1:] + R)
        if r >= 3:
            P = alternate(2 ** (r + 1) - 8)
            assert extend(r, P + "01" + P[::-1]) == extend(r, P + "10" + P[::-1])
    certificate()


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    main(p.parse_args().large)
