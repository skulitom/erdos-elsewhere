"""Reproduce the roster experiments. Add --large for the full search ranges."""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations, product
import sys


def gaps(n, days):
    return [v-u for u, v in zip(days, days[1:]+(days[0]+n,))]


def intervals(word, worker):
    return gaps(len(word), tuple(i for i, c in enumerate(word) if c == worker))


def grace(word):
    n = len(word)
    value = 0
    for c in set(word):
        g = intervals(word, c)
        m = len(g)
        value = max(value, n//m-min(g), max(g)-(n+m-1)//m)
    return value


def partitions(n, smallest=1):
    if not n:
        yield ()
    for a in range(smallest, n+1):
        for tail in partitions(n-a, a):
            yield (a,)+tail


@lru_cache(None)
def choices(n, m, k):
    lo, hi = n//m-k, (n+m-1)//m+k
    return [sum(1 << i for i in p) for p in combinations(range(n), m)
            if all(lo <= d <= hi for d in gaps(n, p))]


def feasible(quotas, k):
    n = sum(quotas)
    jobs = sorted((choices(n, m, k) for m in quotas if m > 1), key=len)

    @lru_cache(None)
    def fit(i, used):
        if i == len(jobs):
            return True
        return any(fit(i+1, used | mask) for mask in jobs[i]
                   if not (mask & used) and (i > 0 or mask & 1))

    return fit(0, 0)  # rotate the first chosen worker onto day zero


def neighbors(word):
    for i in range(len(word)):
        if word[i-1] != word[i]:
            w = list(word)
            w[i-1], w[i] = w[i], w[i-1]
            yield "".join(w)


def connected(n, k):
    letters = "ABCD"[:k]
    groups = defaultdict(set)
    for w in map("".join, product(letters, repeat=n)):
        p = tuple(w.count(c) for c in letters)
        if p[0] and p == tuple(sorted(p)) and grace(w) <= 1:
            groups[p].add(w)
    for rest in groups.values():
        queue = [rest.pop()]
        for w in queue:
            for v in neighbors(w):
                if v in rest:
                    queue.append(v)
                    rest.remove(v)
        assert not rest


def base(n, m):
    q, r = divmod(n, m)
    return m*q*q+r*(2*q+1)


def energy(w):
    return sum(d*d for x in set(w) for d in intervals(w, x))


def all_ten():
    for a in combinations(range(10), 2):
        for b in combinations([i for i in range(10) if i not in a], 3):
            yield "".join("A" if i in a else "B" if i in b else "C" for i in range(10))


def check_energy(n):
    # Search only for a witness within the proposed budget. A failing triple
    # would be reported, without using the proposed bound as a lower bound.
    full, budget = (1 << n)-1, 2*n//5
    by_size = defaultdict(list)
    fixed = defaultdict(list)
    excess = {}
    for m in range(1, n//2+1):
        target = base(n, m)
        for days in combinations(range(n), m):
            value = sum(d*d for d in gaps(n, days))-target
            if value > budget:
                continue
            mask = sum(1 << i for i in days)
            by_size[m].append((value, mask))
            excess[mask] = value
            if not days[0] and m <= n//3 and all(
                    mask <= ((mask >> i) | ((mask << (n-i)) & full)) for i in days):
                fixed[m].append((value, mask))
        by_size[m].sort()
        fixed[m].sort()

    def works(a, b, c):
        for x, u in fixed[a]:
            for y, v in by_size[b]:
                if x+y > budget:
                    break
                if u & v:
                    continue
                z = full ^ u ^ v
                if c <= n//2:
                    last = excess.get(z, budget+1)
                else:
                    days = tuple(i for i in range(n) if z >> i & 1)
                    last = sum(d*d for d in gaps(n, days))-base(n, c)
                if x+y+last <= budget:
                    return True
        return False

    for a in range(1, n//3+1):
        for b in range(a, (n-a)//2+1):
            assert works(a, b, n-a-b), (a, b, n-a-b)


def tour(n, allowance):
    size = n*(n-1)
    lo, hi = n-allowance, n+allowance
    edges, word, visits = set(), [], [[] for _ in range(n)]

    def go(t, last, largest):
        if t == size:
            if last == 0 or (last, 0) in edges:
                return
            if all(p and lo <= p[0]+size-p[-1] <= hi for p in visits):
                return tuple(word)
            return
        choices = sorted(range(min(n, largest+2)), key=lambda i: visits[i][-1] if visits[i] else -1)
        for i in choices:
            if i == last or (last, i) in edges or len(visits[i]) == n-1:
                continue
            if visits[i] and t-visits[i][-1] < lo:
                continue
            if t >= hi and any(j != i and (not p or t-p[-1] >= hi) for j, p in enumerate(visits)):
                continue
            edges.add((last, i))
            visits[i].append(t)
            word.append(i)
            answer = go(t+1, i, max(i, largest))
            if answer:
                return answer
            edges.remove((last, i))
            visits[i].pop()
            word.pop()

    return go(0, -1, -1)


def examples():
    four, six = "ABCDACBDCADB", "012345021354032514205310415243"
    return {
        40: [(f"Order {w}", ["ribbon", [w, "".join(x if x == "B" else " " for x in w)]],
              f"B has gaps {intervals(w, 'B')}. C has gaps {intervals(w, 'C')}.")
             for w in ["ABCCBC", "ABCBCC", "CBCBCA"]],
        41: [(name, ["ribbon", [w]], caption)
             for name, w, caption in [
                 ("Start", "ABCABC", "All gaps are three. Exchange days 2 and 3, counting from one."),
                 ("Halfway", "ACBABC", "B and C now have gaps of two and four. Exchange days 5 and 6."),
                 ("Finish", "ACBACB", "All three workers are back to perfectly regular gaps.")]],
        42: [(w, ["bars", [sum(x*x for x in intervals(w, c)) for c in "ABC"], list("ABC"), [2]],
              f"Squared gaps cost {energy(w)} in total. The separate minima add up to 104.")
             for w in ["AABBBCCCCC", "ABCBCACBCC", "ABCCBACBCC"]],
        43: [(f"{n} workers", ["ribbon", [w[j:j+n] for j in range(0, len(w), n)]],
              f"Read across rows, then return to the start. All {len(w)} ordered handoffs are different.")
             for n, w in [(4, four), (6, six)]]
    }


if __name__ == "__main__":
    large = "--large" in sys.argv
    assert not feasible((1, 2, 3), 0)
    for n in range(1, 20 if large else 16):
        assert all(feasible(p, 1) for p in partitions(n))
        choices.cache_clear()
    print("EE-040 all partitions through", n)
    assert grace("ABCABC") == grace("ACBACB") == 0 and grace("ACBABC") == 1
    assert all(grace(v) > 0 for v in neighbors("ABCABC"))
    for k, bound in [(3, 12), (4, 10)]:
        for n in range(k, (bound if large else bound-2)+1):
            connected(n, k)
        print("EE-041", k, "workers through", n)
    costs = list(map(energy, all_ten()))
    assert len(costs) == 2520 and min(costs) == energy("ABCCBACBCC") == 108
    assert sum(base(10, m) for m in (2, 3, 5)) == 104
    for n in range(3, 23 if large else 18):
        check_energy(n)
    print("EE-042 checked triples through", n)
    for n, k in [(3, 1), (4, 2), (5, 2), (6, 3), (7, 2), (8, 3)]:
        if n < 8:
            assert tour(n, k-1) is None
        w = tour(n, k)
        assert w and set(zip(w, w[1:]+w[:1])) == {(i, j) for i in range(n) for j in range(n) if i != j}
        assert all(abs(g-n) <= k for i in range(n) for g in intervals(w, i))
        print("EE-043", n, k, "".join(map(str, w)))
