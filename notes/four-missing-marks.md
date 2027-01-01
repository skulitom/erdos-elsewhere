# Four missing marks

**EE-105 · Inverse problems**

> **Start with the integer marks 0 through N and erase exactly four interior marks. Record the distance between each pair of surviving marks, with repetitions and without labels. For N ≥ 12, can two such rulers that are neither identical nor reflections have the same record if and only if N is divisible by three?**

## At length twelve

Erase $1,4,6,10$, or erase $1,5,8,10$. These leave two different sets of nine marks with the same 36 distances. Reflection sends the first four holes to $2,6,8,11$, so it does not explain the coincidence.

## The two missing corrections

Let $H$ be the holes. The number of occurrences of distance $d>0$ left on the ruler is

$$ N+1-d-\#\{x\in H:x\ge d\}-\#\{x\in H:N-x\ge d\}+r_H(d), $$

where $r_H(d)$ counts pairs of holes at distance $d$. A pair of holes would otherwise be removed twice.

Take $N=3m$ with $m\ge4$, and erase

$$ H=\{1,m,m+2,2m+2\},\qquad J=\{1,m+1,2m,2m+2\}. $$

The lists of distances from holes to the two ends agree after removing $m+2,2m-2$ from the first and $m+1,2m-1$ from the second. Thus the two subtracted counts together, for $H$ minus those for $J$, differ by $+1$ at $m+2$ and $-1$ at $2m-1$. The internal pair lists have exactly that same difference. The corrections cancel. Both hole sets start at 1, while the reflected first set starts at $m-2>1$.

The experiment groups hole sets by the first differences of their corrections. The correction at $d=N$ is zero, so the differences determine it. This takes just a few counter updates per choice of holes.

## Further reading

[Reconstructing Sets From Interpoint Distances](https://dodona.be/exercises/1441444585/media/Lemke2003.pdf) describes the reconstruction problem for points on a line and on a circle.

[Lean statements and supporting proofs](../Echoes/Holes.lean) · [Reproduce the experiments](../experiments/echoes.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
