"""Shortest adjacent reversals. All gap numbers start at zero."""
import sys
from functools import lru_cache


def options(a):
    for j in range(len(a) - 1):
        if a[j] < a[j + 1]:
            yield j, a[:j] + (a[j + 1], a[j]) + a[j + 2 :]


def turn_stats(n, balanced=False):
    @lru_cache(150000)
    def solve(a, d, counts):
        if all(a[i] > a[i + 1] for i in range(n - 1)):
            return 1, 0, 1, ()
        best = -1
        achieved = ways = 0
        witness = ()
        for j, b in options(a):
            c = counts
            if balanced:
                # Every crossing increases the sum in the first j+1 slots.
                h = j + 1
                amount = sum(a[:h]) - h * (h - 1) // 2 + b[j] - a[j]
                left = n // 2 - c[j] - 1
                if not left <= h * (n - h) - amount <= left * (n - 1):
                    continue
                if c[j] >= n // 2:
                    continue
                c = c[:j] + (c[j] + 1,) + c[j + 1 :]
            total, turns, num, w = solve(b, d[:j] + (-1, 1) + d[j + 2 :], c)
            if not total:
                continue
            ways += total
            t = turns + int(d[j] == -1) + int(d[j + 1] == 1)
            if t > best:
                best = t
                achieved = 0
                witness = (j,) + w
            if t == best:
                achieved += num
        return ways, best, achieved, witness

    ans = solve(tuple(range(n)), (0,) * n, (0,) * (n - 1) if balanced else ())
    solve.cache_clear()
    return ans


def wait(n, cap):
    @lru_cache(60000)
    def solve(a, d):
        for t in range(1, cap + 1):
            # Each of the next t swaps touches two places at most.
            if (
                sum(x > cap - t for x in d) > 2 * t
                and sum(x < y for i, x in enumerate(a) for y in a[i + 1 :]) >= t
            ):
                return None
        for j, b in options(a):
            r = tuple(0 if i == j or i == j + 1 else x + 1 for i, x in enumerate(d))
            if max(r) > cap:
                continue
            y = solve(b, r)
            if y is not None:
                return (j,) + y
        if all(a[i] > a[i + 1] for i in range(n - 1)):
            return ()

    ans = solve(tuple(range(n)), (0,) * n)
    solve.cache_clear()
    return ans


def cadence(n):
    @lru_cache(60000)
    def count(a, t):
        if t == n * (n - 1) // 2:
            return 1, ()
        ways = 0
        plan = ()
        for j, b in options(a):
            if (a[j + 1] - a[j] == 1) != (t % ((n + 1) // 2) == 0):
                continue
            x, z = count(b, t + 1)
            if x:
                ways += x
                plan = (j,) + z
        return ways, plan

    ret = count(tuple(range(n)), 0)
    count.cache_clear()
    return ret


EARLY = [1, 2, 4, 3, 0, 6, 1, 2, 5, 4, 0, 6, 1, 3, 2, 5, 0, 6, 1, 4, 3, 5, 0, 6, 2, 1, 4, 3]
OLD = [5, 4, 3, 2, 5, 4, 3, 1, 5, 4, 2, 3, 5, 4, 0, 1, 5, 2, 3, 4, 5]


def layers(n):
    return (list(range(0, n - 1, 2)) + list(range(1, n - 1, 2))) * (n // 2)


def inspect(n, w):
    a = list(range(n))
    d = [0] * n
    turns = longest = 0
    ages = [0] * n
    marks = []
    for i, j in enumerate(w):
        assert 0 <= j < n - 1 and a[j] < a[j + 1]
        x, y = a[j : j + 2]
        a[j], a[j + 1] = y, x
        if x + 1 == y:
            marks.append(i)
        turns += int(d[x] == -1) + int(d[y] == 1)
        d[x], d[y] = 1, -1
        ages = [v + 1 for v in ages]
        ages[x] = ages[y] = 0
        longest = max(longest, max(ages))
    assert a == list(range(n - 1, -1, -1))
    return longest, turns, marks


def examples():
    return {
        181: [
            (
                "Eight cards",
                ["wires", 8, EARLY],
                "Follow time from left to right. Each card crosses the other seven exactly once in 28 moves.",
            ),
            (
                "Card zero",
                ["wires", 8, EARLY, 0],
                "The highlighted card moves on steps 5, 7, 8, 14, 20, 22 and 24. Its longest pause lasts five swaps.",
            ),
        ],
        182: [
            (
                "Six turns",
                ["wires", 5, [0, 1, 2, 3, 2, 1, 0, 1, 2, 1]],
                "After the first four moves, each remaining move makes one of the two cards reverse direction.",
            ),
            (
                "Three turns",
                ["wires", 5, [0, 2, 1, 3, 0, 2, 1, 3, 0, 2]],
                "Same endpoints and same length. Here each interior card turns only at an end of the row.",
            ),
        ],
        183: [
            (
                "Balanced",
                ["wires", 6, layers(6)],
                "Each of the five gaps hosts exactly three swaps. In the first layer the swaps use gaps 0, 2 and 4.",
            ),
            (
                "Probability",
                [
                    "bars",
                    [
                        50,
                        round(21824 / 292864 * 100, 2),
                        round(191856948256 / 48608795688960 * 100, 2),
                    ],
                    ["4", "6", "8"],
                ],
                "The percentage of all shortest reversals using every gap equally falls from 50 percent to under half a percent.",
            ),
        ],
        184: [
            (
                "Five cards",
                ["wires", 5, [3, 2, 1, 3, 2, 0, 3, 1, 2, 3], "old"],
                "Gold marks meetings of labels originally next to each other. Here the four marks are three moves apart.",
            ),
            (
                "Seven cards",
                ["wires", 7, OLD, "old"],
                "Every fourth swap starting with the first joins two original neighbors. The remaining swaps always join labels differing by at least two.",
            ),
        ],
    }


if __name__ == "__main__":
    large = "--large" in sys.argv
    for n, s in enumerate(
        ["212", "132132", "1214321432", "125431254312543", "123165243162543162543"], 3
    ):
        w = [int(x) - 1 for x in s]
        assert inspect(n, w)[0] == n - 2 and wait(n, n - 3) is None
    assert inspect(8, EARLY)[0] == 5 and wait(8, 4) is None
    print("EE-181 minimum longest waits", 1, 2, 3, 4, 5, 5)
    for n in range(3, 9 if large else 8):
        total, best, num, w = turn_stats(n)
        assert best == inspect(n, w)[1] == (n - 1) * (n - 2) // 2
        assert num == [2, 4, 12, 40, 188, 920][n - 3]
        print("EE-182", n, total, best, num)
        if n % 2 == 0:
            even, t, how, z = turn_stats(n, True)
            assert even == [8, 21824, 191856948256][n // 2 - 2]
            assert all(z.count(i) == n // 2 for i in range(n - 1))
            assert inspect(n, layers(n))[1] == n - 2
            print("EE-183", n, even, "out of", total)
    assert inspect(7, OLD)[2] == list(range(0, 21, 4))
    for n in (3, 5, 7, 9):
        num, w = cadence(n)
        assert num == [2, 12, 31812, 275094165800][(n - 3) // 2]
        assert inspect(n, w)[2] == list(range(0, len(w), (n + 1) // 2))
        print("EE-184", n, num)
