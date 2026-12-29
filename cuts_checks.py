"""Numerical examples for EE-004 to EE-006. Run with Python 3.10+."""
from fractions import Fraction
from itertools import accumulate
from math import cos, fsum, isclose, sin, tau
from random import Random

from checks import cross, hull


def check_stick(bins=240):
    """Midpoint quadrature is exact on each linear piece for this pair."""
    assert bins % 40 == 0  # Include breakpoints 1/4, 2/5 and 7/16 in the mesh.
    a, b = Fraction(4, 3), Fraction(5, 2)

    def work(y):
        return 2*y - 1 if y > 1 else 0

    def drop(y, q):
        return work(y) - work(q*y) - work((1-q)*y)

    grid = [Fraction(2*i+1, 4*bins) for i in range(bins)]
    blind = sum(drop(a, q) for q in grid) / bins
    informed = sum(drop(b if q < Fraction(1, 4) else a, q) for q in grid) / bins
    charge = sum(max(0, 16*q-7) for q in grid) / bins
    assert blind == 1 and informed - blind == (b-a)/8
    assert charge == Fraction(1, 16)
    print(f"EE-004  For siblings {a} and {b}, {bins} equal bins of q give "
          f"saving {informed-blind} and mean cherry score {charge}.")


def area(p):
    """Unsigned area of a convex polygon in boundary order."""
    return abs(fsum(cross(p[0], p[i-1], p[i]) for i in range(2, len(p)))) / 2


def along(a, b, t):
    return (a[0] + t*(b[0]-a[0]), a[1] + t*(b[1]-a[1]))


def cut_mark(p, theta, target):
    """Slide a line of fixed normal direction until it cuts off target area."""
    nx, ny = cos(theta), sin(theta)
    dots = [nx*x + ny*y for x, y in p]
    lo, hi = min(dots), max(dots)
    for _ in range(44):
        level = (lo + hi) / 2
        clipped, hits = [], []
        for i, point in enumerate(p):
            a, b = dots[i-1], dots[i]
            if (a <= level) != (b <= level):
                hit = along(p[i-1], point, (level-a)/(b-a))
                clipped.append(hit)
                hits.append(hit)
            if b <= level:
                clipped.append(point)
        if area(clipped) < target:
            lo = level
        else:
            hi = level
    assert len(hits) == 2 and isclose(area(clipped), target, abs_tol=1e-11)
    return along(*hits, 0.5)


def hull_fraction(p, angles):
    """A finite sample gives a lower estimate for the full mark hull."""
    size = area(p)
    marks = [cut_mark(p, tau*i/angles, size/3) for i in range(angles)]
    # Also include both third cuts through every vertex. Sweep the opposite
    # endpoint around the boundary, adding the areas in a fan of triangles.
    for i, apex in enumerate(p):
        edges = p[i+1:] + p[:i]
        for target in (size/3, 2*size/3):
            for a, b in zip(edges, edges[1:]):
                wedge = cross(apex, a, b)/2
                if target <= wedge:
                    marks.append(along(apex, along(a, b, target/wedge), 0.5))
                    break
                target -= wedge
    return area(hull(marks)) / size


def check_sheet(seed=1729, samples=128, angles=64):
    triangle = [(0, 0), (3, 0), (1, 2)]
    reference = hull_fraction(triangle, angles)
    assert isclose(reference, 1/6, abs_tol=1e-11, rel_tol=0)
    rng = Random(seed)
    best = 0
    for _ in range(samples):
        while True:
            p = hull((rng.random(), rng.random()) for _ in range(rng.randint(5, 15)))
            if len(p) >= 4:
                break
        ratio = hull_fraction(p, angles)
        if ratio > best:
            best, winner = ratio, p
    print(f"EE-005  Triangle {reference:.10f}. Best of {samples} random polygons "
          f"with at least four vertices {best:.10f} (seed {seed}, {angles} "
          "normals plus vertex cuts).")
    if best > 1/6 + 1e-10:
        print("        Possible counterexample. Recheck at higher precision.", winner)


def discrepancy(weights, scale):
    """Evaluate all legal splits, keeping scaled weights integral."""
    n = len(weights)//2
    assert len(weights) == 2*n and min(weights) >= 0
    assert all(abs(x-y) <= scale for x, y in zip(weights, weights[1:]))
    f = list(accumulate(weights, initial=0))
    best = min(abs(2*(f[a]+f[n+b]-f[a+b])-f[-1])
               for a in range(n+1) for b in range(n+1))
    return Fraction(best, scale)


def check_ribbon():
    for n in range(3, 52, 2):
        m = n//2
        left = [2*i - 3*m - 1 for i in range(m+1)]
        middle = [2*(i//2) - m + 1 for i in range(2*m)]
        w = left + middle + [-v for v in reversed(left)]
        assert discrepancy([v-left[0] for v in w], 2) == m+1
    examples = {}
    for n in range(2, 101, 2):
        if n % 3 == 0:
            continue
        # The note's piecewise quadratic prefix function multiplied by 432.
        f = [216*t*t - 20*max(0, 3*t-n)**2 - max(0, 3*t-4*n)**2
             for t in range(2*n+1)]
        d = discrepancy([y-x for x, y in zip(f, f[1:])], 432)
        assert d >= Fraction(n-4, 18)
        if n in (10, 14, 100):
            examples[n] = str(d)
    print("EE-006  Odd examples hit the bound for n = 3, 5, ..., 51. "
          "Even examples checked through 100 excluding multiples of 3.")
    print("        Selected even n and their achieved minimum imbalance", examples)
    for n in range(8, 101, 10):
        # Integrate the three slopes and the short ramp in the 4/45 example.
        def prefix(t):
            u = max(0, 5*t - 2*n)
            return (3375*t*t - 99*u*u + 4*max(0, u-5*n)**2
                    + 6*(u*u - max(0, u-5)**2))
        weights = [prefix(t+1)-prefix(t) for t in range(2*n)]
        assert discrepancy(weights, 6750) >= Fraction(4*n, 45) - 1
    print("        The ramp construction passes for n = 8, 18, ..., 98.")


if __name__ == "__main__":
    check_stick()
    check_sheet()
    check_ribbon()
    print("The sampled cuts and polygon areas use floating point. "
          "These examples do not settle the questions.")
