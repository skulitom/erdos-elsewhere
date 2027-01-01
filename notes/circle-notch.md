# A single notch in two large sides

**EE-336 · Asymptotic geometry**

> **On {0,…,2n}² use positive radii. At each interior site impose x²(a+b+c+d) = ab(c+d)+cd(a+b), with x its radius and a,b,c,d the four side neighbors. For n ≥ 2 set the top and left boundaries to T ≥ 1 except at (0,2n−1), and all remaining boundary sites to one, numbering from zero. Put D=4n−3. In the interior let e=0 in column 2n−1 and e=4n−2−i−j elsewhere. Is the ratio r(i,j)^D/T^e bounded above and away from zero by constants depending only on n?**

## A ramp and a flat column

Take row zero along the top. Without the notch the two pairs of sides exchange under a half-turn. Reciprocating the radii and multiplying by $T$ preserves the equation. Ignoring unused corners, uniqueness would therefore give center radius $\sqrt T$. After the notch, the proposed exponents at $n=3$ are the following integers divided by nine.

```text
8 7 6 5 0
7 6 5 4 0
6 5 4 3 0
5 4 3 2 0
4 3 2 1 0
```

## A local test

If the neighbors have radii $a\le b\le c\le d$, then $bc/4\le x^2\le4bc$. The numerator of the radius formula is between $bcd$ and $4bcd$ and the denominator between $d$ and $4d$. Thus any limiting log exponent must be the mean of the two middle neighbor exponents. The displayed array passes this local test. The issue is to control the accumulated errors, even along the entire last interior column.

The center exponent would be $(2n-2)/(4n-3)$. The experiment checks numerical slopes at several contrasts. A finite-contrast fit cannot certify the proposed bounds.

## Further reading

[Bücking, Approximation of conformal mappings by circle patterns](https://arxiv.org/abs/0806.3833) develops radius equations and comparison methods for circle patterns.

[Lean statements and supporting proofs](../Radii/Notch.lean) · [Reproduce the experiments](../experiments/radii.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
