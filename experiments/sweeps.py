"""Adjacent averaging, EE-145 to EE-148. Spectral estimates and exact finite profiles."""
from itertools import product
from math import cos, pi, sqrt


def plans(n):
    for bits in product((0, 1), repeat=n - 2):
        L = [0]
        for j, b in enumerate(bits, 1):
            if b:
                L.append(j)
            else:
                L.insert(0, j)
        yield bits, tuple(L)


def matrix(n, p):
    M = [[float(i == j) - 1 / n for i in range(n)] for j in range(n)]
    for i in p:
        M[i] = M[i + 1] = [(x + y) / 2 for x, y in zip(M[i], M[i + 1])]
    return M


def multiply(A, B):
    cols = list(zip(*B))
    return [[sum(x * y for x, y in zip(row, col)) for col in cols] for row in A]


def power(A):
    # For these nonnegative averaging kernels, a linear ramp is a useful
    # starting vector. This remains a numerical estimate, not an eigenvalue proof.
    n = len(A)
    v = list(range(n))
    G = multiply(list(zip(*A)), A)
    for _ in range(65):
        w = [sum(x * y for x, y in zip(row, v)) for row in G]
        length = sqrt(sum(y * y for y in w))
        if length == 0:
            return 0
        v = [x / length for x in w]
    return length


def several(n):
    P = [matrix(n, w) for bits, w in plans(n)]
    return min(power(multiply(A, B)) for A in P for B in P)


def options(T, greedy=False):
    X = {(1,) + (0,) * (T + 1): ()}
    for t in range(T):
        Y = {}
        for w, p in X.items():
            drops = [a - b for a, b in zip(w, w[1:])]
            need = max(drops) if greedy else 1
            for i, d in enumerate(drops):
                if d >= need:
                    u = [2 * v for v in w]
                    u[i] = u[i + 1] = w[i] + w[i + 1]
                    Y[tuple(u)] = p + (i,)
        X = Y
        yield max((sum(i * v for i, v in enumerate(w)), p, w) for w, p in X.items())


def simulate(w):
    v = [1.0] + [0.0] * (len(w) + 1)
    result = []
    for i in w:
        v[i] = v[i + 1] = (v[i] + v[i + 1]) / 2
        result.append(sum(j * x for j, x in enumerate(v)))
    return result


best_path = (0, 1, 2, 3, 0, 1, 2, 3, 4, 1, 0, 1, 2, 3)
greedy_path = (0, 1, 2, 0, 1, 3, 2, 0, 1, 3, 2, 4, 3, 0)


def examples():
    def action(w):
        v = [1, 1, -1, -1]
        for i in w:
            v[i] = v[i + 1] = (v[i] + v[i + 1]) / 2
        return ["bars", v, list("0123")]

    a, b = simulate(best_path), simulate(greedy_path)
    return {
        145: [
            (
                "Outside first",
                action([0, 2, 1]),
                "The input 1, 1, −1, −1 keeps half its squared energy after the outer edges and then the middle.",
            ),
            (
                "Left to right",
                action([0, 1, 2]),
                "Going straight through the same input leaves three eighths of the initial energy.",
            ),
        ],
        146: [
            (
                "Slow vector",
                ["bars", [1, 0, -0.5, -0.5], list("0123")],
                "The straight sweep halves every entry of this four-site vector.",
            ),
            (
                "Two sweeps",
                [
                    "plot",
                    [
                        [round(several(n), 3) for n in range(4, 8)],
                        [round(cos(pi / n) ** 8, 3) for n in range(4, 8)],
                    ],
                    ["Best estimate", "Proposed floor"],
                ],
                "The two-round comparison on paths of four through seven sites. The worst input is chosen after both orders.",
            ),
        ],
        147: [
            (
                "Farthest center",
                [
                    "plot",
                    [[round(t[0] / 2**i, 3) for i, t in enumerate(options(11), 1)]],
                    ["Optimal center"],
                ],
                "Maximum center of mass at each of the first eleven horizons. The optimizing path can change with the deadline.",
            ),
            (
                "Scaled center",
                [
                    "plot",
                    [[round((t[0] / 2**i) ** 3 / i, 3) for i, t in enumerate(options(11), 1)]],
                    ["Cube divided by moves"],
                ],
                "This is the proposed convergent quantity. Early behavior alone cannot decide its limit.",
            ),
        ],
        148: [
            (
                "After three moves",
                ["bars", [0.5, 0.25, 0.125, 0.125, 0], list("01234")],
                "Edge zero offers the greatest gain. Edge three advances the leading edge of the mass.",
            ),
            (
                "Two plans",
                [
                    "plot",
                    [[round(z, 3) for z in w] for w in (a, b)],
                    ["Best at 14", "Best greedy at 14"],
                ],
                "The unrestricted plan trails at move four. Its final advantage is 80 units of 1/16384.",
            ),
            (
                "Difference",
                [
                    "bars",
                    [round((x - y) * 16384) for x, y in zip(a, b)],
                    list(map(str, range(1, 15))),
                    [13],
                ],
                "Center of the first plan minus the second, in units of 1/16384. The final bar is positive.",
            ),
        ],
    }


if __name__ == "__main__":
    for n in range(3, 12):
        P = [power(matrix(n, w)) for bits, w in plans(n)]
        print("EE-145, n, minimum, straight", n, min(P), P[0])
        assert abs(min(P) - P[0]) < 1e-7
        if n == 4:
            assert abs(min(P) - (9 + sqrt(17)) / 32) < 1e-7
        if n <= 8:
            q = several(n)
            assert q + 1e-8 >= cos(pi / n) ** 8
            print("EE-146, n, two sweeps, floor", n, q, cos(pi / n) ** 8)
    for t, (x, y) in enumerate(zip(options(14), options(14, True)), 1):
        print("EE-147/148", t, x[0], y[0])
        assert (x[0] == y[0]) == (t <= 13)
    assert x[0] == 27664 and y[0] == 27584
    assert simulate(best_path)[-1] == x[0] / 16384 and simulate(greedy_path)[-1] == y[0] / 16384
    v = [1.0] + [0] * 15
    for i in greedy_path:
        assert v[i] - v[i + 1] == max(a - b for a, b in zip(v, v[1:]))
        v[i] = v[i + 1] = (v[i] + v[i + 1]) / 2
