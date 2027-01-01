"""EE-277–280. Run with --large for the full ranges in the notes."""
import argparse
from math import isqrt, comb, gcd
from fractions import Fraction


def difference(v):
    x = [0, 0] + v + [0, 0]
    return [a - 2 * b + c for a, b, c in zip(x, x[1:], x[2:])]


def quartic(n):
    return [comb(i + 1, 2) * comb(n - i + 1, 2) for i in range(1, n)]


def cost(cap, q, A, wall=True):
    D = sum(q)
    c = difference(q)
    n = len(q) + 1
    ideal = [0] + q + [0, 0]
    previous = 0
    dp = {(0, 0, 0): 0}
    # partial height, slope and area. Include final site.
    for i, r in enumerate(c):
        l = n - i
        last = ideal[i]
        previous += last
        high = ideal[i + 1]
        dd = {}
        for (y, v, z), e in dp.items():
            root = isqrt(cap - e)
            u = r * A
            for a in range((u - root + D - 1) // D, (u + root) // D + 1):
                w = v + a
                x = y + w
                t = z + y
                f = e + (a * D - u) ** 2
                if wall and (x < 0 or t > A):
                    continue
                if l == 0:
                    if y or w or t != A:
                        continue
                elif l == 1:
                    if x or t != A:
                        continue
                elif l == 2:
                    if t + x != A:
                        continue
                # Project the remaining error onto the first three orthogonal
                # polynomials on 1,...,l. The moments for 1,k,binom(k,2)
                # are fixed by the terminal slope, height and area.
                # Rounding each projection down gives a safe lower bound.
                if l > 0:
                    s0 = (high - last) * A - w * D
                    s1 = high * A - x * D + l * s0
                    s2 = previous * A - t * D + l * (high * A - x * D) + comb(l, 2) * s0
                    g = f + s0 * s0 // l
                    if l >= 2:
                        g += 3 * (2 * s1 - (l + 1) * s0) ** 2 // (l * (l * l - 1))
                    if l >= 3:
                        g += (
                            5
                            * (12 * s2 - 6 * l * s1 + (l + 1) * (l + 2) * s0) ** 2
                            // (l * (l * l - 1) * (l * l - 4))
                        )
                    if g > cap:
                        continue
                key = (x, w, t)
                dd[key] = min(f, dd.get(key, f))
        dp = dd
    return dp.get((0, 0, A))


def areas(n, B, wall=True):
    # Store possible signed areas as bits. An offset per step keeps
    # all shifts nonnegative. A remaining integer energy of e also
    # bounds the total absolute change of slope by e.
    bias = n * B if not wall else 0
    states = {(0, 0, 0): 1}
    for i in range(n):
        t = {}
        l = n - i - 1
        for (y, v, c), bits in states.items():
            d = isqrt(B - c)
            for a in range(-d, d + 1):
                w = v + a
                z = y + w
                f = c + a * a
                if (
                    -min(l * (B - f), bias) <= z <= l * (B - f)
                    and abs(w) <= B - f
                    and (z + l * w) ** 2 * 6 <= l * (l + 1) * (2 * l + 1) * (B - f)
                ):
                    key = (z, w, f)
                    t[key] = t.get(key, 0) | (bits << (z + bias))
        states = t
    r = 0
    for (y, w, f), bits in states.items():
        if y == 0 and f + w * w <= B:
            r |= bits
    return r >> (n * bias)


def gap(x):
    return ((x + 1) & ~x).bit_length() - 1


def stability(m):
    n = 8 * m - 1
    B = 4 * m
    target = [1] * m + [0] * (2 * m) + [-1] * (2 * m) + [0] * (2 * m) + [1] * m
    dp = {(0, 0, 0, 0): (0, ())}
    for i, b in enumerate(target):
        dd = {}
        l = n - i
        for (y, v, c, d), (area, prof) in dp.items():
            for a in range(-isqrt(B - c), isqrt(B - c) + 1):
                w = v + a
                f = c + a * a
                if (
                    (y + l * w) ** 2 * 6 > l * (l + 1) * (2 * l + 1) * (B - f)
                    or abs(w) > B - f
                    or y + w < 0
                ):
                    continue
                key = (y + w, w, f, d + abs(a - b))
                if key not in dd or dd[key][0] < area + y:
                    dd[key] = area + y, prof + (a,)
        dp = dd
    vs = {}
    for (y, v, c, d), a in dp.items():
        if y == v == 0:
            vs[d] = max(a, vs.get(d, (-1, ())))

    assert vs[0][0] == 12 * m**3
    return max(Fraction(m * d * d, 12 * m**3 - r) for d, (r, s) in vs.items() if d)


def examples():
    def plot(a):
        return ["plot", [[0] + a + [0]], ["height"]]

    def bends(a):
        return ["bars", difference(a)]

    u = [1, 2, 3, 4, 3, 2, 1]
    v = [1, 3, 4, 4, 3, 2, 1]
    winner = [1, 2, 3, 3, 2, 1]
    dip = [-1, -1, 0, 1, 1, 1]
    h = [11, 23, 30, 30, 22, 10]
    q = quartic(7)
    return {
        277: [
            (
                "Area sixteen",
                plot(u),
                "The bend at the peak costs four. The two end bends cost one apiece.",
            ),
            (
                "Area eighteen",
                plot(v),
                "Six unit bends give two more units of area. No choice at this price gives seventeen.",
            ),
        ],
        278: [
            (
                "The template at m = 1",
                bends(winner),
                "The bend word integrates to heights 1, 2, 3, 3, 2, 1.",
            ),
            (
                "A wider separation",
                bends([1, 2, 2, 2, 2, 1]),
                "Move the two negative bends apart. The area falls from 12 to 10 and the distance is four.",
            ),
        ],
        279: [
            (
                "Straight through zero",
                plot(dip),
                "The signed area is one. The bend at the crossing costs nothing.",
            ),
            (
                "Reflect the negative part",
                plot(list(map(abs, dip))),
                "The energy rises from six to ten. A single unit spike attains area one for six.",
            ),
        ],
        280: [
            (
                "Half the quartic",
                ["plot", [[0] + [x / 2 for x in q] + [0], [0] + h + [0]], ["real", "integer"]],
                "Both profiles have area 126 and agree at their two highest sites.",
            ),
            (
                "Twice the rounding errors",
                ["bars", [2 * x - y for x, y in zip(difference(h), difference(q))]],
                "Each of the eight bends contributes a quarter of a unit to the energy difference.",
            ),
        ],
    }


def run(large):
    for n in [8, 12, 16, 20, 25, 30, 35, 40, 45, 50] if large else [8, 12, 16, 20]:
        x = areas(n, 6)
        print("EE-277 span, first hole, maximum", n, gap(x), x.bit_length() - 1)
        if n == 8:
            assert (gap(x), x.bit_length() - 1) == (17, 18)
        if n == 50:
            assert (gap(x), x.bit_length() - 1) == (773, 816)
    for m in range(1, 6 if large else 4):
        ratio = stability(m)
        assert (
            ratio == [8, Fraction(72, 7), Fraction(32, 3), Fraction(32, 3), Fraction(32, 3)][m - 1]
        )
        print("EE-278", m, ratio)
    for n in range(2, 15 if large else 9):
        for B in range(0, 19 if large else 11, 2):
            assert areas(n, B, False) == areas(n, B)
    print("EE-279 agreement through span", n, "and energy", B)
    for n in range(2, 12 if large else 8):
        q = quartic(n)
        D = sum(q)
        assert D == comb(n + 3, 5)
        L = D // gcd(*q)
        values = []
        for a in range(1, L + 1):
            f = cost(7 * D * D, q, a)
            assert f is not None
            values.append(Fraction(f, D * D))
        print(
            "EE-280 span, period, worst error, first at",
            n,
            L,
            max(values),
            values.index(max(values)) + 1,
        )
        if n <= 10:
            assert max(values) == 6 - Fraction(6, D)
        if n == 11:
            assert max(values) == values[138] == Fraction(6101, 1001)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--large", action="store_true")
    run(parser.parse_args().large)
