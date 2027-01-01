# Balancing the axes

**EE-227 · Small-ball probability**

> **Shuffle h east, h west, v north and v south unit steps uniformly. The signed area adds x on upward steps and subtracts x on downward steps. For positive h and v ≥ h+2, does replacing (h,v) by (h+1,v−1) strictly decrease the probability of area zero?**

## Keep the length fixed

In [EE-225](area-on-a-grid.md) both axes have the same number of steps. Now transfer a pair of steps from one axis to the other while keeping the total length $2(h+v)$ fixed. There are $(2h+2v)!/(h!^2v!^2)$ words. The numerator of this multinomial count stays fixed, so Lean compares the counts of zero-area words multiplied by $h!^2v!^2$.

## One horizontal pair

Rotate a word so that its unique east step comes first. The west step falls uniformly in one of $2v+1$ slots among a uniform bridge of $v$ north and $v$ south steps. The area is the vertical displacement before that slot. To get zero, cut the bridge into two bridges, giving probability

$$\frac{\sum_{j=0}^v\binom{2j}{j}\binom{2v-2j}{v-j}}{(2v+1)\binom{2v}{v}}
=\frac{4^v}{(2v+1)\binom{2v}{v}}.$$

The identity follows by squaring the power series for $(1-4x)^{-1/2}$. With more horizontal pairs the width is no longer a single on-off interval.

At length eight, the **count** rises from 512 to 992 on balancing the axes. It is the probability that falls.

## Further reading

[From lattice quantum electrodynamics to the distribution of the algebraic areas enclosed by random walks](https://arxiv.org/abs/1504.00314) studies moments of algebraic area.

[Lean statements and supporting proofs](../Footprints/Zero.lean) · [Reproduce the experiments](../experiments/footprints.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
