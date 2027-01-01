# How much can parentheses hide?

**EE-211 · Partial Latin squares**

> **In a commutative loop on 0 through n−1 with identity 0, require 1·j = j+1 modulo n. All products of k copies of 1 must be unambiguous for 1 ≤ k < n−2, with a disagreement at k = n−2. For every ε > 0, can arbitrarily large such tables differ from addition modulo n in at least (1/2−ε)n² cells?**

## A test with just one letter

In a [commutative loop](four-damaged-cells.md) suppose left multiplication by 1 cycles through the labels in order. The left-associated product of $k$ copies is $k$ modulo $n$. Until a different bracketing gives a different value, the multiplication table has to match addition on every cell $i,j$ with $i+j$ in the tested range. To see this, group $i$ letters on one side and $j$ on the other. Conversely agreement on this triangle suffices by induction, splitting each bracketing at its root.

The number of forced cells from the triangle alone is $1+2+\cdots+(n-2)$. Lean uses the equivalent cell test, together with an explicit disagreement on the next diagonal. To ask about approaching half, it suffices to take $\varepsilon=1/m$ for all positive integers $m$.

## A table at nine

```text
012345678
123456780
234568017
345670821
456781302
568017243
670832154
781204536
807123465
```

All products on at most six copies of 1 agree. Seven left-associated copies give 7, but splitting into two and five gives 8. The table differs from addition in 36 places. In the search, prescribe the triangle and row 1, then fill the upper triangle symmetrically. At each step select a cell with the fewest available symbols and try them all.

## Further reading

[Associative spectra of graph algebras I](https://link.springer.com/article/10.1007/s10801-020-01010-w) examines identities between different bracketings of a product.

[Lean statements and supporting proofs](../Tables/Delay.lean) · [Reproduce the experiments](../experiments/tables.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
