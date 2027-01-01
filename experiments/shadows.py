"""Exact searches for Shadows. No external dependencies."""
from itertools import combinations, permutations
from collections import defaultdict


def rays(p):
    return (tuple(sorted(i+j for i, j in enumerate(p))),
            tuple(sorted(i-j for i, j in enumerate(p))))


def hidden(p, group):
    differences = {sum(1 << i for i, (x, y) in enumerate(zip(p, q)) if x != y)
                   for q in group if p != q}
    for k in range(len(p)+1):
        for rows in combinations(range(len(p)), k):
            mask = sum(1 << i for i in rows)
            if all(mask & d for d in differences):
                return len(p)-k


def rooks(n):
    groups = defaultdict(list)
    for p in permutations(range(n)):
        groups[rays(p)].append(p)
    size = max(map(len, groups.values()))
    guarantee = min((hidden(p, g) for g in groups.values() if len(g)>1 for p in g), default=n)
    return len(groups), size, guarantee


def cutouts(n):
    # Four bits per scan line ensure no carries for these sizes.
    assert n < 16
    bits = (1 << n)-1
    intervals = []
    for i in range(n):
        for j in range(i+1, n+1):
            intervals.append(((1 << j)-(1 << i), j-i, sum(1 << (4*t) for t in range(i, j))))

    def generate(rows, prev, seen, lengths, cols, up, down):
        i = len(rows)
        if i == n:
            if seen == bits:
                yield (lengths, cols, up, down), rows
            return
        for mask, length, z in intervals:
            if (i and not prev & mask) or seen & ~prev & mask:
                continue
            if i == n-1 and seen | mask != bits:
                continue
            yield from generate(rows+(mask,), mask, seen | mask, lengths*16+length,
                                cols+z, up+(z << (4*i)), down+(z << (4*(n-1-i))))

    total = pairs = peak = 0
    groups = defaultdict(list)
    for key, p in generate((), 0, 0, 0, 0, 0, 0):
        total += 1
        for q in groups[key]:
            pairs += 1
            peak = max(peak, sum((x ^ y).bit_count() for x, y in zip(p, q)))
        groups[key].append(p)
    return total, pairs, peak


def pinwheel(r):
    def paint(x, y, first):
        sign = x*y*(x*x-y*y)
        black = sign < 0
        if first and sign and (x+y) % 2 == 0:
            black = not black
        return "#" if black else "."

    axis = range(-r, r+1)
    return [["".join(paint(x, y, a) for x in axis) for y in axis] for a in (True, False)]


def scan(pic):
    n = len(pic)
    a = [[0]*(2*n) for _ in range(4)]
    for i, row in enumerate(pic):
        for j, c in enumerate(row):
            if c == "#":
                for t, k in enumerate((i, j, i+j, i+n-j)):
                    a[t][k] += 1
    return a


def edges(pic):
    return sum(c != row[j-1] for row in pic for j, c in enumerate(row) if j) + sum(
        c != pic[i-1][j] for i, row in enumerate(pic) if i for j, c in enumerate(row))


P = (2, 5, 8, 1, 4, 7, 0, 3, 6)
Q = (2, 3, 8, 7, 4, 1, 0, 5, 6)


def examples():
    def board(p, rows):
        return ["."*j+("+" if i in rows else "o")+"."*(len(p)-1-j)
                for i, j in enumerate(p)]

    shapes = [["..#.", "###.", ".###", ".#.."],
              ["..#...", "..#...", "..####", "####..", "...#..", "...#.."]]
    return {
        28: [("Placement "+str(i+1), ["grid", board(p, [])],
              "Row sums and column sums are all one. Both placements give the same two diagonal histograms.")
             for i, p in enumerate((P, Q))],
        29: [(str(len(g))+" by "+str(len(g)), ["pair", g, [line[::-1] for line in g]],
              f"{sum(a!=b for row in g for a,b in zip(row,row[::-1]))} cells change. Every scan agrees.")
             for g in shapes],
        30: [(str(2*r+1)+" by "+str(2*r+1), ["pair", *pinwheel(r)],
              f"The two textures differ by {8*(r-1)*(r-2)} internal edges.") for r in (4, 6, 9, 12)],
        31: [(f"{k} visible", ["grid", board(P, (0, 1, 4)[:k])],
              ["Twelve boards fit these scans.", "The first row alone leaves several choices.",
               "Every pair of clues still leaves a rival.", "These three marked positions force all six others."][k])
             for k in range(4)]
    }


if __name__ == "__main__":
    expected = [(1, 1, 1), (2, 1, 2), (6, 1, 3), (23, 2, 3), (115, 2, 4),
                (674, 2, 5), (4718, 2, 6), (37371, 6, 6), (335435, 12, 6)]
    assert rays(P) == rays(Q)
    for n, row in enumerate(expected, 1):
        result = rooks(n)
        assert result == row
        print("EE-028, EE-031", n, result)
    group = [p for p in permutations(range(9)) if rays(p) == rays(P)]
    assert len(group) == 12 and hidden(P, group) == 6
    assert [p for p in group if all(p[i] == P[i] for i in (0, 1, 4))] == [P]
    for n, row in enumerate([(68, 0, 0), (1110, 1, 8), (19010, 16, 8), (329126, 52, 16)], 3):
        assert cutouts(n) == row
        print("EE-029", n, row)
    for _, (_, a, b), _ in examples()[29]:
        assert scan(a) == scan(b)
    for r in range(2, 51):
        a, b = pinwheel(r)
        assert scan(a) == scan(b)
        assert edges(a)-edges(b) == 8*(r-1)*(r-2)
    print("EE-030 checked odd side lengths 5 to 101")
