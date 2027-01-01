"""Binary tridiagonal spectra using integer coefficients and Sturm counts."""
import sys
from itertools import combinations
from itertools import product
from collections import Counter


def continuant(w):
    a, b = (0,), (1,)
    for x in w:
        a, b = b, tuple(t - x * u - v for t, u, v in zip((0,) + b, b + (0,), a + (0, 0)))
    return b


def words(n):
    return (w for w in product((0, 1), repeat=n) if w <= w[::-1])


def val(w, z):
    a, b = 0, 1
    for x in w:
        a, b = b, (z - x) * b - a
    return b


def name(w):
    return "".join(map(str, w))


def count_above(w, p, q):
    """Count roots strictly above p/q. Term j is scaled by q**j."""
    a, b = 0, 1
    changes = 0
    sign = 1
    for x in w:
        a, b = b, (p - q * x) * b - q * q * a
        if b:
            if sign * b < 0:
                changes += 1
            sign = 1 if b > 0 else -1
    return changes


Q = 2**24


def lower(w, k):
    # kth largest root lies in (lo/Q,(lo+1)/Q]
    lo, hi = -3 * Q, 4 * Q
    while hi - lo > 1:
        p = (lo + hi) // 2
        if count_above(w, p, Q) >= k:
            lo = p
        else:
            hi = p
    return lo


def distance(w):
    iy = [lower(w, k) for k in range(1, len(w) + 1)]
    d = min(u - v for u, v in zip(iy, iy[1:]))
    return d - 1, d + 1


def wells(n, r):
    return (0,) * r + (1,) * (n - 2 * r) + (0,) * r


CHORUS = ["001001101001101011", "001010011010011011", "001101001011010011"]


def spectrum(w):
    return [lower(w, i) / Q for i in range(len(w), 0, -1)]


def figures():
    return [tuple(map(int, x)) for x in CHORUS]


def examples():
    h = continuant(figures()[0])
    return {
        169: [
            (
                "Length eight",
                ["ribbon", ["00011011", "00100111"]],
                "The first collision after identifying reversals. Both give the same degree-eight polynomial.",
            ),
            (
                "Length eighteen",
                ["ribbon", CHORUS],
                "Three reversal classes agree at every coefficient.",
            ),
            (
                "Coefficients",
                ["bars", list(h)],
                "From the constant term at left to degree eighteen at right. The three polynomials coincide, including their large middle coefficients.",
            ),
        ],
        170: [
            (
                "One reading",
                ["ribbon", ["0000111", "0100110"]],
                "Both determinants at 3 equal 157. The second reading separates these words.",
            ),
            (
                "At four",
                ["bars", [3941, 3881], ["I", "II"]],
                "The first word gives 3941 and the second gives 3881. A single reading hid a difference of 60 here.",
            ),
        ],
        171: [
            (
                "Repeat a block",
                ["ribbon", ["0100", "010000100", "01000010000100"]],
                "Separating four-digit blocks by a single zero preserves every root of the first polynomial.",
            ),
            (
                "Rank three",
                [
                    "bars",
                    [
                        round(lower((0, 1, 0, 0, 0) * 2 + (0, 1, 0, 0), j) / Q, 3)
                        for j in range(1, 6)
                    ],
                    list(range(1, 6)),
                    [2],
                ],
                "Five largest eigenvalues of the fourteen-site example. The third is about 2.095294.",
            ),
        ],
        172: [
            (
                "Six sites",
                ["ribbon", ["011110", "001100"]],
                "Both have identical ends. The second arrangement has the closer pair.",
            ),
            (
                "Two gaps",
                [
                    "bars",
                    [round(distance(wells(6, r))[0] / Q, 6) for r in (1, 2)],
                    ["r=1", "r=2"],
                    [1],
                ],
                "The minimum falls from about 0.268 to 0.244 when both end regions gain a zero.",
            ),
            (
                "Six roots",
                [
                    "plot",
                    [[round(x, 4) for x in spectrum(wells(6, r))] for r in (1, 2)],
                    ["r = 1", "r = 2"],
                ],
                "Read each trace in increasing eigenvalue order. The closest pair for each word is at the lower end.",
            ),
        ],
    }


def survey(n):
    table = {}
    for w in words(n):
        p = continuant(w)
        key = val(w, 3), val(w, 4)
        if key in table:
            q, howmany = table[key]
            assert p == q, (n, name(w), key, p, q)
            table[key] = (q, howmany + 1)
        else:
            table[key] = (p, 1)
    return Counter(size for p, size in table.values())


def spike_test(k):
    n = 5 * k - 1
    w = ((0, 1, 0, 0, 0) * k)[:-1]
    assert count_above(w, 209529, 100000) >= k
    for picks in combinations(range(n), k):
        v = [int(i in picks) for i in range(n)]
        assert count_above(v, 209530, 100000) < k


def test_gaps(n):
    ranges = [distance(w) for w in words(n) if w[0] == 0]
    lo = min(a for a, b in ranges)
    hi = min(b for a, b in ranges)
    r = min(range(1, (n + 1) // 2), key=lambda j: distance(wells(n, j))[0])
    a, b = distance(wells(n, r))
    assert a <= hi and b >= lo and (b - lo) * 10**6 < Q
    return r, lo / Q, b / Q


if __name__ == "__main__":
    assert len({continuant(w) for w in figures()}) == 1
    for n in range(1, 19 if "--large" in sys.argv else 13):
        bins = survey(n)
        print("EE-169/170 length, classes by size", n, dict(bins))
        assert max(bins) == (1 if n < 8 else 2 if n < 18 else 3)
    assert [(val(w, 3), val(w, 4)) for w in [(0, 0, 0, 0, 1, 1, 1), (0, 1, 0, 0, 1, 1, 0)]] == [
        (157, 3941),
        (157, 3881),
    ]
    for k in range(1, 5):
        spike_test(k)
        print("EE-171", k, "in (2.09529,2.09530]")
    assert distance(wells(6, 1))[0] * 100 > 26 * Q > 25 * Q > 100 * distance(wells(6, 2))[1]
    for n in range(3, 11):
        print("EE-172", n, "r and gap interval", test_gaps(n))
