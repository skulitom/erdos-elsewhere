# A cubic threshold for branching

**EE-568 · Random graphs**

> **Shuffle all edges of the complete bipartite graph with m vertices on the left and m³ on the right. Read them in order, accepting an edge unless it creates a cycle. Does the number of right vertices of final degree at least three converge in distribution as m grows to a Poisson law of finite strictly positive mean?**

## Why a cube?

Give edges independent uniform priorities. At time $t/m^2$, a specified pair on the left expects about $t^2/m$ common right neighbors. The expected number of right vertices that have seen at least three edges is of order $m^3(m\cdot t/m^2)^3$, constant at fixed $t$. Only some of those edges actually merge components.

## A heuristic for the mean

Let $\rho(t)$ be the largest solution in $[0,1]$ of $p=1-\exp(-t^2p)$. Imagine that membership in the large component acts independently for finitely many sampled vertices and is nested over time. For three proposals with scaled second and third times $s<t$, put $a=\rho(s)$ and $b=\rho(t)$.

The first link fails in this picture with probability $a^2$. Conditional accounting for the second link subtracts another $b(2b-b^2-a^2)$ from the original mass. Integrating over the first arrival leaves a factor $s$. The suggested mean is

$$\int_0^\infty\int_0^t s\left[1-a^2-b(2b-b^2-a^2)\right]\,ds\,dt.$$

Numerical quadrature to time seven gives about $0.3784$. Justifying the approximation and showing that distinct rare junctions behave independently are separate issues.

## A simulation without a huge edge list

Draw edges with replacement. Their first occurrences give a uniform ordering and repetitions cannot change the forest. Stop when the left vertices are connected. After that, any unattached right vertex can join only as a leaf. At $m=96$ the sample mean was $0.38125$ over 800 trials.

## Further reading

[Models of random spanning trees](https://arxiv.org/abs/2407.20226) discusses spanning trees selected by random edge orders.

[Random graphs in Probability on Graphs](https://www.cambridge.org/core/books/abs/probability-on-graphs/random-graphs/DD4034AA8121B3467216F61DACC96D82) gives background on the emergence of a large connected component.

[Lean statements and supporting proofs](../Kruskal/Triples.lean) · [Reproduce the experiments](../experiments/kruskal.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
