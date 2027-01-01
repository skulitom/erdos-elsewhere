# The fewest possible outcomes

**EE-057 · Transportation polytopes**

> **For n ≥ 2 let each of X and Y be uniform on {0,…,n−1}, with X+Y uniform on {0,…,2n−2}. Can exactly 3n−2 ordered pairs (X,Y) have positive probability if and only if n is a power of two?**

## Count the unsplit totals

Multiply all probabilities by $n(2n-1)$. Each row and column now weighs $2n-1$, and each total weighs $n$. A row can contain at most one entry of weight $n$, so at most $n$ totals are carried by a single pair. The remaining totals need at least two pairs each. Thus the support has size at least $n+2(n-1)$.

Equality forces exactly one whole entry in each row and column, and exactly two entries on each remaining total.

## A construction at powers of two

Write $n=2^r$. Put weight $n$ on every diagonal cell $(i,i)$. For $1\le t<n$ let $b$ be the largest power of two dividing $t$. Split total $2t-1$ into

| Cell | Weight |
| --- | --- |
| $(t-1,t)$ | $n-b$ |
| $(t+b-1,t-b)$ | $b$ |

Both cells are in range. For row $s-1$, the second type arrives for $t=s-2^j$ with $0\le j<\nu_2(s)$. Its weights sum to $2^{\nu_2(s)}-1$. The first type supplies the rest of the required $n-1$ off-diagonal weight, with zero needed when $s=n$. Reflection in the antidiagonal preserves the table by $t\mapsto n-t$, giving the column totals too.

## Why searching integers suffices

Build a bipartite graph joining row $i$ to total $s$ for each positive cell $(i,s-i)$. In a connected component with $u$ rows and $v$ totals, $u(2n-1)=vn$. Coprimality implies $n$ divides $u$, so the graph is connected. At equality it has $3n-1$ vertices and $3n-2$ edges, hence is a tree. Repeatedly remove a leaf. Its incident edge has the remaining weight at that vertex, an integer, and the neighboring demand stays integral.

The experiment therefore chooses the permutation of whole entries and tries only positive integer splits on the remaining totals. The Lean proposition still quantifies over real joint laws. Supporting proofs check the counting inequality and the two-face support size.

## Further reading

[Computational Optimal Transport](https://optimaltransport.github.io/pdf/ComputationalOT.pdf) gives the transportation framework. Connecting rows to totals yields a particularly rigid support graph in the equality case.

[Lean statements and supporting proofs](../Couplings/Sparse.lean) · [Reproduce the experiments](../experiments/couplings.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
