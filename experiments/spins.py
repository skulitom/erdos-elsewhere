"""Inhomogeneous Ising rings. Integer transfer matrices and one numerical root scan."""
import argparse
from math import cos, pi
from itertools import combinations


def necklaces(n, k):
    for I in combinations(range(1, n), k - 1):
        s = "1" + "".join("1" if i in I else "0" for i in range(1, n))
        if all(s >= t[j:] + t[:j] for t in [s, s[::-1]] for j in range(n)):
            yield s


def poly(s):
    a = [1]
    b = [0]
    c = [0]
    d = [1]

    def plus(a, b, w):
        return [w * x + y for x, y in zip(a, b)]

    for x in s:
        w = 4 if x == "1" else 2
        a, b, c, d = (
            plus(a, b, w) + [0],
            [0] + plus(b, a, w),
            plus(c, d, w) + [0],
            [0] + plus(d, c, w),
        )
    return [x + y for x, y in zip(a, d)]


def gap(s):
    return max(t[j:] + t[:j] for t in (s, s[::-1]) for j in range(len(t)))


def even(n, k):
    return gap("".join(str((i + 1) * k // n - i * k // n) for i in range(n)))


from itertools import accumulate


def order(p):
    return list(accumulate(accumulate(p)))


def slope(p, q):
    d = [0] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            d[i + j] += x * y * (i - j)
    return d


def signs(c):
    z = [i > 0 for i in c if i]
    return sum(i != j for i, j in zip(z, z[1:]))


from math import comb


def shifted(d):
    return [sum(y * comb(i, k) for i, y in enumerate(d) if i >= k) for k in range(len(d))]


def first(p):
    n = len(p) - 1

    def real(x):
        return sum(a * cos((j - n / 2) * x) for j, a in enumerate(p))

    for k in range(1, 2049):
        if real(pi * k / 2048) <= 0:
            lo, hi = pi * (k - 1) / 2048, pi * k / 2048
            for _ in range(46):
                mid = (lo + hi) / 2
                if real(mid) > 0:
                    lo = mid
                else:
                    hi = mid
            return (lo + hi) / 2
    raise ValueError("no sign change")


def trial(r):
    return "11" + "01" * r + "00" + "10" * (r - 1)


def extent(p, x):
    return sum(t * x**j for j, t in enumerate(p))


def check(n, angles):
    for k in range(2, n - 1):
        D = {s: poly(s) for s in necklaces(n, k)}
        a = even(n, k)
        b = "1" * k + "0" * (n - k)
        assert all(sum(p) == 5**k * 3 ** (n - k) + 3**k for p in D.values())
        T = list(zip(*(order(p) for p in D.values())))
        assert order(D[a]) == [min(t) for t in T]
        assert order(D[b]) == [max(t) for t in T]
        if n == 2 * k:
            example = trial(k // 2) if k % 2 and k <= 11 else a
            assert poly(example)[k] == max(p[k] for p in D.values())
            print("central", n, example, poly(example)[k])
        if angles:
            roots = {s: first(p) for s, p in D.items()}
            assert max(roots.values()) <= roots[a] + 1e-8
            assert min(roots.values()) >= roots[b] - 1e-8
            if n == 6 and k == 3:
                print("first angles", roots)


def cross(n, k):
    a = even(n, k)
    b = "1" * k + "0" * (n - k)
    terms = shifted(slope(poly(b), poly(a)))
    nz = [x for x in terms if x]
    assert terms[0] == 0 and nz[0] > 0 > nz[-1] and signs(terms) == 1


def examples():
    def display(s):
        return ["bars", poly(s), list("0123456"), [3]]

    def tilted(z):
        d = [poly(s) for s in ["1100", "1010"]]
        u = [sum(i * x * z**i for i, x in enumerate(p)) / extent(p, z) for p in d]
        return ["bars", [round(x, 5) for x in u], ["block", "even"], [u.index(max(u))]]

    ns = [6, 10, 14, 18, 22, 26]
    return {
        449: [
            (s, display(s), "Weights by number of one-spins. The middle bar is highlighted.")
            for s in ["101010", "110100", "111000"]
        ],
        450: [
            (
                "Two defects",
                ["ribbon", [trial(2), "10" * 5]],
                "The top arrangement repeats a strong edge and a weak edge. The lower one alternates.",
            ),
            (
                "Relative advantage",
                [
                    "plot",
                    [
                        [
                            round(
                                100
                                * (poly(trial(n // 4))[n // 2] / poly("10" * (n // 2))[n // 2] - 1),
                                5,
                            )
                            for n in ns
                        ]
                    ],
                    ["%"],
                ],
                "Percent advantage at 6, 10, 14, 18, 22 and 26 sites. The final value is negative.",
            ),
        ],
        451: [
            (
                "One block",
                ["ribbon", ["111000", "101010"]],
                "A one denotes a strong interaction. Both rings use three of each strength.",
            ),
            (
                "First angle",
                [
                    "bars",
                    [round(first(poly(s)), 6) for s in ["111000", "110100", "101010"]],
                    ["block", "mixed", "even"],
                    [0],
                ],
                "The first numerical sign change appears closest to zero for the block.",
            ),
        ],
        452: [
            (
                f"Bias {z}",
                tilted(z),
                "The larger mean number of ones is highlighted. Compare the ordering as the bias rises.",
            )
            for z in [2, 3, 4, 8]
        ],
    }


def main(large):
    for n in range(4, 17 if large else 11):
        check(n, n <= (12 if large else 8))
    for r in range(1, 11):
        n = 4 * r + 2
        a = poly(trial(r))[n // 2]
        b = poly("10" * (2 * r + 1))[n // 2]
        assert (a > b) == (r <= 5)
        print("two word ratio", n, a / b)
    end = 33 if large else 14
    for n in range(4, end + 1):
        for k in range(2, n - 1):
            cross(n, k)
    print("one shifted sign change throughout, up to", end)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    main(parser.parse_args().large)
