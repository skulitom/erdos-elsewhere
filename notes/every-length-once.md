# Every length once

**EE-037 · Circular arrangements**

> **Let n ≥ 4 be 0 or 1 modulo 4. Pair 2n equally spaced points on a circle so that the shorter arc lengths, in unit gaps, are 1 through n exactly once. Is there an absolute constant C such that one can always get at least n(n−1)/4 − Cn crossing pairs of chords?**

## Why these two residue classes?

There are $n$ even and $n$ odd positions. Every odd span uses one of each. The remaining $\lfloor n/2\rfloor$ positions of each parity have to pair among themselves, so $\lfloor n/2\rfloor$ must be even.

## A measure of waste

For every chord choose its short open arc, breaking the diameter tie arbitrarily. Let $T$ count incidences of a chord lying wholly inside another's chosen arc, meaning both endpoints lie there. Let $E$ be the number of crossing pairs. The $d-1$ positions in an arc of span $d$ account for one endpoint per crossing and two per whole chord inside. Summing gives

$$ 2E+2T = \sum_{d=1}^n(d-1)=\frac{n(n-1)}2. $$

The unit chord lies on one side of the diameter. Both sides have the same number of points and send the same number across, so both contain at least one whole chord. Thus $T\ge 1$ whichever tie we choose. The question asks if $T=O(n)$ is achievable.

## Small circles

| $n$ | Maximum $E$ | Minimum $T$ |
| --- | --- | --- |
| 4 | 2 | 1 |
| 5 | 4 | 1 |
| 8 | 12 | 2 |
| 9 | 15 | 3 |
| 12 | 28 | 5 |

At twelve, one arrangement in decreasing order of span is

`0–12, 2–13, 4–14, 6–15, 7–23, 11–18, 10–16, 3–8, 5–9, 1–22, 17–19, 20–21`.

The script fixes the diameter by rotation and adds short arcs in decreasing order. Once the current waste reaches a known best complete value, further choices cannot improve it. Each newly inserted chord can only be contained by earlier ones, since any arc containing two endpoints must exceed their shorter distance.

## Formal scope

Lean counts crossings in both orders. The factor two in the target turns this into $4E$, keeping all arithmetic integral. The supporting results check the spectrum and two different crossing totals at $n=5$.

## Further reading

[A survey of Skolem-type sequences and Rosa’s use of them](https://doi.org/10.2478/s12175-008-0110-3) describes the classical linear distance problem. A Skolem sequence supplies a circular placement because none of its distances exceeds n.

[Lean statements and supporting proofs](../Chords/Spectrum.lean) · [Reproduce the experiments](../experiments/chords.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
