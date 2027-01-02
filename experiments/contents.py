"""Content sums of partitions and weighted counts of growth histories."""
import argparse


def gaps(N):
    dp = [1] + [0] * N
    for b in range(1, N + 1):
        for j in range(b, N + 1):
            dp[j] |= dp[j - b] << (j * (b - 1))
    return dp


from math import isqrt


def T(x):
    return x * (x + 1) // 2


def inv(z):
    return (isqrt(8 * z + 1) - 1) // 2


def frog(d):
    H = d * d
    tot = d * H * (H + d) // 2 + sum(T(d - i) for i in [1, 2, 3])
    a = inv(tot)
    while a > inv(tot) - 100:
        r = tot - T(a)
        for b in range(inv(r), d - 2, -1):
            rem = r - T(b)
            c = inv(rem)
            if c >= b:
                break
            if c >= d - 3 and T(c) == rem:
                x = [a, b, c] + list(range(d - 4, -1, -1))
                y = list(range(d + H - 1, H - 1, -1))
                if not a > b > c:
                    continue
                assert sum(map(T, x)) == sum(map(T, y))
                n = sum(x) + sum(y) + d
                z = d + 2 * sum(map(min, x, y))
                return n, z, z / n ** (2 / 3), a, b, c
        a -= 1

    raise ValueError("search window exhausted")


from math import factorial


def check(N):
    A = gaps(N)
    p = {(): (1, 1, 1, 0)}
    for n in range(1, N + 1):
        new = {}
        for t, (w, pos, weak, c) in p.items():
            for i in range(len(t) + 1):
                r = t[i] if i < len(t) else 0
                if i and r == t[i - 1]:
                    continue
                u = t[:i] + (r + 1,) + t[i + 1 :]
                a = c + r - i
                old = new.get(u, (0, 0, 0))
                new[u] = (
                    old[0] + w,
                    old[1] + (pos if a > 0 or n == 1 else 0),
                    old[2] + (weak if a >= 0 else 0),
                    a,
                )
        p = new
        if n < 2:
            continue
        assert sum(w * w for w, x, y, c in p.values()) == factorial(n)
        assert len({c for w, x, y, c in p.values()}) == A[n].bit_count()
        rec = sum(x * w for w, x, y, c in p.values())
        weak = sum(y * w for w, x, y, c in p.values())
        zero = sum(w * w for w, x, y, c in p.values() if c == 0)
        j = min(
            [
                (sum(min(len([1 for r in t if r > i]), r) for i, r in enumerate(t)), t)
                for t, (_, _, _, c) in p.items()
                if c == 0
            ]
            or [(0, ())]
        )

        if n <= 15 or n % 5 == 0 or n in [39, 41]:
            print(
                "size",
                n,
                "weak/strict",
                weak / rec,
                "scaled atom",
                n * zero / factorial(n),
                "least overlap",
                j,
            )


def examples():
    def diagram(t):
        return [
            "grid",
            [
                "".join("*" if i == j else ("+" if i < j else "-") for j in range(r)).ljust(
                    max(t), "."
                )
                for i, r in enumerate(t)
            ],
        ]

    def pair(t):
        return [
            "grid",
            [
                "".join("*" if j < len(t) and i < t[j] else "+" for j in range(r)).ljust(
                    max(t), "."
                )
                for i, r in enumerate(t)
            ],
        ]

    A = gaps(10)

    def spectrum(n):
        return ["ribbon", ["".join("x" if A[n] >> i & 1 else "." for i in range(n * (n - 1) + 1))]]

    return {
        425: [
            (
                "Three squares",
                spectrum(3),
                "The x marks are attained sums from −3 through 3. Four values are absent.",
            ),
            (
                "Four squares",
                spectrum(4),
                "Five values occur among thirteen positions. Transposition reflects the row.",
            ),
        ],
        426: [
            (
                "Two long rows",
                pair((5, 5, 2, 1, 1, 1)),
                "Twelve teal squares belong to both diagrams. Three gold squares belong to this one alone.",
            ),
            (
                "The transpose",
                pair((6, 3, 2, 2, 2)),
                "The same twelve squares survive reflection. Both content sums are zero.",
            ),
        ],
        427: [
            (
                "Shape (2, 1)",
                diagram((2, 1)),
                "The upper right square contributes one. The lower left contributes minus one.",
            ),
            (
                "Ordered pairs",
                ["bars", [1, 4, 1], ["3", "21", "111"], [1]],
                "Pairs ending at each shape of size three. Four of the six give a zero sum.",
            ),
        ],
        428: [
            ("Step two", diagram((2,)), "Total one. Both tests still hold."),
            ("Step three", diagram((2, 1)), "Total zero. Only the weak test survives."),
            (
                "Step four",
                diagram((3, 1)),
                "Total two. The strict test still remembers the earlier return to zero.",
            ),
        ],
    }


def main(large):
    A = gaps(800 if large else 128)
    for n in [6, 12, 20, 64, 100, 400, 800]:
        if n < len(A):
            m = n * (n - 1) + 1 - A[n].bit_count()
            print("missing", n, m, m / n**1.5)
    for d in [4, 10, 20, 32, 100, 256, 500, 1000]:
        print("hooks", d, frog(d))
    check(50 if large else 22)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    main(parser.parse_args().large)
