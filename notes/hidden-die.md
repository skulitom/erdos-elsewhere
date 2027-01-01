# Which die was chosen?

**EE-059 · Identifiability**

> **Pick one loaded die from a finite list with positive selection probabilities, then roll that same die independently. Its faces are 0, 1, 2, 3. Is there a fixed K such that, if for each k from 1 to K the sum of k rolls is uniform on 0 through 3k, every listed die must have a Binomial(3,p) law for some p depending on the die?**

## Why this family?

For a die $q=(a,b,c,d)$ write $G(z)=a+bz+cz^2+dz^3$. The law of the total of $k$ throws, conditional on choosing that die, has generating polynomial $G(z)^k$. Averaging the polynomials over the list gives the observable probabilities.

If $p$ is uniform on $[0,1]$ and the chosen die counts successes in three independent trials of bias $p$, the total conditional on $p$ is binomial with $3k$ trials. Integration gives equal mass to every total. For any fixed $K$, the finite vector of probabilities for $k\le K$ lies in the convex hull of a compact curve of such dice statistics. A finite convex combination suffices by Carathéodory's theorem. Thus a positive answer cannot come from tests that no finite list passes.

## Why four tests cannot suffice

Here are details of a small rank certificate. Change coordinates to

$$ G(1+h)=1+uh+vh^2+wh^3. $$

This is an invertible affine parametrization of the die simplex. Through $K$ rolls the observed probabilities are equivalent, by binomial expansion in both directions, to the expectations of the coefficients of $(u+vh+wh^2)^j$ for $1\le j\le K$. Include the constant one. There are $(K+1)^2$ functions. Their monomial supports are disjoint since each monomial has a definite degree in $u,v,w$ and a definite exponent of $h$.

Suppose the target vector for $K=4$ lies on the relative boundary of the convex hull of the statistics of **all** dice. A nontrivial supporting affine functional gives a nonzero polynomial $H$ in this span, nonnegative on the die simplex and averaging to zero on the binomial curve. It must vanish everywhere on that curve. Its three partial derivatives vanish at every interior point of the curve too, since these are minima in an open three-dimensional set.

Substitute $(u,v,w)=(3p,3p^2,p^3)$ in the three derivatives. Set every resulting coefficient to zero and impose $H(0,0,0)=0$. The integer matrix of these conditions has **rank 25 over the rationals**, verified by elimination in the script. This leaves only the zero polynomial, a contradiction.

Hence the target is interior in its affine hull. One can assign any specific nonbinomial die a sufficiently small positive weight and still represent the remaining target by a finite convex combination of dice. In particular, any successful test needs $K\ge5$. At five the same matrix has rank 34 out of 36. A nonzero null vector alone does not prove nonnegativity.

## Formal scope

Lean states the generating polynomial identities over every real argument and checks the binomial factorization and a test excluding the fair four-face die from that family. The convex argument and rank certificate are separate.

## Further reading

[Identifiability of exchangeable sequences with identically distributed partial sums](https://doi.org/10.1214/ECP.v4-1000) studies the general identifiability problem for exchangeable sequences. Here the sum laws are prescribed and the number of tests is finite.

[Lean statements and supporting proofs](../Couplings/Mixture.lean) · [Reproduce the experiments](../experiments/couplings.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
