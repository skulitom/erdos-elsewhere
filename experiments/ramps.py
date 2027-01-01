"""EE-377 to EE-380. Exact hull scores for balanced walks. Use --large for the reported ranges."""
import argparse
from itertools import combinations
from fractions import Fraction as F
from math import log


def words(n):
    for I in combinations(range(n), n // 2):
        yield "".join("+" if i in I else "-" for i in range(n))


def cut(v, S):
    a = [0]
    for u in v:
        a.append(a[-1] + (1 if u == "+" else -1))
    H = [0]
    for j in (*S, len(v)):
        while len(H) > 1:
            x, y = H[-2:]
            if (a[y] - a[x]) * (j - y) > (a[j] - a[y]) * (y - x):
                break
            H.pop()
        H.append(j)
    return H, [(a[j] - a[i], j - i) for i, j in zip(H, H[1:])]


def cost(v, S):
    return sum(F(x * x, y) for x, y in cut(v, S)[1])


def inspect(n):
    h = range(1, n)
    N = 0
    mean = var = 0
    ratio = 0
    worst = F(2)
    w2 = None
    top = 0
    for w in words(n):
        a = cost(w, h)
        x = {i: cost(w, [i]) for i in h}
        b = max(x.values())
        mean += a
        var += a * a
        N += 1
        if b and a / b > ratio:
            ratio = a / b
            w1 = w
        if not a or b == a:
            continue
        c = {(i, j): cost(w, [i, j]) for i, j in combinations(h, 2)}
        g = max(c.values())
        for i in h:
            if x[i] != b:
                continue
            peak = max(y for t, y in c.items() if i in t)
            if peak / g < worst:
                worst = peak / g
                w2 = w, i, b, peak, g
    print(
        n,
        "ratio",
        ratio,
        w1,
        "greedy",
        worst,
        w2,
        "moments",
        float(mean / N),
        float(var / N - (mean / N) ** 2),
    )

    return ratio, worst, var / N - (mean / N) ** 2


def levels(v, S):
    H, parts = cut(v, S)
    heights = [0]
    for u in v:
        heights.append(heights[-1] + (1 if u == "+" else -1))
    line = [0]
    for i, (a, b) in zip(H, parts):
        line.extend(heights[i] + a * j / b for j in range(1, b + 1))
    return ["plot", [heights, line], ["walk", "upper hull"]]


def full(v):
    return levels(v, range(1, len(v)))


def examples():
    w = "++-+-++-+--+-+--"
    v = "+-+-++-+-+--+-+-"
    return {
        377: [
            ("An open road", full("++-+--"), "Slopes 1, 0 and −1 give a score of four."),
            (
                "The six bridges",
                ["bars", [4, 2, 4 / 3, 4 / 3, 0, 0]],
                "Four steps give six equally likely scores with repetitions.",
            ),
        ],
        378: [
            ("All ramps", full(v), "The upper hull has five segments and scores 12/5."),
            (
                "One ramp",
                levels(v, [1]),
                "Only the first interior height constrains this hull. The score is 16/15.",
            ),
        ],
        379: [
            (
                "Greedy choice",
                levels(w, [7, 14]),
                "Choose ramp 7 first and add 14. The score reaches 24/7.",
            ),
            (
                "Joint optimum",
                levels(w, [2, 14]),
                "Opening 2 and 14 gives 4. Both tied with 7 in the first round.",
            ),
        ],
        380: [
            ("Four active ramps", full("+-++-+--+-"), "Slope drops occur at times 1, 4, 6 and 9."),
            (
                "Record corner counts",
                ["bars", [2, 3, 4, 5, 6], ["4", "8", "12", "16", "20"]],
                "Maximum with no run of three equal signs.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    big = parser.parse_args().large
    for n in range(4, 17 if big else 11, 2):
        r, w, v = inspect(n)
        print("variance offset", float(v) - 3 * log(n))
        assert (w + 2) ** 2 >= 8
    for n in range(2, 21 if big else 13, 2):
        print(
            "corners",
            n,
            max(
                (len(cut(w, range(1, n))[0]) - 2, w)
                for w in words(n)
                if "+++" not in w and "---" not in w
            ),
        )
    w = "++-+-++-+--+-+--"
    print("single ramps", [(j, str(cost(w, [j]))) for j in range(1, 16)])
    print("with 7", [(j, str(cost(w, sorted([7, j])))) for j in range(1, 16) if j != 7])
