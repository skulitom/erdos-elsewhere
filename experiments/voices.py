"""EE-401 to EE-404. Exact synchronous averages. Use --large through 14 sites and for 132-site boundary tests."""
import argparse
from math import lcm
from itertools import product


def evolve(v):
    n = len(v)
    x = list(range(n))
    d = 1
    t = 0
    while True:
        p = q = s = w = 0
        u = []
        for a in x:
            while q < n and x[q] <= a + d:
                w += v[q]
                s += x[q] * v[q]
                q += 1
            while x[p] + d < a:
                w -= v[p]
                s -= x[p] * v[p]
                p += 1
            u.append((s, w))
        if all(a * w == s for a, (s, w) in zip(x, u)):
            break
        z = lcm(*(w for s, w in u))
        d *= z
        x = [s * (z // w) for s, w in u]
        t += 1
    return t, x, d


def splits(x):
    return sum((a != b) << j for j, (a, b) in enumerate(zip(x, x[1:])))


def survey(n):
    best = most = total = 0
    for v in product((1, 2), repeat=n):
        t, x, d = evolve(v)
        best = max(best, len(set(x)))
        most = max(most, max(x.count(a) for a in x))
        total += t
    if n >= 3:
        assert best == (2 * n - 1) // 3
    assert most == [1, 2, 3, 4, 5, 6, 7, 6, 9, 8, 8, 8, 8, 8][n - 1]
    if n in [3, 5, 10, 14]:
        assert total == {3: 19, 5: 130, 10: 5605, 14: 100262}[n]
    print(
        n,
        "most camps",
        best,
        "largest origin count",
        most,
        "total time",
        total,
        "mean",
        total / 2**n,
    )


def flip(n):
    v = [1] * n
    a = splits(evolve(v)[1])
    v[3] = 2
    b = splits(evolve(v)[1])
    return (a ^ b).bit_count()


def examples():
    return {
        401: [
            (
                "Fourteen voices",
                ["bars", [2, 2, 1, 2, 2, 1, 2, 2], list("01234567"), [2, 5]],
                "Two speakers at every site except 2 and 5.",
            ),
            (
                "Five camps",
                ["ribbon", ["AABCCDEE"]],
                "Each letter marks one final opinion. Sites 2 and 5 each form a camp of one.",
            ),
        ],
        402: [
            (
                "Thirteen rounds",
                ["ribbon", ["112222211", "444444444"]],
                "The first row gives multiplicities. The second gives each site's final opinion.",
            ),
            (
                "One size is missing",
                ["bars", [5, 6, 7, 6, 9, 8, 8, 8, 8, 8], list(map(str, range(5, 15))), [3, 4]],
                "Most origins sharing one opinion. Eight sites can send at most six origins to the same opinion. Nine can all agree.",
            ),
        ],
        403: [
            (
                "Three camps both times",
                ["ribbon", ["AAABCCC", "AABBBCC"]],
                "Doubling the center replaces both old boundaries. Four neighboring pairs change status.",
            ),
            (
                "Add six sites",
                [
                    "bars",
                    [1, 2, 4, 2, 4, 4, 3, 4, 6, 4, 6, 6],
                    list(map(str, range(5, 17))),
                    list(range(6, 12)),
                ],
                "At sizes 11 through 16 the number of changes is two above the corresponding count six places earlier.",
            ),
        ],
        404: [
            (
                "Five sites",
                ["bars", [2, 16, 1, 5, 7, 1], list("234567")],
                "Number of the 32 patterns stopping at each time. All times here count complete rounds.",
            ),
            (
                "Mean time",
                [
                    "plot",
                    [
                        [
                            0,
                            1,
                            19 / 8,
                            55 / 16,
                            130 / 32,
                            294 / 64,
                            608 / 128,
                            1272 / 256,
                            2684 / 512,
                            5605 / 1024,
                            11548 / 2048,
                            23826 / 4096,
                            48993 / 8192,
                            100262 / 16384,
                        ]
                    ],
                    ["sites 1 to 14"],
                ],
                "Each multiplicity is independently 1 or 2. The mean first exceeds six at size 14.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    large = parser.parse_args().large
    for n in range(1, 15 if large else 10):
        survey(n)
    flips = [flip(n) for n in range(5, 133 if large else 31)]
    assert flips[:6] == [1, 2, 4, 2, 4, 4] and all(b == a + 2 for a, b in zip(flips, flips[6:]))
    print("changes from length five", flips)
    for w in ["22122122", "112222211", "1111111", "1112111"]:
        t, x, d = evolve(list(map(int, w)))
        print(w, t, [round(a / d, 6) for a in x])
