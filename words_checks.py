"""Finite searches and certificates for Volume 7. Run with Python 3.10+."""
from fractions import Fraction
from functools import lru_cache
from itertools import combinations, product


def constant(mask, k):
    ends = mask
    for _ in range(k-1):
        ends = ((ends << 2) | (ends << 3)) & mask
        if not ends:
            return False
    return bool(ends)


def all_messages(a, b, k):
    # Each integer encodes a set of possible last positions. Keep one
    # integer per message, not per path, so different paths may coalesce.
    if not a or not b:
        return False
    level = [a, b]
    for _ in range(k-1):
        next_level = []
        for ends in level:
            reach = (ends << 2) | (ends << 3)
            if not (reach & a and reach & b):
                return False
            next_level.extend((reach & a, reach & b))
        level = next_level
    return True


def layouts(n, k):
    # Complementing every tile preserves robustness. Fix the first tile A.
    full = (1 << n) - 1
    for b in range(1 << (n-1)):
        a = full ^ b
        if not constant(a, k) or not constant(b, k):
            continue
        if all(all_messages(a & ~(1 << z), b & ~(1 << z), k) for z in range(n)):
            yield f"{b:0{n}b}".translate(str.maketrans("01", "AB"))


def check_hop():
    for k in range(1, 7):
        found = set(layouts(4*k, k))
        assert "AB"*(2*k) in found
        if k < 3:
            assert len(found) == 3
        else:
            assert found == {"AB"*(2*k), "AB"*k + "BA"*k}
        # Both possible one-letter extensions of a robust shorter word
        # would have to occur. Even an internal failure is allowed in either.
        assert len({w[:-1] for w in found}) == len(found)
        print(f"EE-024  R({k}) = {4*k}, {len(found)*2} layouts")
    # Beyond k=6, test only the second proposed construction.
    for k in range(7, 19):
        b = int("01"*k+"10"*k, 2)
        a = ((1 << (4*k))-1) ^ b
        assert all(all_messages(a & ~(1 << z), b & ~(1 << z), k)
                   for z in range(4*k))
    print("        checked the switched row through k = 18")


@lru_cache(None)
def proper(q):
    return {"".join(q[i] for i in range(len(q)) if mask >> i & 1)
            for mask in range((1 << len(q))-1)}


def advance(state, c, d):
    # Scores are completed pairs relative to the best empty queue.
    scores = dict(state)
    for q, t in state:
        if len(q) < d:
            scores[q+c] = max(scores.get(q+c, -d), t)
        if q.startswith(c):
            scores[q[1:]] = max(scores.get(q[1:], -d), t+1)
    gain = scores[""]
    assert gain in (0, 1)
    kept = tuple(sorted((q, t-gain) for q, t in scores.items()
                        if all(scores.get(r, -d)+len(r) < t+len(q) for r in proper(q))))
    assert all(-len(q) < t <= 0 or (q, t) == ("", 0) for q, t in kept)
    return kept, gain


def automaton(d):
    index = {(("", 0),): 0}
    todo = list(index)
    edges = []
    for i, state in enumerate(todo):
        for c in "AB":
            new, gain = advance(state, c, d)
            if new not in index:
                index[new] = len(todo)
                todo.append(new)
            edges.append((i, index[new], gain))
    return edges


PERIODS = [
    ("AAB", 1, 4),
    ("BBBAAA", 2, 12),
    ("ABBBBBAA", 3, 92),
    ("BBBAAAAABBBBBAAABBBBBAAAAABBBBBAAAAABBBAAAAABB", 18, 1194),
    ("AAAAABBBBBAAAAAAAAABBB", 9, 50792),
]


def direct_pairs(text, d):
    # Independent of the queue. Try all assignments to the two copies.
    def search(i, x, y):
        if abs(len(x)-len(y)) > d:
            return 0
        if i == len(text):
            return len(x) if x == y else 0
        return max(search(i+1, x, y), search(i+1, x+text[i], y),
                   search(i+1, x, y+text[i]))
    return search(0, "", "")


def check_queue():
    for d, (word, pairs, size) in enumerate(PERIODS, start=1):
        edges = automaton(d)
        assert len(edges) == 2*size
        rate = Fraction(pairs, len(word))
        a, b = rate.numerator, rate.denominator
        # Find integer vertex potentials, then check every edge from scratch.
        h = [0]*size
        for _ in range(size):
            changed = False
            for i, j, gain in edges:
                w = h[i]+b*gain-a
                if h[j] > w:
                    h[j] = w
                    changed = True
            if not changed:
                break
        assert all(h[j]-h[i] <= b*g-a for i, j, g in edges)
        for n in range(1, 8):
            for text in product("AB", repeat=n):
                state = count = 0
                for c in text:
                    _, state, gain = edges[2*state + (c == "B")]
                    count += gain
                assert count == direct_pairs(text, d)
        # The extremal word returns to the same state after a short warmup.
        state = 0
        for r in range(3):
            start = state
            count = 0
            for c in word:
                _, state, gain = edges[2*state + (c == "B")]
                count += gain
            assert count == pairs
        assert state == start
        print(f"EE-025  d = {d}, {size} states, potential range {min(h)}..{max(h)}, "
              f"retained {2*rate} on {word}")


