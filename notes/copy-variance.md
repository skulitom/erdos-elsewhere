# A more predictable agreement time

**EE-558 · Interacting particle systems**

> **Start a ring of 4m sites with 2m zeros and 2m ones, m ≥ 1. At each step choose a uniform site and let it copy a uniform neighbor, independently of previous choices. Is the variance of the number of steps to agreement minimized by four alternating constant runs, each of length m?**

## A small distinction

The initial words `01010101` and `00110011` each have four ones. The first has variance about $2640.56$ in its agreement time. The second lowers that figure to $2636.68$. At sixteen sites the analogous comparison is $169412.28$ against $169024.10$.

## Two systems with the same matrix

Let $u(v)$ and $s(v)$ denote the first and second raw moments of the time to agreement. At a nonconstant word the first step consumes one unit, leaving a fresh time from the new word. With $P$ denoting the update operator,

$$u=1+Pu,\qquad s=1+2Pu+Ps=2u-1+Ps.$$

Use zero boundary data at the two constant words. The experiment solves these equations by fraction-free elimination, substitutes the exact solutions back into both systems, then compares $s-u^2$.

The proposed pattern begins with only four disagreeing edges. [EE-557](copy-excess.md) looks at a different objective for which distributing disagreement throughout the ring seems advantageous.

## Further reading

[Coalescing random walks and the voter model](https://www.stat.berkeley.edu/~aldous/RWG/Book_Ralph/Ch14.S3.html) gives the particle-system setting. The objective here is the dispersion of the agreement time for a deterministic start.

[Lean statements and supporting proofs](../Copying/Variance.lean) · [Reproduce the experiments](../experiments/copying.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
