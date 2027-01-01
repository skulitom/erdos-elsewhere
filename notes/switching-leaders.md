# When the better circuit changes

**EE-131 · Real polynomials**

> **Two circuits each use n independent switches exactly once, joined by series and parallel gates. As their common closing probability p increases from zero to one, can their strict reliability ordering reverse at most C√n times for an absolute C?**

## A double reversal

Circuit $A$ puts two chains of lengths four and two in parallel. Circuit $B$ connects a single switch and two parallel groups of sizes three and two in series. Their responses are

$$ A(p)=p^4+p^2-p^6,\qquad B(p)=p(1-(1-p)^3)(1-(1-p)^2). $$

At $p=1/4$ and $3/4$ the first circuit wins. At $p=1/2$ the second wins. Factoring the difference gives

$$ A(p)-B(p)=p^2(1-p)(5p^2-5p+1). $$

The quadratic has exactly two roots in the open unit interval, so these are the only two reversals.

## Certifying a change

The formulation uses ordered samples with opposite signs at consecutive points. This counts strict reversals even when a curve has multiple roots. The experiment computes with integers after clearing denominators and also searches small circuits at a fixed grid. Missing a crossing between two grid points is possible, so these results give lower bounds.

Lean verifies the three comparisons and the equal size of the networks.

## Further reading

[The Synthesis and Analysis of Stochastic Switching Circuits](https://arxiv.org/abs/1209.0715) studies how to realize prescribed probabilities with independent switches.

[Lean statements and supporting proofs](../Gates/Crossings.lean) · [Reproduce the experiments](../experiments/gates.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
