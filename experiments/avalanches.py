"""Queue stabilization with an open boundary. Use --large through the fortieth spill."""
import argparse
from collections import deque


def settle(n, k, base=3):
    N = 2 * n + 1
    a = [base] * (N * N)
    u = [0] * (N * N)
    mid = N * N // 2
    if isinstance(k, int):
        a[mid] += k
    else:
        for (x, y), s in k.items():
            a[(x + n) * N + y + n] += s
    q = deque(i for i, x in enumerate(a) if x >= 4)
    while q:
        i = q.popleft()
        t, a[i] = divmod(a[i], 4)
        u[i] += t
        for j in [
            i - N if i >= N else -1,
            i + N if i + N < N * N else -1,
            i - 1 if i % N else -1,
            i + 1 if (i + 1) % N else -1,
        ]:
            if j >= 0:
                if a[j] < 4 <= a[j] + t:
                    q.append(j)
                a[j] += t
    return u, a


def rows(a):
    n = round(len(a) ** 0.5)
    return [a[i : i + n] for i in range(0, len(a), n)]


def series(n, limit, base=3):
    N = 2 * n + 1
    a = [base] * (N * N)
    u = [0] * (N * N)
    mid = N * N // 2
    for k in range(1, limit + 1):
        a[mid] += 1
        if a[mid] < 4:
            continue
        out = 0
        q = deque([mid])
        mass = 0
        h = 0
        while q:
            i = q.popleft()
            t, a[i] = divmod(a[i], 4)
            if i == mid:
                h += t
            mass += t
            u[i] += t
            for j in [
                i - N if i >= N else -1,
                i + N if i + N < N * N else -1,
                i - 1 if i % N else -1,
                i + 1 if (i + 1) % N else -1,
            ]:
                if j >= 0:
                    if a[j] < 4 <= a[j] + t:
                        q.append(j)
                    a[j] += t
                else:
                    out += t
        yield k, h, out, mass, u, a


def initial_spills(n, limit):
    out = []
    for k, h, o, m, u, a in series(n, 4 * limit**2 + 100):
        if o:
            out.append((k, o))
            if len(out) == limit:
                break
    assert len(out) == limit
    return out


def first_thin(n):
    N = 2 * n + 1
    old = [0] * (N * N)
    for k, h, o, m, u, a in series(n, 8 * (n + 1) ** 2, 2):
        if o:
            diff = [x - y for x, y in zip(u, old)]
            assert min(diff) >= 1 and sum(diff) == m
            assert all(
                diff[i] == 1 for i in range(N * N) if i // N in (0, N - 1) or i % N in (0, N - 1)
            )
            assert o == 4 * N
            return k, diff
        old = u.copy()
    raise ValueError("search range too short")


def arms(n):
    row = {(0, j): 1 for j in range(-n, n + 1)}
    cross = row | {(i, 0): 1 for i in range(-n, n + 1)}
    return settle(n, row)[0], settle(n, cross)[0]


def profile(u):
    return ["grid", ["".join(".*+-#"[round(4 * x / max(u))] for x in line) for line in rows(u)]]


def examples():
    z = initial_spills(8, 7)
    a, b = arms(4)
    k, v = first_thin(2)
    return {
        273: [
            (
                "Spills at radius eight",
                ["bars", [x[1] for x in z], list("1234567"), []],
                "The losses fall by eight each time. The labels count spills.",
            ),
            (
                "Same events, larger square",
                ["bars", [x[1] for x in initial_spills(10, 7)], list("1234567"), []],
                "Moving each edge out two steps adds sixteen to each loss.",
            ),
        ],
        274: [
            (
                "Spill times",
                ["bars", [x[0] for x in z], list("1234567"), []],
                "Addition 121 triggers spill seven.",
            ),
            (
                "Gaps",
                ["bars", [y[0] - x[0] for x, y in zip(z, z[1:])], list("234567"), []],
                "Spills five and six are forty additions apart. The next gap is shorter.",
            ),
        ],
        275: [
            (
                "Before the first spill",
                profile(settle(2, k - 1, 2)[0]),
                "All previous topplings together. The boundary is dark.",
            ),
            (
                "Just the last avalanche",
                profile(v),
                "All 25 sites topple. The boundary topples once. Lighter tones mark higher counts.",
            ),
        ],
        276: [
            (
                "One arm",
                ["bars", rows(a)[4], list(map(str, range(-4, 5))), [4]],
                "Topplings along the center row. The middle site topples five times.",
            ),
            (
                "Both arms",
                ["bars", rows(b)[4], list(map(str, range(-4, 5))), [4]],
                "Use the union of the two arms. The center count rises to nine.",
            ),
        ],
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--large", action="store_true")
    big = p.parse_args().large
    ts = []
    for n in [2, 4, 6, 8, 10, 12, 16, 20, 32, 64, 80] if big else [2, 4, 6, 8, 10, 12, 16]:
        data = initial_spills(n, n // 2)
        assert all(loss == 4 * (2 * n + 3 - 2 * j) for j, (_, loss) in enumerate(data, 1))
        times = [k for k, x in data]
        assert ts == times[: len(ts)]
        ts = times
        print("EE-273,274", n, len(ts), ts[-1], ts[-1] / len(ts) ** 2)
    assert initial_spills(8, 9)[-1] == (205, 68)
    if big:
        assert ts[-1] == 4865
    for n in range(1, 27 if big else 12):
        k, v = first_thin(n)
        print("EE-275", n, k, "topplings", sum(v))
    for n in range(1, 36 if big else 12):
        a, b = arms(n)
        assert a[len(a) // 2] == n + 1 and b[len(b) // 2] == 2 * n + 1
        if n == 4:
            assert sum(a) == 213 and sum(b) == 357
    print("EE-276 through", n)
