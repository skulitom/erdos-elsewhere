# Four damaged cells

**EE-209 · Stability of commutative loops**

> **Take a symmetric n by n Latin square on 0 through n−1 with first row in natural order. Read its entries as a product. For all sufficiently large even n, if at most 16(n−4) ordered triples fail (xy)z=x(yz), can changing at most four entries make the product associative while preserving the square's conditions?**

## A table with cancellation

A Latin square uses each symbol once per row and once per column. Symmetry means the product commutes. The fixed row makes 0 the identity. These are precisely commutative loops with labeled identity. Lean reads the leading $n$ columns of a list of $n$ rows. Every table has such a representation. An associative loop is a group.

Start with addition modulo $2m$, $m\ge3$. In rows and columns $1,m+1$, interchange the symbols $2,m+2$ at all four intersections. This preserves all the stated conditions. For $m=3$ the new table is

```text
012345
153420
234501
345012
420153
501234
```

## Why the coefficient is sixteen

A switched product adds $m$ modulo $2m$. It leaves residues modulo $m$ unchanged. For a triple of residues $x,y,z$, count how many of the following conditions hold.

- $x=y=1$
- $x+y=1$ and $z=1$
- $y=z=1$
- $x=1$ and $y+z=1$

Failure means an odd count. Each condition holds on $m$ triples. The only overlaps are $111,110,011,101$, each counted twice. Thus $4m-8$ triples of residues fail. Each lifts eight ways, giving $16(2m-4)$.

Four cell edits are necessary for this example. Two different Latin squares must differ at least twice in any affected row and in any affected column.

## Further reading

[Nonassociative triples in involutory loops and in loops of small order](https://dml.cz/bitstream/handle/10338.dmlcz/148658/CommentatMathUnivCarolRetro_61-2020-4_5.pdf) counts associative triples in related families of loops.

[Lean statements and supporting proofs](../Tables/Repair.lean) · [Reproduce the experiments](../experiments/tables.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
