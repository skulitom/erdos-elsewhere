# Electricity across a carpet

**EE-299 · Fractal potential theory**

> **In the grid 0,…,3^r−1 on both axes, r ≥ 1, keep cells whose two coordinates never both have digit 1 in the same ternary place. Wire side neighbors with unit conductance. Hold the left column at zero volts and the right at one, with each other retained cell at the mean voltage of its neighbors. For all large r, do at least c·8^r horizontal edges have higher voltage on the left than on the right, for some fixed c > 0?**

## Eight exceptions

Put the resistor networks of [EE-186](slit-in-a-grid.md) on the [carpet of EE-261](largest-hole.md). At level four, the edge from $(24,32)$ to $(25,32)$ goes slightly downhill even though the whole right side is at one volt. Seven other edges share the reversal. At level six there are 2,972 such edges among 209,132 horizontal edges.

## Certifying signs

Scale the boundary voltages to $0$ and $10^{29}$. Round an approximate solution to integers, then compute every interior residual exactly. Let $L$ be the sum of absolute residuals, $N$ the number of free cells and $M$ the maximum absolute error. Summation by parts bounds the sum of squared edge errors by $ML$, because the error vanishes at the boundary.

Each free cell has a simple path to a fixed column using at most $N$ edges. Cauchy–Schwarz along a path from a worst cell gives $M^2\le NML$, hence $M\le NL$. The code counts directions only when **every** computed horizontal difference has absolute value greater than $2NL$.

Run the default experiment for a small pure Python case. For the full six levels use `--large` with NumPy and SciPy installed. They supply approximate corrections. The final check uses integer arithmetic.

## Further reading

[Convergence of resistances on generalized Sierpiński carpets](https://arxiv.org/abs/2402.01949) studies the large-scale behavior of resistance on related carpets. This question concerns the signs on individual edges.

[Lean statements and supporting proofs](../Crossroads/Backflow.lean) · [Reproduce the experiments](../experiments/crossroads.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
