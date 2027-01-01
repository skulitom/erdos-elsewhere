"""Enumerate landscapes. Use --large for nine ranks and the longer coefficient estimate."""
import argparse
from collections import defaultdict
from math import exp, log, lgamma, pi
from itertools import permutations
from math import factorial
from fractions import Fraction as F
from collections import Counter


def diagram(p):
    a = []
    for i, x in enumerate(p):
        if not x:
            continue
        d = len(p)
        for b in [p[:i][::-1], p[i + 1 :]]:
            y = x
            for z in b:
                if z < x:
                    d = min(d, y)
                    break
                y = max(y, z)
        if d > x:
            a.append((x, d))
    return tuple(sorted(a))


def merge_counts(n):
    # After placing rank zero there is one live component.
    f = [0, 1]
    for m in range(2, n + 1):
        g = [0] * (m + 1)
        for j, x in enumerate(f):
            if not j:
                continue
            g[j + 1] += x
            g[j] += (2 * j) ** 2 * x
            g[j - 1] += 2 * j * (j - 1) * (2 * j - 1) // 3 * x
        f = g
    return f[1]


def scales(k):
    # Coefficients of the exponential series after scaling z by four.
    a = [0.0, 4.0]
    b = [1.0]
    for i in range(1, k + 1):
        b.append(sum(j * a[j] * b[i - j] for j in range(1, i + 1)) / i)
        a.append(a[i] * 2 * i / (2 * i + 1))
    return b


def linked(w, flip):
    if len(w) <= 1:
        return True
    rem = set(w)
    queue = [rem.pop()]
    for p in queue:
        for i in range(1, len(p) - 2):
            for j in range(i + 1, len(p) - 1):
                mid = p[i : j + 1][::-1] if flip else (p[j],) + p[i + 1 : j] + (p[i],)
                q = p[:i] + mid + p[j + 1 :]
                if q in rem:
                    rem.remove(q)
                    queue.append(q)
                    if not rem:
                        return True
    return False


def check(n):
    f = Counter()
    groups = defaultdict(list)
    for p in permutations(range(n)):
        b = diagram(p)
        g = diagram(tuple(n - 1 - x for x in p))
        f[b] += 1
        groups[p[0], p[-1], b, g].append(p)
    peaks = Counter()
    for b, v in f.items():
        r = len(b) + 1
        peaks[r] = max(peaks[r], v)
    assert peaks == {
        r: (2 * r) ** (n - 2 * r + 1) * 2 ** (r - 1) * factorial(r - 1)
        for r in range(1, (n + 1) // 2 + 1)
    }
    a = sum(x * x for x in f.values())
    assert a == merge_counts(n)
    print("EE-245,246", n, dict(sorted(peaks.items())), "matching ordered pairs", a)
    if n >= 3 and n % 2:
        k = (n + 1) // 2
        small = sum(v for b, v in f.items() if all(y - x < k - 1 for x, y in b))
        prob = F(small, factorial(n))
        assert prob == [None, None, F(2, 3), F(11, 30), F(113, 630), F(17, 210)][k]
        assert abs(scales(k)[-1] / 4**k - float(prob)) < 1.0e-10
        print("EE-247 exact", k, prob)
    assert all(linked(v, True) for v in groups.values())
    if n == 6:
        assert sum(not linked(v, False) for v in groups.values()) == 8
    print("EE-248", len(groups), "classes, all connected")


def line(a):
    return ["plot", [a], ["Height"]]


def examples():
    a = [0, 4, 1, 3, 2]
    m = [0, 4, 3, 5, 2, 1]
    b = scales(256)
    return {
        245: [
            (
                "Two finite bars",
                line(a),
                "At height 3 the valley at 2 joins the one at 1. At height 4 that survivor joins 0.",
            ),
            (
                "Reverse the line",
                line(a[::-1]),
                "The order changes but the same younger minima die at heights 3 and 4.",
            ),
        ],
        246: [
            (
                "Count inputs",
                ["bars", [4, 2], ["Empty", "One bar"], []],
                "On three vertices four permutations have no bars. Two give the pair (1,2).",
            ),
            (
                "Count agreements",
                ["bars", [16, 4], ["Empty", "One bar"], [1]],
                "Squaring each count gives 20 ordered pairs with equal diagrams out of 36.",
            ),
        ],
        247: [
            (
                "A long bar",
                line([1, 4, 2, 3, 0]),
                "The rank 1 minimum survives until level 4. Its lifetime exceeds the cutoff of two.",
            ),
            (
                "A short bar",
                line([0, 2, 1, 3, 4]),
                "The minimum at 1 dies at 2. Every finite lifetime is below two.",
            ),
            (
                "Slow convergence?",
                [
                    "bars",
                    [round(log(b[k]) ** 3 / k, 2) for k in [4, 16, 64, 256]],
                    ["4", "16", "64", "256"],
                    [],
                ],
                "Series estimates for the scaled logarithm are still well below 27π².",
            ),
        ],
        248: [
            ("Start", line(m), "Keep 0 and 1 at the endpoints. The two bars are (1,5) and (3,4)."),
            (
                "Reverse four",
                line([0, 2, 5, 3, 4, 1]),
                "Reverse all interior positions. Both flood records stay fixed.",
            ),
            (
                "Reverse three",
                line([0, 2, 4, 3, 5, 1]),
                "Reverse the last three interior positions. The complemented barcode is still (1,2).",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    big = parser.parse_args().large
    for n in range(1, 10 if big else 9):
        check(n)
    for n in [8, 32, 128, 512]:
        h = sum(1 / j for j in range(1, n + 1))
        print(
            "EE-246 scaled rate from recurrence",
            n,
            h * h * exp((log(merge_counts(n)) - 2 * lgamma(n + 1)) / n),
        )
    b = scales(4096 if big else 256)
    for k in [4, 16, 64, 256, 1024, 4096]:
        if k < len(b):
            print("EE-247 floating series estimate", k, log(b[k]) ** 3 / k, "target", 27 * pi * pi)
