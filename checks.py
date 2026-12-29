"""Small reproducible checks for Erdős Elsewhere. Run with Python 3.10+."""

from bisect import bisect_right
from fractions import Fraction
from itertools import accumulate
from math import dist, fsum, isclose, sqrt
from random import Random


def check_bins():
    for k in range(2, 21):
        n = k * k
        # Two specified labels draw slots without replacement. The first
        # factor is the probability that neither requested bin was omitted.
        same = Fraction(k, k + 1) * Fraction(k, n) * Fraction(k - 1, n - 1)
        different = Fraction(k - 1, k + 1) * Fraction(k, n) * Fraction(k, n - 1)
        assert same == different == Fraction(1, (k + 1) ** 2)
    print("EE-001  Exact bin probabilities agree for k = 2 through 20.")


def cross(a, b, c):
    return (b[0] - a[0]) * (c[1] - a[1]) - (b[1] - a[1]) * (c[0] - a[0])


def hull(points):
    """Convex hull in counterclockwise order, omitting collinear interiors."""
    def chain(ordered):
        result = []
        for p in ordered:
            while len(result) >= 2 and cross(result[-2], result[-1], p) <= 0:
                result.pop()
            result.append(p)
        return result

    points = sorted(set(points))
    if len(points) <= 2:
        return points
    return chain(points)[:-1] + chain(reversed(points))[:-1]


def midpoint_area(polygon):
    """Midpoint hull area after scaling the track to unit perimeter."""
    track = polygon + polygon + [polygon[0]]
    lengths = [dist(a, b) for a, b in zip(polygon, track[1:])]
    offsets = list(accumulate(lengths + lengths, initial=0.0))
    perimeter = offsets[len(polygon)]
    # The midpoint travels linearly between vertex visits. Exchanging the
    # walkers leaves it unchanged, so each vertex need only be visited once.
    events = []
    for i, p in enumerate(polygon):
        s = offsets[i] + perimeter / 2
        j = bisect_right(offsets, s) - 1
        a, b = track[j], track[j + 1]
        t = (s - offsets[j]) / (offsets[j + 1] - offsets[j])
        q = tuple(x + t * (y - x) for x, y in zip(a, b))
        events.append(tuple((x + y) / 2 for x, y in zip(p, q)))
    h = hull(events)
    twice_area = fsum(cross(h[0], h[i - 1], h[i]) for i in range(2, len(h)))
    return twice_area / (2 * perimeter ** 2)


def check_walkers(seed=1729, samples=10_000):
    triangle = [(0, 0), (1, 0), (0.5, sqrt(3) / 2)]
    symmetric = [(-2, 0), (-1, -1), (1, -1), (2, 0), (1, 1), (-1, 1)]
    target = sqrt(3) / 576
    assert isclose(midpoint_area(triangle), target, abs_tol=1e-14)
    assert isclose(midpoint_area(symmetric), 0, abs_tol=1e-14)
    print(f"EE-002  Equilateral triangle {target:.12f}, symmetric hexagon 0.")

    rng = Random(seed)
    best = -1.0
    for _ in range(samples):
        polygon = hull((rng.random(), rng.random()) for _ in range(rng.randint(3, 20)))
        area = midpoint_area(polygon)
        if area > best:
            best, winner = area, polygon
    print(f"        Best of {samples:,} random hulls (seed {seed}) {best:.12f}.")
    if best > target + 1e-12:
        print("        Possible counterexample. Recheck these vertices at higher precision.")
        print(winner)


def witness(t):
    b, d = 19 / 250, sqrt(63) / 500
    r = 3 * b / 2
    x = min(t, abs(t - 0.5), 1 - t)
    tent = max(0, d - abs(x - r))
    u = b / 2 - max(0, x - r) - tent
    v = min(x, r) - tent
    return u + v if t < 0.5 else u - v


def check_witness(n=100_000):
    assert n % 4 == 0
    values = [witness(i / n) for i in range(n)]
    mean = fsum(values) / n
    slope = max(abs(v - values[i - 1]) * n for i, v in enumerate(values))

    def score(i):
        one = values[i]
        two = one + values[(i + n // 2) % n]
        four = two + values[(i + n // 4) % n] + values[(i + 3 * n // 4) % n]
        return max(abs(one), abs(two), abs(four))

    minimum = min(score(i) for i in range(n))
    print(f"EE-003  Grid of {n:,} points. Mean {mean:.3g}, maximum absolute slope "
          f"{slope:.8f}, minimum score {minimum:.8f}.")
    assert abs(mean) < 1e-8
    assert slope <= 1 + 1e-8
    assert isclose(minimum, 19 / 250, abs_tol=1e-8)


if __name__ == "__main__":
    check_bins()
    check_walkers()
    check_witness()
    print("The polygon search and grid checks use floating point and give finite evidence only.")
