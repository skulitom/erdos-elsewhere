# The cost of a common junction

**EE-566 · Asymptotic combinatorics**

> **On the complete bipartite graph with three left and n right vertices, shuffle all edges uniformly and accept edges that do not close cycles. Let A(n) be the probability some right vertex finishes with degree three. With L = (3√π/2)(1/√2 − 1/√3), is n A(n) − L√n strictly decreasing for n ≥ 1 with limit 7/24?**

## Follow one right vertex

Assign independent uniform priorities to edges. Suppose the second and third priorities at a chosen right vertex are $s<t$. For this vertex to connect all three left vertices, every other right vertex must avoid linking the first two before $s$, and avoid linking the third to either one before $t$. This has probability

$$1-2t^2+t^3-s^2(1-t).$$

The chosen pair of order statistics has density $6s$. Sum over the $n$ possible junctions and integrate out $s$ to get

$$A(n)=3\int_0^1\frac{(1-2t^2+t^3)^n-(1-3t^2+2t^3)^n}{1-t}\,dt.$$

The apparent singularity cancels. For example, $A(2)=1/2$ and $A(3)=59/168$.

## The next term

At $t=u/\sqrt n$ the leading profiles are $e^{-2u^2}$ and $e^{-3u^2}$. Integrating their difference gives the coefficient $L$ after including the factor three. The next formal term contributes $3(1/4-1/6+1/8-1/9)=7/24$. The challenge is to control the sign between successive sizes all the way down to one.

For an independent check, sum the individual probabilities from [EE-565](kruskal-junction.md) with the appropriate numbers of labelings.

## Further reading

[Models of random spanning trees](https://arxiv.org/abs/2407.20226) discusses the random edge-order model. Here the event pools a whole family of labeled trees.

[Lean statements and supporting proofs](../Kruskal/Correction.lean) · [Reproduce the experiments](../experiments/kruskal.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