def scattered(word, target):
    ways = [1]+[0]*len(target)
    for c in word:
        for j in range(len(target), 0, -1):
            if c == target[j-1]:
                ways[j] += ways[j-1]
    return ways[-1]


def counts(q):
    # q[i] counts B's before the i-th A. g is the sum of q[j]-q[i] over i<j.
    n = len(q)
    s = sum(q)
    squares = sum(x*x for x in q)
    g = sum((2*i+1-n)*x for i, x in enumerate(q))
    return ((n*squares-s*s-g)//2, (s*(n*n-s)-n*g-n*s+squares)//2)


def check_nest():
    for n in range(3, 13):
        # Fix the first letter A. Complementation exchanges the two targets.
        best, winners = -1, set()
        for pos in combinations(range(1, 2*n), n-1):
            q = (0, *(p-i for i, p in enumerate(pos, start=1)))
            tally = counts(q)
            if n <= 7:
                w = "".join("A" if i == 0 or i in pos else "B" for i in range(2*n))
                assert tally == (scattered(w, "ABBA"), scattered(w, "BAAB"))
            value = min(tally)
            if value > best:
                best, winners = value, set()
            if value == best:
                winners.add(q)
        formula, j = max(((n-i)*i*i*(i-1)//2, i) for i in range(1, n))
        assert formula == best and winners == {(0,)*(n-j)+(j,)*j}
        print(f"EE-026  n = {n}, score {best}, unique up to exchange, j = {j}")


TILE = "AAABAABABBBAAABABBABBB"
V = [20, 16, 11, 6, 1, 18, 13, 8, 3, 20, 15, 10, 5, 0, 17, 12, 7, 2, 19, 14, 9, 4]


def price(word):
    n = len(word)
    cost = list(range(n+1))
    errors = [[0]*(n+1) for _ in range(n+1)]
    for end in range(1, n+1):
        for start in range(end):
            errors[start][end] = errors[start+1][end-1] + (word[start] != word[end-1])
            cost[end] = min(cost[end], cost[start] + 1 + errors[start][end])
    return cost[n]


def necklaces(n):
    """Lexicographically least rotation of each word with least period n."""
    bits = [0]*(n+1)

    def extend(i, p, word, reverse):
        if i > n:
            if p == n:
                yield word, reverse
            return
        bits[i] = c = bits[i-p]
        yield from extend(i+1, p, (word << 1) | c, reverse | (c << (i-1)))
        if not c:
            bits[i] = 1
            yield from extend(i+1, i, (word << 1) | 1, reverse | (1 << (i-1)))

    yield from extend(1, 1, 0, 0)


def check_periods(limit=22):
    # Some reflection has <= 10 n/22 unequal ordered pairs, so a single
    # sufficiently long piece at the right phase costs <= 5/22 per letter.
    for n in range(1, limit+1):
        mask = (1 << n)-1
        for word, reverse in necklaces(n):
            for _ in range(n):
                if 22*(word ^ reverse).bit_count() <= 10*n:
                    break
                reverse = ((reverse << 1) & mask) | (reverse >> (n-1))
            else:
                raise AssertionError((n, word))
    print(f"        checked reflection bound for all periods through {limit}")


def check_mirror():
    assert len(TILE) == len(V) == 22
    for i in range(22):
        for n in range(44):
            s = (TILE*3)[i:i+n]
            mismatches = sum(a != b for a, b in zip(s, s[::-1]))//2
            assert 5*n + V[(i+n) % 22] + (i == 0) <= 22*(1+mismatches) + V[i]
            outer = sum(TILE[(i+j) % 22] != TILE[(i+n-1-j) % 22] for j in range(22))
            assert outer >= 10
    for m in range(1, 21):
        assert price(TILE*m) == 5*m+1
    print("EE-027  checked all 968 short pieces, all outer layers and 20 repetitions")
    check_periods()

    def squares(p):
        residues = {i*i % p for i in range(1, p)}
        return "".join("B" if i % p in residues or i == p else "A" for i in range(2*p))

    earlier = "AAABABBBAABABB"
    assert earlier[::-1] in squares(7)*2 and TILE in squares(11)*2
    assert price(squares(19)) == 8
    worst = []
    for n in range(1, 17):
        worst.append(max(price("A"+"".join(w)) for w in product("AB", repeat=n-1)))
    print("        worst prices at n = 1..16:", worst)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O to enable checks.")
    check_hop()
    check_queue()
    check_nest()
    check_mirror()
