# One spare handle

**EE-520 · Topology of square-tiled surfaces**

> **Glue n ≥ 1 squares in a horizontal ring and glue top i to bottom v(i) by translations for a permutation v of 0,…,n−1. One move exchanges the two destinations at neighboring top edges, including across the join. Can every gluing of genus g reach a torus without visiting genus greater than g+1? Equivalently, if c counts cycles of v(i) ↦ v(i−1)+1 modulo n, the genus is 1+(n−c)/2.**

## Read the corners

Write $h(i)=i+1$ modulo $n$. Following a corner around its identifications gives the cycles of $hvh^{-1}v^{-1}$. On input $v(i)$ it returns $v(i-1)+1$. There are $n$ faces, $2n$ edge classes and $c$ vertices, so the Euler characteristic is $c-n$. The torus case means $v$ commutes with the horizontal shift, hence $v$ itself is a rotation.

## A forced climb

The permutation $015342$ gives corner cycles $(0\,3),(1),(2\,5),(4)$. Four cycles give genus two. Every one of its six possible moves leaves two corner cycles, giving genus three. Nevertheless these moves suffice, with neighboring positions numbered from zero,

$$2,\ 3,\ 4,\ 3,\ 2.$$

They put every top edge straight over its destination. The Lean checks follow the entire route.

Subtracting a constant from the outputs preserves the number of corner cycles and commutes with the moves. Thus the experiment keeps just the states with $v(0)=0$. Starting at the straight gluing, visit states in increasing order of the least peak genus needed to reach them. Each newly reached state's cost is the larger of its own genus and its predecessor's cost. Since moves are reversible this also solves the return problem.

## Further reading

[On the monodromy and spin parity of single-cylinder origamis in the minimal stratum](https://arxiv.org/abs/2502.09498) uses the commutator of horizontal and vertical permutations to describe the singularities of a tiled surface.

[Lean statements and supporting proofs](../Seams/Spare.lean) · [Reproduce the experiments](../experiments/seams.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
