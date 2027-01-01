# How far can an average travel?

**EE-147 · Extremal dynamics**

> **Start with unit mass at site zero of the nonnegative integers. One move replaces the masses on neighboring sites by their average. Let M(t) be the greatest center of mass ∑ j xⱼ attainable after t moves. Does M(t)³/t converge to a finite strictly positive constant?**

## An upper bound that ignores the tallest piles

The profile stays nonincreasing. Updating edge $j$ shifts $\delta=(x_j-x_{j+1})/2$ units right and decreases squared energy by $2\delta^2$. The total flow through each fixed edge is at most one, since nothing moves left. The first $L$ edges therefore contribute at most $L$ to the center.

Beyond them all masses are at most $b=1/L$. Use the convex function that equals $z^2$ up to $b$ and equals its tangent $2bz-b^2$ above $b$. The sum over the profile is initially at most $2b$ and never increases under averaging. Each move beyond the first $L$ edges still costs $2\delta^2$. Cauchy–Schwarz bounds their total flow by $\sqrt{t/L}$.

## A matching scale

If the current center is $\mu$, the first $\lceil2(\mu+1)\rceil$ sites contain at least half the mass. Thus $x_0\ge1/(6(\mu+1))$. Within $\lceil12(\mu+1)\rceil$ steps the profile must drop to at most $x_0/2$, since its total is one. Some adjacent drop is therefore at least a constant times $(\mu+1)^{-2}$. Taking a largest drop increases $(\mu+1)^3$ by at least a fixed positive amount.

The script represents masses after $t$ steps by integer numerators over $2^t$. Lean uses a two-sided approximation to the optimum, expressed using all schedules and a near-attaining schedule.

## Further reading

[Concentration and central limit theorem for the averaging process on ℤᵈ](https://arxiv.org/abs/2404.02351) studies random nearest-neighbor averaging. Here the sequence of edges is a choice.

[Lean statements and supporting proofs](../Sweeps/Drift.lean) · [Reproduce the experiments](../experiments/sweeps.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
