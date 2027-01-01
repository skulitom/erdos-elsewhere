"""Fair prefix tests for three people. All searches are exact."""
from itertools import combinations, permutations


def allocations(m):
    for a in combinations(range(3 * m), m):
        for b in combinations([i for i in range(3 * m) if i not in a], m):
            yield tuple(0 if i in a else 1 if i in b else 2 for i in range(3 * m))


def fair(a, p, i):
    c = [0, 0, 0]
    for j in p:
        c[a[j]] += 1
        if c[a[j]] > c[i] + 1:
            return False
    return True


def rainbow(a, p):
    return sum(len(set(a[x] for x in p[j : j + 3])) == 3 for j in range(0, len(p), 3))


def switches(a):
    return sum(x != y for x, y in zip(a, a[1:]))


def word(a):
    return "".join("ABC"[x] for x in a)


def survey():
    u = list(allocations(2))
    p = tuple(range(6))

    def mask(p, i):
        return sum(1 << j for j, a in enumerate(u) if fair(a, p, i))

    first = mask(p, 0)
    b, c = [{first & mask(q, i) for q in permutations(p)} for i in [1, 2]]
    family = {x & y for x in b for y in c}
    return u, family


def adj(u):
    d = {a: i for i, a in enumerate(u)}
    masks = []
    for v in u:
        a = list(v)
        mask = 0
        for j in range(len(a)):
            for i in range(j):
                if a[i] == a[j]:
                    continue
                a[i], a[j] = a[j], a[i]
                mask |= 1 << d[tuple(a)]
                a[i], a[j] = a[j], a[i]
        masks.append(mask)
    return masks


def diameter(pool, edges):
    best = 0
    over = pool
    while over:
        root = over & -over
        over -= root
        seen = front = root
        depth = 0
        while seen != pool:
            candidates = 0
            while front:
                x = front & -front
                front -= x
                candidates |= edges[x.bit_length() - 1]
            front = candidates & pool & ~seen
            if not front:
                return float("inf")
            seen |= front
            depth += 1
        best = max(best, depth)
    return best


orders = [(0, 1, 2, 3, 4, 5), (0, 2, 3, 1, 4, 5), (0, 3, 1, 2, 4, 5)]
judges = [
    tuple(range(12)),
    (0, 3, 6, 1, 4, 9, 2, 7, 10, 5, 8, 11),
    (0, 4, 7, 1, 3, 11, 2, 8, 9, 5, 6, 10),
]
trial = (0, 2, 1, 2, 1, 0, 1, 0, 2, 0, 2, 1)


def views(a, ps):
    return [word(a[j] for j in p) for p in ps]


def accepted(a, ps):
    return all(fair(a, q, i) for i, q in enumerate(ps))


def cuts_survey(u, family):
    # Renaming gifts fixed the first ranking, so let the physical order vary.
    choices = {
        sum(1 << i for i, a in enumerate(u) if switches(tuple(a[j] for j in p)) <= 4)
        for p in permutations(range(6))
    }
    return min((x & y).bit_count() for x in family for y in choices)


def blocks(s):
    return " ".join(s[i : i + 3] for i in range(0, len(s), 3))


def examples():
    return {
        161: [
            (
                "Rejected",
                ["ribbon", views([0, 1, 2, 0, 1, 2], orders)],
                "Each row shows the owners in one person's ranking, A first, then B, then C. B sees ACA and falls two behind A.",
            ),
            (
                "Accepted",
                ["ribbon", views([0, 0, 1, 2, 1, 2], orders)],
                "Now the three personal tests pass. With a common ranking given by the first row, C would fail after two gifts.",
            ),
        ],
        162: [
            (
                "Four steps",
                ["ribbon", ["ABCABC", "BACABC", "BCAABC", "BCABAC", "BCABCA"]],
                "Read down the rows. Each move exchanges two gifts, keeping both triples complete under a common order.",
            ),
            (
                "A bad swap",
                ["ribbon", ["ABCABC", "BBCAAC"]],
                "Exchanging gifts 0 and 4 gives B both first gifts. In the shared ranking A and C fall two behind.",
            ),
        ],
        163: [
            (
                "On the line",
                ["ribbon", ["AABCCB"]],
                "Three owner changes suffice for these differing rankings. The first two gifts stay together.",
            ),
            (
                "Shared order",
                ["ribbon", ["ABC CBA ABC", "ABCCBAABC"]],
                "When everyone reads left to right each triple needs two cuts. The matching letters at both joins save two more cuts.",
            ),
        ],
        164: [
            (
                "Three judges",
                ["ribbon", [blocks(s) for s in views(trial, judges)]],
                "Each row lists the same gifts in a different order. The first two judges see four good triples. The last sees two.",
            ),
            (
                "Ten of twelve",
                ["bars", [4, 4, 2], ["I", "II", "III"], [2]],
                "The best combined score is ten. Eleven would force the last triple to contain the three remaining distinct letters too.",
            ),
        ],
    }


if __name__ == "__main__":
    u, family = survey()
    sizes = [x.bit_count() for x in family]
    assert (len(u), len(family), min(sizes), max(sizes)) == (90, 3580, 30, 48)
    assert sum(accepted(a, orders) for a in u) == 30
    assert sum(accepted(a, [orders[0]] * 3) for a in u) == 36
    print("EE-161 fair sets", len(family), "range", min(sizes), max(sizes))
    edges = adj(u)
    values = {diameter(x, edges) for x in family}
    assert values == {4}
    print("EE-162 possible diameters", values)
    least = cuts_survey(u, family)
    assert least == 10
    assert accepted((0, 0, 1, 2, 2, 1), orders)
    print("EE-163 fewest divisions with at most four cuts", least)
    pairs = set()
    for p in judges:
        assert sorted(p) == list(range(12))
        for i in range(0, 12, 3):
            for pair in combinations(sorted(p[i : i + 3]), 2):
                assert pair not in pairs
                pairs.add(pair)
    assert [rainbow(trial, p) for p in judges] == [4, 4, 2]
    scores = [sum(rainbow(a, p) for p in judges) for a in allocations(4)]
    assert len(scores) == 34650 and max(scores) == 10
    print("EE-164 checked", len(scores), "best", max(scores))
