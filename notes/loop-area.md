# Three equal runs

**EE-502 · Geometric inequalities**

> **A loop has 3L sites one unit apart. Put marks on 3k distinct sites, where 1 ≤ k ≤ L/2. For each triple cut the loop at the marks and give the three pieces of lengths a,b,c a score (b+c−a)(a+c−b)(a+b−c) if they form a triangle and zero otherwise. Is the maximum total k³L(L²+1−k²), achieved by runs of k consecutive marks starting at 0, L and 2L?**

## The area statistic

Heron's formula gives $16A^2=3L(b+c-a)(a+c-b)(a+b-c)$. Thus maximizing the sum also maximizes the expected squared area for a uniform triple. Compare the different objective in [EE-501](loop-five.md).

When $L=4$ and $k=2$, take $0,1,4,5,8,9$. The positive scores are six copies of 48 and two copies of 64. Alternating marks give just two positive scores, both 64.

## Why the cubic expression appears

In the proposed configuration every successful triple takes one mark per run. A missed run creates a gap of at least $2L-k+1$. With one per run, the largest possible gap is $L+k-1<3L/2$.

Take independent uniform offsets $i,j,h$ from zero through $k-1$ and set $x=j-i$, $y=h-j$, $z=i-h$. The product becomes

$$ (L-2x)(L-2y)(L-2z)=L^3-2L(x^2+y^2+z^2)-8xyz. $$

Reflecting all offsets changes the sign of $xyz$. The mean of each squared difference is $(k^2-1)/6$. Multiplying the mean score by $k^3$ gives exactly the proposed value. The question concerns its global optimality.

The search enumerates circular gap sequences up to rotation. For $L=9,k=4$ this means checking 643,856 patterns.

## Further reading

[Things to do with a broken stick](https://arxiv.org/abs/1009.0890) gives background on the geometry of the three pieces.

[Lean statements and supporting proofs](../Loops/Area.lean) · [Reproduce the experiments](../experiments/loops.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
