# The busiest mile

**EE-154 · Extremal graph theory**

> **Forward links on n ordered stops allow every earlier stop to reach every later one in at most two links. Must some gap between consecutive stops be crossed by at least (1/2 + ε)n links for an absolute ε > 0 and all sufficiently large n?**

## A local dichotomy

Number the stops $0,\ldots,n-1$. Install a link $i\to j$ only for $i<j$. Every adjacent pair needs its own link, since no stop lies strictly between them. For a more distant pair, one stop between them can serve as the transfer.

Cut just before stop $k$. Suppose one left stop has no departing link crossing the cut, and one right stop has no arriving link crossing it. These two stops cannot be connected in two links. Hence at least $\min(k,n-k)$ links must cross. Lean proves the dichotomy directly.

## The peak of the median plan

On $2^d-1$ stops install links from all stops before the median to the median and from there to all later stops. Repeat on each side, omitting the median itself.

Group two successive levels. Let $N=2^d$, and by reflection consider a cut with $k\le N/2-1$ stops to the left. The median contributes $k$ links. The left subproblem contributes at most $\min(k,N/2-1-k)$ at its first level. The two contributions together are at most $N/2$. The remaining active subproblem has parameter $N/4$. Even a cut next to a median respects this estimate.

Summing the resulting geometric series gives an upper bound of $2N/3$. The central cut alone does not decide whether loads strictly above half are inevitable somewhere else.

## Further reading

[Transitive-Closure Spanners](https://arxiv.org/abs/0808.1787) studies directed graphs that preserve reachability using short paths.

[Lean statements and supporting proofs](../Express/Congestion.lean) · [Reproduce the experiments](../experiments/express.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
