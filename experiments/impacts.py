"""EE-357 to EE-360. Collision records for unit-spaced masses. Use --large through n=15."""
import argparse
from itertools import product
from fractions import Fraction as F


def play(m):
    # Store integer intercepts and slopes, rescaling after unequal-mass collisions.
    # An equal-mass swap requires no rescaling.
    n = len(m)
    x = list(range(n))
    v = [1] + [0] * (n - 1)
    trace = []
    last = F(-1)
    while True:
        k = -1
        a = b = 1
        for i in range(n - 1):
            d = v[i] - v[i + 1]
            c = x[i + 1] - x[i]
            if d > 0 and (k < 0 or c * b < a * d):
                a, b, k = c, d, i
        if k < 0:
            return trace
        assert a * last.denominator >= last.numerator * b
        at = [u * b + a * w for u, w in zip(x, v)]
        assert all(a <= b for a, b in zip(at, at[1:]))
        if any(at[i] == at[i + 2] for i in range(n - 2)):
            return None

        def advance(y):
            u, w = y[k : k + 2]
            if m[k] == m[k + 1]:
                y[k : k + 2] = [w, u]
                return y
            z = [2 * j for j in y]
            z[k] = 2 * u - m[k + 1] * (u - w)
            z[k + 1] = 2 * w + m[k] * (u - w)
            return z

        x = advance(x)
        v = advance(v)
        last = F(a, b)
        trace.append((last, k))


def study(n):
    ties = 0
    maxima = [(0, "")] * 4
    for m in product((1, 3), repeat=n):
        trace = play(m)
        if trace == None:
            ties += 1
            continue
        hits = [t for t, k in trace if k + 2 == n]
        for i, x in enumerate((len(trace), hits[0], trace[-1][0], len(hits))):
            if x > maxima[i][0]:
                maxima[i] = (x, "".join(map(str, m)))
    if n >= 8:
        assert 2 * maxima[0][0] == n * (n - 1)
    assert maxima[1][0] ** 2 <= n**3
    print(n, ties, [(str(x), m) for x, m in maxima])


def events(w):
    return play(tuple(map(int, w)))


def echoes(w):
    return [t for t, k in events(w) if k == len(w) - 2]


def examples():
    return {
        357: [
            (
                "Mass order",
                ["ribbon", ["3131133", "3111111"]],
                "The two seven-particle chains give 23 and 21 impacts.",
            ),
            (
                "Pair counts",
                [
                    "bars",
                    [sum(k == j for t, k in events("3131133")) for j in range(6)],
                    list("012345"),
                ],
                "Number of impacts per gap, indexed by the left particle.",
            ),
        ],
        358: [
            ("Slow front", ["ribbon", ["131333"]], "Only the leftmost mass moves at the start."),
            (
                "First visits",
                ["bars", [1, 3, 13 / 3, 7, 29 / 3], list("12345")],
                "Times at which particles 1 to 5 first move.",
            ),
        ],
        359: [
            ("Early signal", ["ribbon", ["31111111"]], "The far end starts moving at time 5."),
            (
                "Late finish",
                ["bars", [1, 3, 7, 15, 31, 63, 127], list("2345678"), [6]],
                "Last impact time by chain length, with only the first mass heavy.",
            ),
        ],
        360: [
            (
                "Two accelerations",
                ["bars", [0, 3 / 4, 15 / 16], ["start", "first", "next"]],
                "Speed of the rightmost particle in 313.",
            ),
            (
                "Four arrivals",
                ["bars", list(map(float, echoes("31131331133"))), list("1234")],
                "All four impact times at the right boundary of 31131331133.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    big = parser.parse_args().large
    print(
        "n, excluded triples, maxima of count / first arrival / last time / terminal hits with witnesses"
    )
    for n in range(2, 16 if big else 10):
        study(n)
    for n in range(2, 61 if big else 16):
        r = events("3" + "1" * (n - 1))
        assert len(r) == n * (n - 1) // 2 and r[-1][0] == 2 ** (n - 1) - 1
        assert next(t for t, i in r if i == n - 2) == F(2 * n - 1, 3)
    print("single heavy head checked through", n)
    for w in ("313", "131333", "313113", "311311313", "31131331133"):
        print(w, "hits at the right", list(map(str, echoes(w))), "last time", events(w)[-1][0])
