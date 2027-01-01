"""EE-393 to EE-396. Use --large to inspect all 33,554,432 boards at side five."""
import argparse


def lines(n, w):
    x, y = divmod(w, n)
    return (x, n + y, 2 * n + x + y)


def profile(n, S):
    W = list(S)
    out = []
    while W:
        c = [0] * (4 * n - 1)
        for w in W:
            for z in lines(n, w):
                c[z] += 1
        gone = [w for w in W if any(c[z] == 1 for z in lines(n, w))]
        if not gone:
            break
        out.append(gone)
        W = [w for w in W if w not in gone]
    return out, W


def fast(n):
    k = (n - 2).bit_length() + 1
    l = r = 0
    for _ in range(k - 1):
        l, r = 1 + 2 * r, max(0, 2 * l - 1)
    u = max(l, n - 1 - max(0, 2 * l - 1))
    seen = {u, n + u, 2 * n + 2 * u - 1}
    board = []
    while len(seen) < 4 * n - 1:
        new = {}
        for w in range(n * n):
            d = set(lines(n, w)) - seen
            if len(d) == 1:
                new.setdefault(next(iter(d)), w)
        assert new, (n, u, seen)
        seen.update(new)
        board.extend(new.values())
    return board


def instant(k):
    n = k * k
    R = set(range(k)) | set(range(n - k, n))
    C = set(range(0, n, k)) | {n - 1}
    D = set(range(k - 1, n, k)) | set(range(n - 1, n + k - 1))
    marked = R | {n + c for c in C} | {2 * n + d for d in D}
    W = {}
    for w in range(n * n):
        d = set(lines(n, w)) - marked
        if len(d) == 1:
            W.setdefault(next(iter(d)), w)
    assert (
        len(W) == 4 * n - 1 - 5 * k
        and not profile(n, list(W.values()))[1]
        and len(profile(n, list(W.values()))[0]) == 1
    )
    return sorted(W.values())


slow = {
    4: [0, 1, 2, 3, 4, 5, 7, 8, 10, 11, 12, 15],
    **dict(
        enumerate(
            [
                [0, 24, 3, 18, 14, 2, 8, 12, 15, 1, 22, 9, 19, 23, 21, 6],
                [0, 35, 21, 32, 9, 1, 4, 11, 29, 23, 27, 18, 22, 28, 2, 25, 6, 13, 5, 12],
                [
                    0,
                    48,
                    43,
                    15,
                    30,
                    40,
                    25,
                    39,
                    14,
                    29,
                    18,
                    34,
                    16,
                    8,
                    17,
                    38,
                    32,
                    26,
                    28,
                    45,
                    1,
                    7,
                    3,
                    47,
                ],
                [
                    0,
                    63,
                    34,
                    44,
                    41,
                    55,
                    30,
                    17,
                    61,
                    22,
                    53,
                    47,
                    39,
                    28,
                    26,
                    29,
                    62,
                    31,
                    9,
                    16,
                    8,
                    35,
                    45,
                    18,
                    19,
                    21,
                    1,
                    24,
                ],
                [
                    0,
                    80,
                    78,
                    2,
                    28,
                    30,
                    19,
                    12,
                    31,
                    57,
                    5,
                    52,
                    26,
                    73,
                    1,
                    20,
                    27,
                    67,
                    43,
                    79,
                    54,
                    58,
                    72,
                    53,
                    69,
                    37,
                    18,
                    7,
                    8,
                    9,
                    71,
                    68,
                ],
                [
                    0,
                    99,
                    98,
                    76,
                    63,
                    44,
                    59,
                    78,
                    10,
                    13,
                    12,
                    42,
                    58,
                    36,
                    4,
                    32,
                    11,
                    2,
                    65,
                    24,
                    83,
                    25,
                    89,
                    7,
                    28,
                    23,
                    69,
                    66,
                    1,
                    88,
                    46,
                    77,
                    8,
                    39,
                    14,
                    30,
                ],
                [
                    0,
                    120,
                    94,
                    70,
                    17,
                    95,
                    81,
                    86,
                    24,
                    93,
                    12,
                    8,
                    85,
                    84,
                    72,
                    91,
                    118,
                    37,
                    36,
                    6,
                    109,
                    60,
                    108,
                    2,
                    76,
                    35,
                    15,
                    9,
                    44,
                    87,
                    49,
                    23,
                    1,
                    33,
                    62,
                    58,
                    11,
                    63,
                    74,
                    107,
                ],
            ],
            5,
        )
    ),
}
fragile = dict(
    enumerate(
        [
            [1, 2, 3, 5, 6, 7],
            [1, 3, 4, 5, 8, 10, 11, 12, 13, 14],
            [1, 4, 5, 6, 10, 11, 15, 17, 18, 19, 20, 21, 22, 23],
            [1, 6, 34, 29, 28, 18, 17, 25, 31, 26, 3, 24, 15, 2, 7, 19, 27, 33],
            [1, 7, 47, 41, 45, 26, 32, 23, 24, 6, 43, 9, 21, 16, 14, 37, 29, 2, 27, 4],
            [
                1,
                8,
                62,
                55,
                25,
                17,
                27,
                10,
                45,
                5,
                20,
                11,
                51,
                36,
                16,
                33,
                22,
                42,
                49,
                23,
                9,
                52,
                57,
            ],
        ],
        3,
    )
)


