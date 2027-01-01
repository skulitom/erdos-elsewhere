"""Exact integer comparisons on Bernstein coefficients and rational grids."""
from itertools import product
from math import comb, factorial


def bases(n, d):
    return [[comb(n, i)*j**i*(d-j)**(n-i) for j in range(d+1)] for i in range(n+1)]


def samples(word, d=48):
    rows = bases(len(word)-1, d)
    return [sum(x for x, bit in zip(col, word) if bit == "1") for col in zip(*rows)]


def trace(word):
    return [x/48**(len(word)-1) for x in samples(word)]


def swings(nums, den):
    # Greedily take the first sample reaching each successive threshold.
    k = 0
    for x in nums:
        if (4*x >= 3*den if k % 2 == 0 else 4*x <= den):
            k += 1
    return k


def grid(n, d=48):
    b = bases(n, d)
    total = d**n
    target = [j*d**(n-1) for j in range(d+1)]
    p = [0]*(d+1)
    best, wave = total, 0
    # For imitation the first bit must be zero for error below one.
    # For swings it is zero after complementing and possibly starting at zero.
    for t in range(1 << n):
        if t:
            i = (t & -t).bit_length()
            if (t ^ (t >> 1)) & (1 << (i-1)):
                p = [x+y for x, y in zip(p, b[i])]
            else:
                p = [x-y for x, y in zip(p, b[i])]
        best = min(best, max(abs(x-y) for x, y in zip(p, target)))
        wave = max(wave, swings(p, total))
    return best, wave


def check_convex(n):
    # End derivatives exclude indices 1 and n-1. Test all remaining words.
    probes = list(zip(*bases(n-2, 50)))[1:-1]
    for inside in product([0, 1], repeat=n-3):
        if not any(inside):
            continue
        w = (0, 0)+inside+(0, 1)
        d2 = [w[j]-2*w[j+1]+w[j+2] for j in range(n-1)]
        assert any(sum(v*b for v, b in zip(d2, row)) < 0 for row in probes), (n, w)


def weights(n):
    return [[comb(n, i)*comb(n, j)*factorial(i+j)*factorial(2*n-i-j)
             for j in range(n+1)] for i in range(n+1)]


def form(matrix, signs):
    return sum(a*b*w for a, row in zip(signs, matrix) for b, w in zip(signs, row))


def check_energy(n):
    matrix = weights(n)
    v = [1]*(n+1)
    mv = list(map(sum, matrix))
    q = best = sum(mv)
    for t in range(1, 1 << n):
        i = (t & -t).bit_length()-1
        q -= 4*v[i]*(mv[i]-matrix[i][i]*v[i])
        v[i] *= -1
        for j in range(n+1):
            mv[j] += 2*v[i]*matrix[i][j]
        if n <= 8:
            assert q == form(matrix, v)
        best = min(best, q)
    assert best == factorial(2*n) == form(matrix, [(-1)**i for i in range(n+1)])


def examples():
    axis = [j/48 for j in range(49)]
    return {
        48: [(f"{len(w)-1} tosses", ["plot", [trace(w), axis], ["Acceptance", "Bias"]],
              f"The bits {w} select head counts starting at zero. Maximum sampled error is "
              f"{max(abs(x-y) for x, y in zip(trace(w), axis)):.4f}.")
             for w in ["001", "0011", "001011", "000100110111"]],
        49: [(title, ["plot", [trace(w), axis], ["Acceptance", "Bias"]], caption)
             for title, w, caption in [
                 ("Only four", "00001", "The curve x⁴ is convex and lies below the diagonal."),
                 ("Two or four", "00101", "The middle value is 112/256. The average at one quarter and three quarters is only 95/256.")]],
        50: [(f"{len(w)-1} tosses", ["plot", [trace(w), [0.25]*49, [0.75]*49],
              ["Acceptance", "Lower", "Upper"]], f"The bits {w} give {swings(samples(w), 48**(len(w)-1))} full swings on the grid.")
             for w in ["0110", "01110001", "011100001110"]],
        51: [(title, ["plot", [trace(w), [0.5]*49], ["Acceptance", "Fair coin"]],
              f"The integrated squared error is {form(weights(6), [2*int(i)-1 for i in w])/(4*factorial(13)):.5f}.")
             for title, w in [("Strict majority", "0000111"), ("Odd count", "0101010"), ("Pairs", "0011001")]]
    }


if __name__ == "__main__":
    for n, expected in enumerate([1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 4], 1):
        bound, k = grid(n)
        assert expected == k
        if n == 2:
            assert 4*bound == 48**n
        print("EE-048 and EE-050", n, "grid error", round(bound/48**n, 6), "swings", k)
    for n in range(3, 21):
        check_convex(n)
    print("EE-049 excluded all nontrivial candidates through 20")
    for n in range(1, 19):
        check_energy(n)
    print("EE-051 parity attains the minimum through 18")
