# Can one junction beat every chain?

**EE-565 · Extremal spanning trees**

> **On the complete bipartite graph with three left vertices and n right vertices, shuffle all edges uniformly and accept each edge unless it closes a cycle. For n ≥ 4, does every individual labeled spanning tree with a right vertex of degree three have strictly greater probability than every individual tree without one?**

## Only two shapes of connection

Every right vertex needs one incident edge. That leaves two edges to spend. They either make a single degree-three vertex or two degree-two vertices. In the second case the links join the left vertices in a path. The remaining right vertices are leaves.

At size four the smallest probability in the first family is $47/18480$, with one leaf at each left vertex. The largest in the second family is $551/221760$, with both leaves at the middle vertex.

## Integrate only two times

Give each edge an independent uniform priority in $[0,1]$. Let $s<t$ be the times the left components merge. A specified leaf at either of the first two vertices contributes

$$p=\int_0^1(1-\max(x,s))(1-\max(x,t))\,dx.$$

A leaf at the last vertex contributes $q=p(t,t)$, treating $p$ as a function of both times. Here $x$ is the priority of the retained edge. Each unused edge must be later than every tree edge on its connecting path.

For a fixed first pair, a single junction has density $2s$. For two specified links in a fixed order, the first contributes $2s(1-t)$. On the second, either the central edge arrives last, contributing $t(1-t)$, or the outer edge does, contributing $\int_0^t(1-\max(x,s))\,dx$. Multiply the appropriate factors, integrate over $0<s<t<1$ and sum over orders. The program does this with integer polynomial coefficients and rational integrals.

An independent recurrence tries the next accepted edge of the prescribed tree. It divides by the number of **all** edges between current components. An edge outside the tree ends that branch in failure.

## Further reading

[Models of random spanning trees](https://arxiv.org/abs/2407.20226) studies biases in random greedy trees, including extremal probabilities on complete graphs.

[Lean statements and supporting proofs](../Kruskal/Types.lean) · [Reproduce the experiments](../experiments/kruskal.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