def tables(n, width, shift):
    # One lane of n^2 bits per observer. In each lane record singleton cells
    # and the cells that would not clash with any existing clue.
    d = n * n
    masks = [0] * (4 * n - 1)
    for w in range(d):
        for j, z in enumerate(lines(n, w)):
            masks[z] |= 1 << (w + d * j)
    free = (1 << (3 * d)) - 1
    out = []
    for i in range(1 << width):
        v = i << shift
        v |= (v << d) | (v << (2 * d))
        single = used = 0
        for m in masks:
            t = m & v
            if t:
                used |= m
                if not t & (t - 1):
                    single |= t
        out.append((single, free ^ used))
    return out


def exhaustive(n):
    d = n * n
    half = d // 2
    left = tables(n, half, 0)
    right = tables(n, d - half, half)
    depth = bytearray(1 << d)
    stuck = 255
    last = big = immediate = 0
    first = stuck
    full = 0
    # Every nontrivial update is a smaller mask. Reuse its outcome.
    for j, (one, free) in enumerate(right):
        for i, (solo, unused) in enumerate(left):
            m = (j << half) | i
            if m == 0:
                continue
            gone = (one & unused) | (solo & free)
            t = m & ~(gone | (gone >> d) | (gone >> (2 * d)))
            if t == m:
                depth[m] = stuck
                if m.bit_count() > big:
                    s = m
                    while s and depth[m ^ (s & -s)] != stuck:
                        s &= s - 1
                    if not s:
                        big = m.bit_count()
            elif depth[t] == stuck:
                depth[m] = stuck
            else:
                r = depth[t] + 1
                depth[m] = r
                if r == 1 and m.bit_count() > immediate:
                    immediate = m.bit_count()
                if r > last:
                    last = r
                if m.bit_count() == 4 * n - 4:
                    if first > r:
                        first = r
                    full += 1
    return last, first, big, immediate, full


def grid(n, B, focus):
    return [
        "grid",
        [
            "".join("+" if w in focus else "#" if w in B else "." for w in range(i * n, i * n + n))
            for i in range(n)
        ],
    ]


def play(n, B):
    p, W = profile(n, B)
    assert not W
    S = set(B)
    frames = []
    for j, T in enumerate(p, 1):
        S.difference_update(T)
        frames.append(
            (
                f"Round {j} of {len(p)}",
                grid(n, S, T),
                f"Gold cells have a unique clue. Remove {len(T)} this round, leaving {len(S)} possible cells.",
            )
        )
    return frames


def examples():
    S = [1, 2, 3, 5, 6, 7]
    a = instant(3)
    return {
        393: play(5, slow[5]),
        394: play(5, fast(5)),
        395: [
            (
                "Six alternatives",
                grid(3, S, []),
                "Every active clue occurs twice. Nobody can identify the cell.",
            ),
            (
                "Exclude one",
                grid(3, S, [1]),
                "Declare the gold cell impossible before the first question.",
            ),
        ]
        + play(3, S[1:]),
        396: [
            (
                "All at once",
                grid(4, [0, 4, 6, 7, 8, 9, 11, 12], []),
                "Every one of these eight cells has a unique row, column or sum.",
            ),
            (
                "Reserve fifteen clues",
                grid(9, a, []),
                "Twenty cells on a side-nine board. The first announcement resolves every possible world.",
            ),
        ],
    }


def run(large):
    expected = [(2, 2, 0, 3, 1), (4, 3, 6, 5, 6), (7, 4, 10, 8, 458), (11, 4, 14, 11, 137326)]
    for n in range(2, 6 if large else 5):
        result = exhaustive(n)
        print(n, "longest, fastest full, largest fragile, instant, full board count", result)
        assert result == expected[n - 2]
    for n, B in slow.items():
        p, w = profile(n, B)
        assert (
            len(set(B)) == len(B) == 4 * n - 4
            and all(0 <= i < n * n for i in B)
            and not w
            and len(p) == 4 * n - 9
        )
        print("slow", n, len(p), list(map(len, p)))
    for n in range(2, 151 if large else 26):
        B = fast(n)
        p, w = profile(n, B)
        assert len(set(B)) == len(B) == 4 * n - 4 and not w and len(p) == (n - 2).bit_length() + 2
    print("fast construction checked through", n)
    for n, B in fragile.items():
        assert len(set(B)) == len(B) and all(0 <= i < n * n for i in B) and profile(n, B)[1] == B
        assert all(not profile(n, [w for w in B if w != x])[1] for x in B)
        print("fragile", n, len(B))
    print("instant sizes", [len(instant(k)) for k in range(2, 11)])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    run(parser.parse_args().large)
