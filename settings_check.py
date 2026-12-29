"""EE-007. Exact rational enclosures for one infinite four-setting schedule.

Each dimension is stored by an upper bound. Rounding a dimension up also
rounds both child dimensions up, provided we use separate upper bounds for
the two fractions. The sorting rule uses the enclosures, so a close call
never requires comparing two algebraic numbers.
"""
from fractions import Fraction as Q

WORD = "ABCBBCBCBCCCCCCCBBBBBBBCBBBBBBBCCC"
LO = Q("0.693911112491360")
HI = Q("0.693911112491361")


def budget(x):
    return 3 * (1 + (1 - x) ** 2)


def second(x):
    return Q(1, 2) + budget(x) / 40


def residual(x):
    return 4 * (x*x + second(x)**2) - budget(x)


def diagonal(tile):
    a, b = tile
    return a*a + b*b


def initial_phase():
    assert residual(LO) < 0 < residual(HI)
    assert Q("3.281071") < budget(HI) < budget(LO) < Q("3.281072")
    # B decreases with A in the isolating interval.
    parts = {"A": (HI, 1-LO), "B": (second(LO), 1-second(HI)),
             "C": (Q(13, 25), Q(12, 25))}
    tiles = [(Q(1), Q(1))]
    # At 3, 4 and 5 pieces use the exact identity from the note for
    # the single critical tile. All other tiles have positive slack.
    critical = {3: (Q(1), 1-LO), 4: (HI, second(LO)), 5: (HI, 1-second(HI))}
    worst_other = Q(0)
    for n, letter in enumerate(WORD, start=1):
        order = sorted(tiles, key=diagonal, reverse=True)
        if n in critical:
            assert order[0] == critical[n]
        for t in order[int(n in critical):]:
            worst_other = max(worst_other, n * diagonal(t))
        a, b = order[0]
        tiles.remove((a, b))
        for fraction in parts[letter]:
            tiles.append(tuple(sorted((fraction*a, b), reverse=True)))
    assert worst_other < Q("3.28")
    return tiles, worst_other


def repeat_phase(tiles):
    # For each parent cut the longer stored side first. Bisect the
    # perpendicular side of each child next, yielding four scaled copies.
    events = []
    for a, b in tiles:
        d = diagonal((a, b))
        h = diagonal((a/2, b))
        events.extend([d, h, h])
    events.sort(reverse=True)
    terminal = events[0]/4
    # At repetition j each event stands for 4**j identical cuts.
    # The count grows by that factor and squared diameters shrink by it.
    return max((len(tiles) + i) * max(d, terminal)
               for i, d in enumerate(events, start=1))


if __name__ == "__main__":
    tiles, initial = initial_phase()
    repeat = repeat_phase(tiles)
    assert len(tiles) == 35 and repeat < Q("3.274")
    print("EE-007  Rational enclosures verified for the initial cuts and repeat cycle.")
    print(f"        Initial noncritical bound {float(initial):.9f}, "
          f"repeat bound {float(repeat):.9f} (rounded).")
