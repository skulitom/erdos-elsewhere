"""EE-385 to EE-388. Exact integral coefficient counts. Use --large for m up to 12."""
import argparse
from itertools import combinations
from collections import Counter


def words(m):
    for c in combinations(range(1, 2 * m), m - 1):
        d = set(c)
        yield "D" + "".join("D" if i in d else "K" for i in range(1, 2 * m))


def compact(w):
    # Pack the even and odd series separately in base 2^(length+2).
    # Coefficients count subsequences and never carry into the next slot.
    n = len(w) + 2
    a, b, c, d = 1, 0, 0, 1
    for i in w:
        if i == "D":
            a += c << n
            b += d
        else:
            c += a
            d += b << n

    def order_of(x):
        return ((x & -x).bit_length() - 1) // n if x else 10000

    r = min(2 * order_of(a - d), 2 * order_of(b - c) + 1)
    t = a + d
    return r, t


def coeff(w):
    r, t = compact(w)
    return [t >> ((len(w) + 2) * i) & ((1 << (len(w) + 2)) - 1) for i in range(len(w) // 2 + 1)]


def kin(w):
    v = w.translate(str.maketrans("DK", "KD"))
    return {u[j:] + u[:j] for u in [v, v[::-1], w, w[::-1]] for j in range(len(w))}


def unit(w):
    a, b, c, d = 1, 0, 0, 1
    for i in w:
        if i == "D":
            a += c
            b += d
        else:
            c -= a
            d -= b
    return a + d


def inspect(m):
    M = 2 * m + 2
    mask = (1 << M) - 1
    base = m * m * (m * m - 1) // 12
    best = [0] * m
    top = 0
    growth = 0
    traces = Counter()
    # Exchanging the two letters preserves all four statistics, so start with D.
    for w in words(m):
        r, t = compact(w)
        k = sum(a == b == "D" for a, b in zip(w, w[1:] + w[0]))
        fourth = (t >> (2 * M)) & mask
        best[k] = max(fourth, best[k])
        top = max(top, r)
        traces[t] += 2
        if m % 4 == 0:
            growth = max(growth, abs(unit(w)))
    for k, x in enumerate(best):
        assert x + k * (m - k) <= base
        if 2 * k <= m:
            w = "DK" * (m - 2 * k) + "DDKK" * k
            assert x + k * (m - k) == base and (compact(w)[1] >> (2 * M)) & mask == x
    size = max(traces.values())
    assert size <= 2 * m * m
    if m % 4 == 0:
        assert growth == abs(unit("DDDDKKKK" * (m // 4)))
    print(
        m,
        "losses",
        [base - x for x in best],
        "first difference",
        top,
        "largest trace class",
        size,
        "peak unit trace" if growth else "",
        growth or "",
    )


def examples():
    v = "DKKDKDDK"
    z = v + v.translate(str.maketrans("DK", "KD"))
    return {
        385: [
            (
                "Two consecutive pairs",
                ["ribbon", ["DKDKDDKKDDKK"]],
                "Two cyclic DD pairs. The fourth coefficient falls from 105 to 97.",
            ),
            (
                "Best loss",
                ["bars", [0, 7, 12, 15, 16], list("01234")],
                "Least loss by number of DD pairs at m = 8.",
            ),
        ],
        386: [
            (
                "Append the exchange",
                ["ribbon", ["DK", "DKKD", v, z]],
                "Each line appends a letter-swapped copy of the preceding line.",
            ),
            (
                "Alternating counts",
                ["plot", [[8, 32, 84, 160, 264], [8, 32, 84, 160, 200]], ["start D", "start K"]],
                "The two counts first separate at length five in the last word.",
            ),
        ],
        387: [
            (
                "Two different words",
                ["ribbon", ["DDDDKDKKDKKDDKKK", "DDDDKKDKDDKKKDKK"]],
                "The same trace survives more than rotation or reversal.",
            ),
            (
                "Unsigned coefficients",
                ["bars", [2, 64, 276, 312, 96], ["0", "2", "4", "6", "8"]],
                "All higher powers have zero coefficients in this example.",
            ),
        ],
        388: [
            (
                "Repeating a block",
                ["ribbon", ["DDDDKKKK", "DDDDKKKK"]],
                "Concatenate the two rows. The absolute trace rises from 14 to 194.",
            ),
            (
                "Growth per letter",
                ["bars", [1.37824, 1.38991, 1.36801], ["3", "4", "5"], [1]],
                "Compare equal runs of three, four and five at unit step.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    big = parser.parse_args().large
    for m in range(1, 13 if big else 8):
        inspect(m)
    x, y = "DDDDKDKKDKKDDKKK", "DDDDKKDKDDKKKDKK"
    assert coeff(x) == coeff(y) and len(kin(x) | kin(y)) == 128
    print("shared coefficients", coeff(x))
    for w in ["DK", "DKKD", "DKKDKDDK", "DKKDKDDKKDDKDKKD"]:
        print(w, "first difference", compact(w)[0])
