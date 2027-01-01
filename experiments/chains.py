"""EE-072 to EE-075. Use --large for 52 full enumerations and 200 turn tests."""
import sys
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import gcd


def det(u, v):
    return u[0]*v[1] - u[1]*v[0]


def area(p):
    return sum(det(a, b) for a, b in combinations(p, 2))


def smooth(p):
    return all(det(u, v) == 1 for u, v in zip(((1,0),)+p, p+((0,1),)))


def routes(n, witness_only=False):
    directions = [(a,c-a) for c in range(2,2*n+1) for a in range(1,c) if gcd(a,c) == 1]
    costs = [0]
    for x,y in directions:
        costs.append(costs[-1]+x+y)

    def visit(i, x, y, k, chosen):
        if k == 0:
            if not x and not y:
                yield tuple(sorted(chosen, key=lambda v: Fraction(v[1],v[0])))
            return
        # The next k distinct directions cost at least costs[i+k] - costs[i].
        while i+k <= len(directions) and costs[i+k]-costs[i] <= x+y:
            a,b = directions[i]
            extra = x+y-(costs[i+k]-costs[i])
            limit = min((x-k+1)//a, (y-k+1)//b, 1+extra//(a+b))
            for d in range(1,limit+1):
                yield from visit(i+1, x-d*a, y-d*b, k-1, chosen+[(a*d,b*d)])
            i += 1

    for k in range(max(i for i,s in enumerate(costs) if s <= 2*n), 0, -1):
        found = False
        for p in visit(0,n,n,k,[]):
            found = True
            yield p
            if witness_only and smooth(p):
                return
        if found:
            return


def histogram(limit):
    """Independent dynamic program for first steps at every diagonal endpoint."""
    steps = sorted(((x,y) for x in range(1,limit+1) for y in range(1,limit+1)
                    if gcd(x,y) == 1), key=lambda p: Fraction(p[1],p[0]), reverse=True)
    best = {(0,0): (0,1)}
    starts = [Counter() for _ in range(limit+1)]
    for x,y in steps:
        for (a,b),(k,count) in list(best.items()):
            for r in range(1,min((limit-a)//x,(limit-b)//y)+1):
                u,v = a+r*x,b+r*y
                h,old = best.get((u,v),(-1,0))
                if k+1 >= h:
                    best[u,v] = k+1, count+(old if h == k+1 else 0)
                    if u == v:
                        if k+1 > h:
                            starts[u].clear()
                        starts[u][r*x,r*y] = count
    return starts


def components(paths, r):
    parent = list(range(len(paths)))
    seen = {}

    def root(i):
        while i != parent[i]:
            parent[i] = parent[parent[i]]
            i = parent[i]
        return i

    for i,p in enumerate(paths):
        for common in combinations(p, max(0,len(p)-r)):
            j = seen.setdefault(common,i)
            parent[root(i)] = root(j)
    return sorted(Counter(root(i) for i in range(len(paths))).values())


def diagram(p):
    points = [[0,0]]
    for a,b in p:
        x,y = points[-1]
        points.append([a+x,b+y])
    return ["graph", points, [[0,len(p),1]]+[[i,i+1,0] for i in range(len(p))]]


def examples():
    nine = list(routes(9))
    eleven = list(routes(11))
    return {
        72: [
            ("Unit turns", diagram(min(nine,key=area)), "Each neighboring pair of steps has determinant one."),
            ("Loose turn", diagram(max(nine,key=area)), "Also five steps, but the first two span a parallelogram of area two."),
        ],
        73: [
            ("Narrow", diagram(min(nine,key=area)), "The area between the path and the diagonal is eleven."),
            ("Wide", diagram(max(nine,key=area)), "The same step count can enclose twice the area."),
            ("At 34", ["bars",[421,805],["Min","Max"]], "These are doubled areas at the extremes of the 1,789 longest paths."),
        ],
        74: [
            ("Six", ["bars",[4,4,2,2,1,1],["2,1","3,1","3,2","4,1","4,3","4,2"]],
             "Counts by first step. Each of the two leaders has four of fourteen votes."),
            ("Twenty", ["bars",[5,22,18,6,1],["3,1","4,1","5,1","6,1","7,1"]],
             "The first step (4,1) is used by 22 of the 52 longest routes."),
        ],
        75: [
            ("Route one", diagram(eleven[0]), "The first of two longest routes to (11,11)."),
            ("Route two", diagram(eleven[1]), "Three vectors are kept, three are replaced."),
            ("At 84", ["graph",[[0,1],[1,1],[0,0],[1,0]],[[0,2,0],[1,3,0],[0,1,1],[2,3,1]],
                       ["A","B","C","D"]], "Teal edges cost two replacements. Gold edges cost three and connect the components."),
        ],
    }


if __name__ == "__main__":
    large = "--large" in sys.argv
    stop = 52 if large else 34
    counts = histogram(stop)
    misses, splits = [], []
    for n in range(1,stop+1):
        paths = list(routes(n))
        assert Counter(p[0] for p in paths) == counts[n]
        top = max(counts[n].values())
        lo,hi = min(map(area,paths)),max(map(area,paths))
        turns = sum(map(smooth,paths))
        if not turns:
            misses.append(n)
        assert 7*top >= 2*len(paths) and (hi-lo)**3 <= 8*n**5
        if len(components(paths,2)) > 1:
            splits.append(n)
            assert len(components(paths,3)) == 1
        if n in (6,9,16,21,34,49,52):
            print("Endpoint, steps, routes, unit turns, min/max, leading count",
                  n,len(paths[0]),len(paths),turns,lo,hi,top)
    assert splits == [11,16]
    assert counts[6] == {(2,1):4,(3,1):4,(3,2):2,(4,1):2,(4,3):1,(4,2):1}
    assert counts[20] == {(i,1):c for i,c in enumerate([5,22,18,6,1],3)}
    assert counts[34][6,1] == 619
    paths = list(routes(84))
    assert components(paths,2) == [2,2] and components(paths,3) == [4]
    print("At 84 the component sizes are [2,2] then [4]")
    if large:
        for n in range(stop+1,201):
            if not any(map(smooth,routes(n,witness_only=True))):
                misses.append(n)
    assert misses == [2,3,5,6,7,10,11,16]
    print("No unit-turn maximizer", misses)
