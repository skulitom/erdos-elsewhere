# How many ramps actually carry traffic?

**EE-380 · Lattice geometry**

> **Take n steps of ±1, equally many of each, starting at zero, with no three consecutive steps alike. Let K(n) be the largest possible number of interior corners of the least concave majorant through the walk, ignoring collinear contacts. Does K(n)³/n² tend to 9/(4π²) through even n?**

## What makes a ramp active?

With [every ramp open](ramp-variance.md), the fitted upper flows can fall only at corners. For `+-++-+--+-` the hull has slopes $1,1/3,0,-1/3,-1$. It therefore has four interior corners.

## Counting available slopes

A segment with $a$ up steps and $b$ down steps has slope $(a-b)/(a+b)$. For a mixed segment the walk must start below the chord and finish by rising to it, so it starts with a minus and ends with a plus. With no three identical steps, $a\le2b$ and $b\le2a$. Distinct slopes correspond to distinct reduced pairs. The horizontal direction and two pure directions affect only a bounded number of segments.

The allowed ratios $a/(a+b)$ fill the middle third of the unit interval. Counting primitive lattice points with $a+b\le H$ suggests about $H^2/\pi^2$ directions at a total horizontal cost near $2H^3/(3\pi^2)$. Eliminating $H$ gives the proposed constant. One must still realize enough slopes together in a balanced walk of the prescribed length.

## Further reading

[Distribution-free properties of isotonic regression](https://arxiv.org/abs/1812.04249) connects monotone fitting to hulls of random walks.

[Lean statements and supporting proofs](../Ramps/Corners.lean) · [Reproduce the experiments](../experiments/ramps.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
