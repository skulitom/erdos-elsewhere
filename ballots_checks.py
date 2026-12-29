"""Finite experiments for Ballots. Python 3.10+, standard library."""


def check_dissent():
    """Local order certificates, exact electorates and the swapped blocks of EE-012."""
    from itertools import combinations, permutations

    def ranks(word):
        result = [0] * len(word)
        for r, i in enumerate(word):
            result[i] = r
        return tuple(result)

    def reference(n, start, step):
        return ranks([(start + j*step) % n for j in range(n)])

    def losses(a, s):
        return sum(x > a[(i+s) % len(a)] for i, x in enumerate(a))

    for n in (5, 7, 9):
        d = n//2
        cycles = [(i, j, k) for i, j, k in combinations(range(n), 3)
                  if max(j-i, k-j, n-k+i) <= d]
        assert len(cycles) == n*(n*n-1)//24
        # Rotate each ballot to name 0, then enumerate its remaining rank values.
        good = set()
        for suffix in permutations(range(1, n)):
            a = (0,) + suffix
            for i, j, k in cycles:
                if (a[i] > a[j]) + (a[j] > a[k]) + (a[k] > a[i]) != 1:
                    break
            else:
                good.add(a)
        assert good == {reference(n, 0, step) for step in (1, d)}

    for n in range(5, 102, 2):
        d = n//2
        demo = [reference(n, 0, 1), reference(n, d, 1), reference(n, 2*d, d)]
        for s in range(1, d+1):
            assert all(sum(a[i] > a[(i+s) % n] for a in demo) == 1 for i in range(n))
            assert losses(demo[0], s) == s and losses(demo[2], s) == n-2*s

    for n in (65, 129, 257):
        steps = (1, n//2)
        refs = [reference(n, start, step) for step in steps for start in range(n)]
        for h in (1, 2, 4):
            if 64*h > n:
                continue
            a = ranks([*range(n-h, n), *range(h, n-h), *range(h)])
            for s in range(1, n//2+1):
                assert losses(a, s) - s == min(s, max(0, 2*h-s))
            pairs = [(i, j) for i in range(n) for j in range(n) if a[i] < a[j]]
            assert min(sum(b[i] > b[j] for i, j in pairs) for b in refs) == h*(n-2*h)
    print("EE-012  Two exact circular orders at 5, 7 and 9 names. "
          "Three-voter examples through 101 names and block swaps through 257.")


def check_seats():
    """EE-013. Maximize the worst prefix guarantee over all candidate orders."""
    from fractions import Fraction
    from itertools import product

    def best(weights):
        n = len(weights) + 1
        # A subset can end with any one of its candidates. Keep its best history.
        size = 1 << n
        value = [0] * size
        opt = [0] * (n + 1)
        for mask in range(1, size):
            k = mask.bit_count()
            value[mask] = sum(w for i, w in enumerate(weights) if (3 << i) & mask)
            opt[k] = max(opt[k], value[mask])
        good = [False] * size
        good[0] = True
        for mask in range(1, size):
            # 4 * value >= (1 + sqrt(5)) * opt, with no rounded constants.
            k = mask.bit_count()
            diff = 4 * value[mask] - opt[k]
            if diff < 0 or diff**2 < 5 * opt[k]**2:
                continue
            sub = mask
            while sub:
                bit = sub & -sub
                if good[mask ^ bit]:
                    good[mask] = True
                    break
                sub ^= bit
        assert good[-1], weights

        # For the five-candidate examples, compute the exact best factor too.
        if n == 5 and sum(weights):
            ratio = [Fraction(1)] * size
            for mask in range(1, size):
                prev = max(ratio[mask ^ (1 << i)] for i in range(n) if mask & (1 << i))
                ratio[mask] = min(prev, Fraction(value[mask], opt[mask.bit_count()]))
            return ratio[-1]

    total = 0
    for gaps in range(1, 7):
        for w in product(range(4), repeat=gaps):
            if any(w):
                best(w)
                total += 1
    assert total == 5454
    b, a = 1, 2
    for _ in range(12):
        actual = best((b, a, a, b))
        assert actual == max(Fraction(a+b, 2*a), Fraction(2*a+b, 2*(a+b)))
        if (b, a) == (5, 8):
            assert actual == Fraction(13, 16)
        b, a = a, a+b
    print(f"EE-013  The target holds for {total:,} profiles and 12 five-candidate examples.")


def check_runoff():
    """EE-014. Every elimination must have a unique minimum."""
    from itertools import permutations

    # Each group supplies a multiplicity and a full ranking, favorite first.
    examples = {
        5: "1ABDCE 1ADEBC 1BACDE 1BCEAD 1CDEAB 2CEDAB 1DCEAB 2DECAB 4EABCD",
        6: "1ABDECF 1ACBDEF 1BACFDE 1BDAECF 1CBDAEF 1CBEADF 1CBFADE "
           "1DACBEF 1DAEBCF 1DAFBEC 1EABCDF 3EABCFD 3FABCDE 1FABDEC",
        7: "1ABDGECF 1ACBDEFG 1BACDEFG 1BDACEFG 1CBDAEFG 2CBGAEFD 2DACBEFG "
           "1DAGBECF 4EABCFGD 1EABGCFD 4FABDEGC 1FABGDEC 4GABECFD",
        8: "1ABCGEFHD 1ACBHEFDG 1BADGECFH 1BDAHEFGC 1CBDAEFGH 1CBEAFHDG "
           "1CBFAGEHD 1DACBEFGH 1DAEBGCFH 1DAFBECGH 2EABCHFDG 1EABDGCFH "
           "1EABHFDGC 1FABCDEGH 1FABDECGH 1FABDEGCH 1FABHDECG 1GABCEFDH "
           "3GABDECFH 1GABECFHD 2HABECFDG 3HABEFDGC",
    }
    for n, words in examples.items():
        names = "ABCDEFGH"[:n]
        fixed = [(int(w[0]), w[1:]) for w in words.split()]
        assert all(sorted(b) == list(names) for _, b in fixed)
        size = 1 + sum(k for k, _ in fixed)
        assert size == [15, 19, 25, 29][n-5]
        counts = {}

        def outcome(last):
            active = frozenset(names)
            order = ""
            while len(active) > 1:
                if active not in counts:
                    values = dict.fromkeys(active, 0)
                    for k, ballot in fixed:
                        values[next(c for c in ballot if c in active)] += k
                    counts[active] = values
                scores = counts[active].copy()
                scores[next(c for c in last if c in active)] += 1
                bottom = min(scores.values())
                losers = [c for c in active if scores[c] == bottom]
                if len(losers) != 1:
                    return ""
                assert bottom >= len(order) and sum(scores.values()) == size
                order += losers[0]
                active -= set(losers)
            return order + next(iter(active))

        if n == 5:
            assert outcome("BDAEC") == "ACBED"
            assert outcome("ACEBD") == "BDAEC"
            assert outcome("BEACD") == "ACBDE"
        winners = {r[-1] for b in permutations(names) if (r := outcome(b))}
        assert winners == set(names[2:])
        print(f"EE-014  {n} candidates, {size} voters, possible winners {''.join(sorted(winners))}.")


def check_ranks():
    """EE-015. Check the constructions and the cases just below saturation."""
    from itertools import combinations, combinations_with_replacement, permutations

    for n in range(4, 66, 2):
        k = n.bit_length()-1
        # Expand the last contestant into consecutive copies if n is not a power of two.
        m = 1 << k
        binary = []
        for j in range(k):
            row = []
            for i in range(m):
                name = i ^ (1 << j)
                row.extend(range(m-1, n) if name == m-1 else [name])
            binary.append(row)
        ends = [[i+1, *range(i), *range(i+2, n), i] for i in range(n-1)]
        ends.append([i ^ 1 for i in range(n)])

        def verify(rows, b):
            load = [[0] * n for _ in range(n)]
            for row in rows:
                assert sorted(row) == list(range(n))
                assert all(i != j for i, j in enumerate(row))
                for j, i in combinations(row, 2):
                    if j > i:
                        load[i][j] += 1
            assert max(map(max, load)) <= b

        verify(binary, 1)
        verify(ends, 2)
        verify(binary + ends, 3)
        assert len(binary + ends) == n+k

    def saturated(n):
        # Every shortest chain has h comparisons and must receive 3h reversals.
        h = n//2
        pairs = list(combinations(range(n), 2))
        required = 0
        chains = []
        for short in range(h):
            mask = i = 0
            for t in range(h):
                j = i + (1 if t == short else 2)
                mask |= 1 << pairs.index((i, j))
                i = j
            assert i == n-1
            chains.append(mask)
            required |= mask

        # p[i] is the rank of i. Each mask records which pairs are reversed.
        candidates = []
        for p in permutations(range(n)):
            if any(i == v for i, v in enumerate(p)):
                continue
            mask = sum(1 << q for q, (i, j) in enumerate(pairs) if p[i] > p[j])
            if all((mask & chain).bit_count() == 1 for chain in chains):
                candidates.append(mask)
        # A subset can replace a superset without changing any chain reversal.
        kept = []
        for mask in sorted(candidates, key=int.bit_count):
            if not any(a & mask == a for a in kept):
                kept.append(mask)

        def fill(available, free, remaining):
            if not remaining:
                return all(r == 0 or not (required >> q) & 1 for q, r in enumerate(free))
            # Fill the required pair with the fewest remaining choices first.
            q = min((i for i, r in enumerate(free) if r and (required >> i) & 1),
                    key=lambda i: sum((m >> i) & 1 for m in available))
            options = [m for m in available if (m >> q) & 1]
            for group in combinations_with_replacement(options, free[q]):
                left = [r - sum((m >> i) & 1 for m in group) for i, r in enumerate(free)]
                if min(left) < 0:
                    continue
                full = sum(1 << i for i, r in enumerate(left) if not r)
                rest = [m for m in available if not m & full]
                if fill(rest, left, remaining-free[q]):
                    return True
            return False

        return fill(kept, [3]*len(pairs), 3*h)

    assert saturated(4) and not saturated(6) and not saturated(8)
    print("EE-015  Checked panels at every even size 4 to 64. "
          "Exact maxima for 4, 6, 8 contestants are 6, 8, 11.")


if __name__ == "__main__":
    check_dissent()
    check_seats()
    check_runoff()
    check_ranks()
