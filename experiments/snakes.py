"""EE-345 to EE-348. Search snakes up to rotation and reflection. --large uses 22 squares."""
import argparse

D = [1, 1j, -1, -1j]


def points(w):
    p = [0]
    for a in w:
        p.append(p[-1] + D["ENWS".index(a)])
    return p


def pairs(w):
    p = points(w)
    return [
        (i, j)
        for i, x in enumerate(p)
        for j, y in enumerate(p[: max(0, i - 2)])
        if abs(x.real - y.real) == abs(x.imag - y.imag) == 1
    ]


def burst(k):
    r = (k - 3) // 2
    core = "ENENNNWNWW" if k % 2 == 0 else "ENENNWNWWW"
    return (
        "EN" * r
        + core
        + "SW" * r
        + ("SWSWSSEENEN" if k % 2 == 0 else "SWSSEENE")
        + ("EN" if k % 2 == 0 else "NE") * r
    )


def check(w):
    p = points(w)
    return len(p) == len(set(p)) and all(
        abs(x - y) != 1 for i, x in enumerate(p) for y in p[: max(0, i - 1)]
    )


def flood(w):
    """Count finite components independently, using side adjacency of empty squares."""
    p = points(w)
    left, right = [int(f(z.real for z in p)) for f in (min, max)]
    low, high = [int(f(z.imag for z in p)) for f in (min, max)]
    cells = {
        x + y * 1j for x in range(left - 1, right + 2) for y in range(low - 1, high + 2)
    } - set(p)
    count = -1
    while cells:
        stack = [cells.pop()]
        count += 1
        while stack:
            x = stack.pop()
            for d in D:
                if x + d in cells:
                    cells.remove(x + d)
                    stack.append(x + d)
    return count


def search(n):
    # Position -> index. The first edge points east and the first turn goes north.
    s = {0: 0, 1: 1}
    holes = [0] * (n + 1)
    spans = [0] * (n + 1)
    turns = {}
    runs = {}

    def go(w, d, x, h, t, b, z):
        m = len(w) + 1
        if h:
            if h > holes[m]:
                holes[m] = h
            if z > spans[m]:
                spans[m] = z
            if t < turns.get(h, n + 1):
                turns[h] = t
            if b and m < runs.get(b, (n + 1,))[0]:
                runs[b] = m, w
        if m == n:
            return
        for a in (0, 1, -1):
            e = (d + a) % 4
            if e == 3 and t == 0:
                continue
            r = D[e]
            y = x + r
            if y in s or y + r in s or y + 1j * r in s or y - 1j * r in s:
                continue
            u = y + r + 1j * r
            v = y + r - 1j * r
            c = (u in s) + (v in s)
            s[y] = m
            go(
                w + "ENWS"[e],
                e,
                y,
                h + c,
                t + (a != 0),
                (b + 1 if c else 0),
                z + 2 * m - s.get(u, m) - s.get(v, m),
            )
            del s[y]

    go("E", 0, 1, 0, 0, 0, 0)
    print("length, maximum holes, maximum span")
    for i in range(7, n + 1):
        print(i, holes[i], spans[i])
        assert 6 * spans[i] <= i * i
    print("minimum turns by hole count", turns)
    print("earliest burst by length of run", runs)
    for k, (m, w) in runs.items():
        assert check(w) and flood(w) == len(pairs(w))
        if k >= 3:
            assert m == 3 * k + 10


def board(w, recent=1):
    p = points(w)
    left, right = [int(f(z.real for z in p)) for f in (min, max)]
    low, high = [int(f(z.imag for z in p)) for f in (min, max)]

    def mark(z):
        return "+" if z in p[-recent:] else "*" if z in p else "."

    return [
        "grid",
        [
            "".join(mark(x + y * 1j) for x in range(left, right + 1))
            for y in range(high, low - 1, -1)
        ],
    ]


def examples():
    v = "ENENNWWSWSWWNNENE"
    a = "ENNWNWWSSE"
    b = burst(4)
    return {
        345: [
            (
                "A path of squares",
                board("ENNWWS"),
                "The last square touches the first at a corner, closing one hole.",
            ),
            (
                "Four holes",
                board(v),
                "Eighteen occupied squares. Every extra corner contact creates a hole.",
            ),
        ],
        346: [
            ("Six turns", board(a), "Two rooms close together as the gold square arrives."),
            (
                "Fewest turns",
                ["bars", [3, 6, 9, 12, 15], ["1", "2", "3", "4", "5"]],
                "Minima by hole count among paths of at most 22 squares.",
            ),
        ],
        347: [
            ("Before the burst", board(b[:-4]), "The path has yet to enclose a hole."),
            (
                "Four moves later",
                board(b, 4),
                "Each gold square closes a room. The final one closes two.",
            ),
        ],
        348: [
            (
                "Long contacts",
                board(burst(3), 3),
                "The four index gaps in this 19-square path are 16, 6, 16 and 12.",
            ),
            (
                "Approaching a bound",
                [
                    "plot",
                    [
                        [
                            6 * sum(i - j for i, j in pairs(burst(k))) / (3 * k + 10) ** 2
                            for k in range(3, 26)
                        ],
                        [1] * 23,
                    ],
                    ["6S / n²", "ceiling"],
                ],
                "Burst lengths 3 to 25 alternate between odd and even constructions.",
            ),
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--large", action="store_true")
    big = parser.parse_args().large
    for k in range(3, 61):
        w = burst(k)
        n = len(w) + 1
        contacts = pairs(w)
        arrivals = {i for i, j in contacts}
        assert check(w) and n == 3 * k + 10 and flood(w) == len(contacts)
        assert all(i in arrivals for i in range(n - k, n))
        assert n * n - 6 * sum(i - j for i, j in contacts) == 6 * k + (43 if k % 2 else 64)
    print("burst family and deficits verified through 60")
    search(22 if big else 15)
