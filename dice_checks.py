"""Exact experiments and interval certificates for Volume 6. Run with Python 3.10+."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, product

# Exact outward rounding in fixed point. Ranges include both endpoints.
S = 1 << 96
B = 1 << 40


def ceildiv(x, y):
    return -(-x // y)


@lru_cache(maxsize=30000)
def exponential(x, upper):
    """Bound exp(-x) in units of 1/S. Use (1-x/B)^B and (1+x/B)^(-B)."""
    assert x >= 0
    if x >= 64:
        return S >> 64 if upper else 0
    z, b = x.numerator, B * x.denominator
    v = ceildiv(S*b, b+z) if upper else S*(b-z)//b
    for _ in range(40):
        v = (v*v + (S-1 if upper else 0)) // S
    return v


def check_interval(lo, hi, holds):
    """Bisect until every closed subinterval passes the given inequality."""
    pending = [(lo, hi)]
    count = 0
    while pending:
        a, b = pending.pop()
        if holds(a, b):
            count += 1
        else:
            assert b-a > F(1, 2**40), (a, b)
            mid = (a+b)/2
            pending.extend([(a, mid), (mid, b)])
    return count


def power_range(a, b, j):
    return (a**j, b**j) if j >= 0 else (b**j, a**j)


def wave_upper(x, y, a, b):
    # s in [x,y], ratio q in [a,b]. Six bands and both omitted tails.
    assert 12 <= a <= b <= 13 and F(1, 16) <= x <= y <= 11
    p = 0
    for j in range(-4, 2):
        lo, _ = power_range(a, b, 2*j)
        _, hi = power_range(a, b, 2*j+1)
        p += exponential(x*lo, True) - exponential(y*hi, False)
    return F(p, S) + y*a**(-9) + F(1, 2**64)


def check_wave():
    a, b = F(1209, 100), F(121, 10)
    lo, hi = F(1,16), F(11)
    assert b*b*lo <= hi
    p = check_interval(lo, hi, lambda x, y: wave_upper(x, y, a, a) < F(3, 4))
    s = F(2337, 10000)
    witness = sum(exponential(s*b**(2*j), False) - exponential(s*b**(2*j+1), True)
                  for j in range(-4, 2))
    assert 4*witness > 3*S
    outside = sum(check_interval(l, r, lambda x, y: wave_upper(x, y, a, b) < F(3, 4))
                  for l, r in [(lo, F(1,5)), (F(27,100), hi)])
    print(f"        Periodic comparison verified on {p} and {outside} intervals.")


def hump(x, upper):
    # x^2 exp(-x) increases until x = 2 and then falls.
    v = x.numerator**2 * exponential(x, upper)
    d = x.denominator**2
    return ceildiv(v, d) if upper else v//d


def tie_lower(x, y):
    r = F(323, 1000)
    low = sum(min(hump(x*r**j, False), hump(y*r**j, False)) for j in range(-2, 9))
    return F(low, 2*S)*(1-r)**2 > F(200600, 10**6)


def tie_upper(a, b):
    # Try a single phase t=5r+1/10 for each ratio r.
    x, y = 5*a+F(1,10), 5*b+F(1,10)
    up = 0
    for j in range(-4, 10):
        u, v = power_range(a, b, j)
        arg = min(max(F(2), x*u), y*v)
        up += hump(arg, True)
    assert x*b**(-5) >= 64 and b <= F(2,5)
    tail = y*y*b**20/(1-b*b) + F(1, 2**31)
    return (F(up, S)+tail)*(1-a)**2/2 < F(200602, 10**6)


def check_tie():
    # Outside [1/5,2/5] the log-period average already gives an upper bound.
    assert 5 * exponential(F(8,5), False) > S
    assert 5 * exponential(F(91,100), False) > 2*S
    assert F(16,25)/(2*F(8,5)) < F(200602, 10**6)
    assert F(9,25)/(2*F(91,100)) < F(200602, 10**6)
    low = check_interval(F(1), F(1000,323), tie_lower)
    high = check_interval(F(1,5), F(2,5), tie_upper)
    print(f"EE-023  Geometric optimum between 0.200600 and 0.200602 "
          f"({low} phase intervals, {high} ratio intervals).")



def leading(n, word, schedule):
    """Word from highest to lowest, in runs. Count both colors of maxima."""
    for k, side in schedule:
        left, wins = [n, n], [0, 0]
        for c, length in word:
            u = (left[0]*left[1])**k
            left[c] -= length
            assert left[c] >= 0
            wins[c] += u - (left[0]*left[1])**k
        assert left == [0, 0] and sum(wins) == n**(2*k)
        assert 4*wins[side] >= 3*sum(wins)


def check_lead():
    leading(4, [(0,1),(1,4),(0,3)], [(1,1),(6,0)])
    leading(43, [(0,1),(1,11),(0,42),(1,32)], [(1,0),(9,1),(64,0)])
    leading(543, [(0,1),(1,13),(0,138),(1,530),(0,404)], [(1,1),(9,0),(108,1),(1086,0)])
    u, c = F(41,42), F(61,84)
    assert u**12 < F(3,4)
    assert all(F(1,4) <= u**k - c**k < F(3,4) for k in range(1,12))
    print("EE-020  One, two and three changes on 4, 43 and 543 faces.")
    check_wave()


def both(n, p, q, earlier):
    """p and q are cumulative face counts at the ends of their runs.
    If the p color comes first, its first run beats no q faces.
    """
    before = (0,)+q if earlier else q
    high = low = 0
    for t, s, r in zip((0,)+p, p, before):
        high += (s*s-t*t)*r*r
        low += ((n-t)**2-(n-s)**2)*(2*n*r-r*r)
    return min(high, low)


def best_cycle(n):
    # An adjacent swap can improve one matchup without hurting any.
    # After all such swaps the run colors read A C B A C B ... up to rotation of names.
    options = {k: [c+(n,) for c in combinations(range(1,n), k-1)]
               for k in range(1,n+1)}
    best = short = 0
    for length in range(3, 3*n+1):
        A, C, Bset = (options[(length+2-i)//3] for i in range(3))
        ab = {(a,b): both(n,a,b,True) for a,b in product(A,Bset)}
        bc = {(b,c): both(n,b,c,False) for b,c in product(Bset,C)}
        ca = {(c,a): both(n,c,a,False) for c,a in product(C,A)}
        for a,b in product(A,Bset):
            if ab[a,b] > best:
                for c in C:
                    best = max(best, min(ab[a,b], bc[b,c], ca[c,a]))
        if length <= 7:
            short = best
    return short,best


def check_cycle():
    values = [best_cycle(n) for n in range(2,11)]
    assert values == [(4,4),(36,36),(135,135),(340,340),(780,780),(1276,1356),
                      (2164,2352),(3645,3735),(5673,5744)]
    # Independent enumeration of the toy example, including repeated rolls.
    # The C blocks have lengths 1, 4, 1. Derive the ranking directly.
    dice = [[4,5,6,7,16,17],[2,3,12,13,14,15],[1,8,9,10,11,18]]
    counts = [sum(keep(x,y) > keep(z,t) for x,y,z,t in product(a,a,b,b))
              for keep in (max,min) for a,b in zip(dice,dice[1:]+dice[:1])]
    assert counts == [784,804,780,784,780,804]
    print(f"EE-021  Exact optima for 2 to 10 faces. Six-face cycle counts {counts}.")


def check_six():
    # A two-color order is the list of opposite counts below each successive face.
    n = 6
    pairs = []
    for pos in combinations(range(2*n),n):
        order = tuple(x-i for i,x in enumerate(pos))
        if sum(order) == 18:
            pairs.append(order)
    inv = {p:tuple(sum(x<=i for x in p) for i in range(n)) for p in pairs}
    assert len(pairs) == 58
    triples = {}
    for p,q in product(pairs, repeat=2):
        if sum(x*y for x,y in zip(p,q)) != 72:
            continue
        for r in pairs:
            if sum(x*y for x,y in zip(inv[p],r)) != 72:
                continue
            # For each A face, the B and C labels below it must form a prefix of BC.
            if all((y == 0 or r[y-1] <= z) and (y == n or r[y] >= z) for y,z in zip(p,q)):
                triples.setdefault((p,q),set()).add(r)
    assert sum(map(len,triples.values())) == 66
    scores = []
    for (ab,ac),bcs in triples.items():
        for ad in pairs:
            for bc in bcs:
                for bd in triples.get((ab,ad),()):
                    for cd in triples.get((ac,ad),set()) & triples.get((bc,bd),set()):
                        a,b,c,d = [sum(x*y*z for x,y,z in zip(*v)) for v in (
                            (ab,ac,ad),(inv[ab],bc,bd),(inv[ac],inv[bc],cd),(inv[ad],inv[bd],inv[cd]))]
                        assert a+b+c+d == n**4
                        scores.append(a+b)
    assert len(scores) == 192 and max(scores) == 660 and min(scores) == 636


def test_team(dice):
    n = sum(dice[0].values())
    assert all(sum(d.values()) == n for d in dice)
    for a,b in combinations(dice,2):
        assert a.keys().isdisjoint(b)
    for count in range(2,5):
        for group in combinations(dice,count):
            wins = [0]*count
            for roll in product(*(d.items() for d in group)):
                p = 1
                for _,weight in roll:
                    p *= weight
                wins[roll.index(max(roll))] += p
            if count < 4:
                assert all(count*w == n**count for w in wins)
    return wins


def check_team():
    check_six()
    six = [{i+1:1 for i,c in enumerate("DACBBCADCABDDBACBACDDCAB") if c == col}
           for col in "ABCD"]
    large = [{8:90,20:30}, {4:40,12:48,16:32},
             {1:10,3:10,5:10,7:10,9:10,11:10,13:25,15:25,17:5,19:5},
             {2:20,6:20,10:20,14:50,18:10}]
    assert test_team(six) == [324,336,324,312]
    assert test_team(large) == [57600000,50400000,49680000,49680000]
    print("EE-022  192 fair six-face orders. Team maxima 660/1296 on six faces, "
          "witness 25/48 on 120 faces.")


if __name__ == "__main__":
    check_lead()
    check_cycle()
    check_team()
    check_tie()
