# Nine identical letters

**EE-212 · Growth in finite algebras**

> **For every sufficiently large odd n, is there a commutative loop of order n and an integer k ≤ C log₂ n, for an absolute C, such that for every nonidentity x, the products of k copies of x over all full parenthesizations give the entire loop?**

## Let parentheses do all the work

Use a [symmetric Latin square](four-damaged-cells.md) with identity 0. Each full binary bracketing of $k$ copies of $x$ determines one output. If $S_i$ denotes the set of outputs on $i$ copies, split at the last multiplication.

$$S_1=\{x\},\qquad S_k=\bigcup_{1\le j<k} S_j S_{k-j}.$$

Left multiplication by $x$ is bijective, so the sizes never decrease. At even order the map taking each element to its unique inverse is an involution. Besides 0 it must fix some $x$. Then $xx=0$ and no bracketing ever leaves $\{0,x\}$.

## Nine letters suffice at order seven

```text
0123456
1230564
2345610
3056241
4562103
5614032
6401325
```

For every $x$ from 1 through 6, the set sizes in this table grow as $1,1,1,2,2,2,4,6,7$. The experiment enumerates all tables with identity fixed and tests the recurrence through length nine.

The number of full binary bracketings is at most $4^{k-1}$ by the Catalan count, so a bound of order $\log n$ would be sharp up to constants. Lean uses $2^k\le n^C$ to express the proposed growth.

## Further reading

[Associative spectra of graph algebras I](https://link.springer.com/article/10.1007/s10801-020-01010-w) compares bracketings as operations. Here the inputs are all fixed to the same symbol.

[Lean statements and supporting proofs](../Tables/Spread.lean) · [Reproduce the experiments](../experiments/tables.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
