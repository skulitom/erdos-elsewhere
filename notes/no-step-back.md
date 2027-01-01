# No step back

**EE-228 · Nonbacktracking bridges**

> **Uniformly choose a word with n copies of E, W, N, S each, forbidding opposite consecutive steps even across the end. For its signed area A, add x on upward steps and subtract x on downward steps. Is 4n² < 3 E[A²] ≤ 4n²+n/2 for every n ≥ 2?**

## Remember one more step

Use the [same area convention](area-on-a-grid.md) and delete any word containing EW, WE, NS or SN, including across the end. The walk can still visit itself and can wind several times.

A quarter of the legal words begin with E. Rotating the entire plane by a right angle preserves the signed area and permutes the four possible first steps. Fix E, remember the preceding direction and reject a last W. In the Lean recursion the horizontal coordinate is the number of west steps remaining minus the number of east steps remaining.

## The first overshoot

For $n=2$ the full counts are

| Area | −4 | −3 | −2 | −1 | 0 | 1 | 2 | 3 | 4 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Count | 8 | 32 | 20 | 0 | 64 | 0 | 20 | 32 | 8 |

Counting all first directions gives $3\mathbb E[A^2]=372/23$, strictly between 16 and 17. Without the ban the [eight-step counts](area-on-a-grid.md) give $3\mathbb E[A^2]=4$. An exact factor four already fails here.

For longer walks the experiment checks both inequalities using integer sums. No claim about a limiting distribution is needed.

## Further reading

[From lattice quantum electrodynamics to the distribution of the algebraic areas enclosed by random walks](https://arxiv.org/abs/1504.00314) studies moments of algebraic area.

[Lean statements and supporting proofs](../Footprints/Drift.lean) · [Reproduce the experiments](../experiments/footprints.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
