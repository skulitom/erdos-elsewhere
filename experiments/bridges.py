"""Four exact calculations for an up/down walk sampled without replacement."""
from math import comb, prod
from functools import lru_cache
from itertools import combinations
from collections import Counter


def bridges(n):
    for up in combinations(range(2*n), n):
        h = 0
        w = []
        for i in range(2*n):
            w.append(h)
            h += 1 if i in up else -1
        yield w


@lru_cache(None)
def weights(a):
    return [(2*i-a, comb(a, i)) for i in range(a+1)]


def total(a, b, c, d):
    s = 0
    for x, r in weights(a):
        for y, t in weights(b):
            for z, u in weights(c):
                w = -x-y-z
                if abs(w) <= d:
                    s += max(0, x, x+y, x+y+z)*r*t*u*comb(d, (d+w)//2)
    return s


def suggested(n):
    low = (n-2)//4*2+1
    return tuple(low+2*(i < (2*n-4*low)//2) for i in (3, 0, 2, 1))


def snapshots():
    for n in range(2, 25):
        ref = total(*suggested(n))
        for a in range(1, n//2+1):
            for b in range(a, 2*n-3*a+1):
                for c in range(a, 2*n-a-2*b+1):
                    d = 2*n-a-b-c
                    score = total(a, b, c, d)
                    assert score <= ref
                    if n <= 6:
                        assert score == sum(max(0, w[a], w[a+b], w[a+b+c]) for w in bridges(n))
    print("EE-032 checked through length 48")


@lru_cache(None)
def cat(j):
    return comb(2*j, j)//(j+1)


def calendars(n):
    # First count each exact peak set, then add over subsets.
    f = [0]*(1 << n)
    for b in range(1, 1 << n):
        points = [i for i in range(n) if b >> i & 1]
        f[b] = prod(cat(y-x-1) for x, y in zip(points, points[1:]+[points[0]+n]))
    assert 2*sum(f) == comb(2*n, n)
    if n <= 7:
        observed = Counter()
        for w in bridges(n):
            top = max(w)
            observed[sum(1 << i for i, h in enumerate(w) if h == top)] += 1
        for mask in range(1, 1 << n):
            a = sum(1 << (2*i) for i in range(n) if mask >> i & 1)
            assert f[mask] == observed[a] == observed[2*a]
    for i in range(n):
        for b in range(1 << n):
            if b >> i & 1:
                f[b] += f[b ^ (1 << i)]
    best = [comb(2*n, n)]*(n+1)
    for b, count in enumerate(f):
        k = b.bit_count()
        best[k] = min(best[k], count)
    assert best == [f[sum(1 << (i*n//k) for i in range(k))] for k in range(n+1)]
    for m in range(2*n+1):
        assert best[m//2]+best[m-m//2] == min(
            best[j]+best[m-j] for j in range(max(0, m-n), min(n, m)+1))
    return best


@lru_cache(None)
def queries(n, k):
    if k in (0, n):
        return 0, 0

    def branch(i):
        return comb(n, k) + sum(
            queries(i, j)[0]*comb(n-i, k-j)+queries(n-i, k-j)[0]*comb(i, j)
            for j in range(max(0, k-n+i), min(i, k)+1))

    return min((branch(i), i) for i in range(1, n//2+1))


@lru_cache(None)
def win(a, b, k):
    if k == 0:
        return 0
    if k > a:
        return comb(a+b, a)
    call = comb(a+b, a)-comb(a+b, a-1)+sum(
        cat(j)*win(a-j-1, b-j, k-1) for j in range(a))
    wait = win(a-1, b, k)+sum(cat(j-1)*win(a-j, b-j, k) for j in range(1, a+1))
    return max(call, wait)


@lru_cache(None)
def stepwise(a, b, k, gap=0, covered=False):
    # Independent game tree. Also permit a call at the final time.
    def advance(left, live):
        if a+b == 0:
            return int(live)
        up = stepwise(a-1, b, left, max(gap-1, 0), live and gap > 0) if a else 0
        down = stepwise(a, b-1, left, gap+1, live) if b else 0
        return up+down

    return max(advance(k, covered), advance(k-1, True) if k and not gap else 0)


def examples():
    gaps = [(2, 2, 2, 2), (1, 1, 3, 3), (1, 3, 1, 3)]
    return {
        32: [("Gaps "+", ".join(map(str, g)), ["segments", [
            [[sum(g[:i]), sum(g[:i+1]), i, t] for i, t in enumerate(g)]]],
            f"Observe after the first three segments. Total of the sampled maxima on 70 walks is {total(*g)}.")
             for g in gaps],
        33: [("Miss "+str(k), ["circle", list(range(8)), [[i, (i+1)%8] for i in range(8)],
              [2 if t in {2*(i*4//j)+p for p, j in enumerate([k//2, k-k//2]) for i in range(j)} else 0
               for t in range(8)]], "Coral marks missed times. Split them between the two parities.")
             for k in range(1, 8)],
        34: [(f"{2*n} steps", ["bars", [queries(2*n, k)[0]/comb(2*n, k) for k in range(2*n+1)],
              list(range(2*n+1)), [n]], "Expected queries against the number of up-steps. The central bar is a bridge.")
             for n in (2, 3, 4, 6)],
        35: [(f"{2*n} steps", ["bars", [100*win(n, n, k)/comb(2*n, n) for k in range(1, 9)],
              list(range(1, 9))], "Best success percentage with one to eight calls.")
             for n in (8, 16, 25, 49)]
    }


if __name__ == "__main__":
    snapshots()
    for n in range(1, 19):
        b = calendars(n)
        if n == 8:
            assert 2*b[4] == 3910
    print("EE-033 checked every observation budget through length 36")
    assert [queries(n, n//2)[0] for n in (4, 6, 8)] == [14, 76, 366]
    assert queries(10, 5)[1] == 2
    for n in (2, 4, 8, 16, 32, 64):
        assert all(queries(n, k)[1] == n//2 for k in range(1, n))
    print("EE-034 checked every composition through 64 at dyadic lengths")
    for n in range(1, 13):
        for k in range(n+2):
            assert win(n, n, k) == stepwise(n, n, k)
    for n, target in [(25, 2), (49, 3), (100, 5), (196, 7)]:
        assert 2*win(n, n, target-1) < comb(2*n, n) <= 2*win(n, n, target)
        print("EE-035", n, target)
