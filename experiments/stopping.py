"""EE-076 to EE-079. The --large switch runs the full searches quoted in the notes."""
import sys
from fractions import Fraction
from itertools import combinations
from math import comb, factorial


def solve(n, targets, widths=False):
    # w[j] is the immediate reward in units of 1/n!. Insertion of the next
    # item on either side gives a weighted average of adjacent entries.
    scale = factorial(n)
    w = [scale*int(i in targets) for i in range(n)]
    v, profile = 0, []
    for t in range(n,0,-1):
        if widths and t < n:
            profile.append((t,sum(x > v for x in w)))
        gain = sum(x-v for x in w if x > v)
        if not gain and not widths:
            # All earlier rewards are convex combinations of this row.
            break
        assert gain % t == 0
        v += gain//t
        # Each current entry is an integer multiple of t! (n-t)!.
        w = [((t-1-j)*w[j]+(j+1)*w[j+1])//t for j in range(t-1)]
    return (v,profile) if widths else v


def direct(n, targets):
    # Independent rational check using the subset-counting formula.
    v = Fraction()
    for t in range(n,0,-1):
        w = [Fraction(sum(comb(k,j)*comb(n-1-k,t-1-j) for k in targets),
                      comb(n,t)) for j in range(t)]
        v = sum(max(x,v) for x in w)/t
    return v


def extremes(n):
    for k in range(1,n+1):
        top = solve(n,range(k))
        least, worst = factorial(n)+1, []
        for a in combinations(range(n), k):
            z = solve(n,a)
            if n <= 7:
                assert z == direct(n,a)*factorial(n)
            assert z <= top
            if z == top:
                assert a[-1]-a[0] == k-1
            if z < least:
                least, worst = z, [a]
            elif z == least:
                worst.append(a)
        if n == 2*k+1:
            assert worst == [tuple(range(1,n,2))]
            print("Odd set", n, Fraction(least, factorial(n)))


def pair(n):
    return min((solve(n,(i,j)),i,j) for i,j in combinations(range(n),2) if i+j<n)


def unimodal(seq):
    if not seq:
        return True
    k = seq.index(max(seq))
    return seq == sorted(seq[:k]) + sorted(seq[k:], reverse=True)


def examples():
    data = [(16,5,9),(32,13,18),(64,27,34),(128,57,67)]
    profile = solve(31,[15],True)[1][:12]
    return {
        76: [
            ("Tied", ["grid",["****..",".****.","..****"]], "Each four-cell block wins in 688 of the 720 possible orders."),
            ("All sets", ["bars",[solve(6,a) for a in combinations(range(6),4)]],
             "Counts of wins for all 15 sets, in lexicographic order. Three share the maximum."),
        ],
        77: [
            ("Alternating", ["grid",[".*.*.*."]], "With seven arrivals these three target ranks give 59/105."),
            ("Together", ["grid",["***...."]], "The first three give 117/140. The observer can use a different rule."),
        ],
        78: [
            ("Two prizes", ["grid",["".join("*" if i in (5,9) else "." for i in range(16))]],
             "At 16 arrivals, ranks 5 and 9 minimize the optimal win probability."),
            ("Separation", ["bars",[b-a for n,a,b in data],[str(n) for n,a,b in data]],
             "A minimizing gap at each horizon. These four observations allow several possible growth rates."),
        ],
        79: [
            ("All times", ["bars",[x for _,x in profile],[str(t) for t,_ in profile]],
             "Widths read backward from time 30. The full list has more than one peak."),
            ("By parity", ["plot",[[x for t,x in profile if t%2 == b] for b in (0,1)],["Even times","Odd times"]],
             "Each line follows every second arrival. A flat peak is allowed."),
        ],
    }


if __name__ == "__main__":
    large = "--large" in sys.argv
    for n in range(2,18 if large else 12):
        extremes(n)
    assert [a for a in combinations(range(6),4) if solve(6,a)==688] == [
        (0,1,2,3), (1,2,3,4), (2,3,4,5)]
    assert direct(7,(0,1,2)) == Fraction(117,140)
    for n,a,b in [(16,5,9),(32,13,18),(64,27,34),(128,57,67)]:
        if n <= 32 or large:
            v,i,j = pair(n)
            assert (i,j) == (a,b)
            print("Hard pair", n, i, j, j-i)
    limit = 321 if large else 81
    for n in range(3,limit+1,2):
        _,profile = solve(n,[n//2],True)
        for parity in (0,1):
            assert unimodal([x for t,x in profile if t%2 == parity])
        if n == 31:
            assert [x for t,x in profile if x] == [2,3,4,3,2,3,2,3,2,1,2,1]
    print("Median widths checked through",limit)
