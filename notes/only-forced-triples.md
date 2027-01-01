# Only the forced triples

**EE-210 · Extremal loops**

> **For all sufficiently large n ≡ 4 modulo 6, is there a symmetric Latin square of order n on 0 through n−1 with identity 0 and zero diagonal in which (xy)z differs from x(yz) whenever x,y,z are nonzero and x ≠ z?**

## The unavoidable equalities

Use the [table conventions](four-damaged-cells.md) and additionally require $xx=0$ everywhere. A triple with an identity factor always associates. Also $(xy)x=x(yx)$ by symmetry. That leaves $(n-1)^2(n-2)$ possible failures. The order must be even when $n>1$, since the appearances of any fixed nonzero symbol come in reflected pairs.

## An almost general recipe

Call the identity $\infty$ for a moment. Label the other elements by residues modulo the odd number $q=n-1$. For distinct finite inputs define $xy=(x+y)/2$ modulo $q$. On a repeated input return $\infty$. This is Latin because the affine midpoint map in any row is bijective and its missing value is returned in the identity column.

For distinct outer letters $x,z$, if all products in the associativity test are ordinary midpoints, equality forces $x=z$. When $x=y$ or $y=z$, equality requires $3(x-z)=0$ modulo $q$. In the remaining exceptional case both outer products must be $\infty$, so $x+y=2z$ and $y+z=2x$, again forcing $3(x-z)=0$. Thus the construction works whenever 3 does not divide $q$.

When $q=9$, the residue triple $(0,0,3)$ associates. This zero is an ordinary residue, distinct from $\infty$. The failure of this particular construction motivates the question.

## A small benchmark

Of the 6,240 labeled symmetric tables of order eight with zero diagonal and identity fixed, exactly 120 attain all 294 possible failures. The experiment enumerates them by filling the upper triangle.

## Further reading

[Nonassociative triples in involutory loops and in loops of small order](https://dml.cz/bitstream/handle/10338.dmlcz/148658/CommentatMathUnivCarolRetro_61-2020-4_5.pdf) counts associative triples in related families of loops.

[Lean statements and supporting proofs](../Tables/Exceptions.lean) · [Reproduce the experiments](../experiments/tables.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
