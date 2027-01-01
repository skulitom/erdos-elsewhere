# A spike every fifth site

**EE-171 · Extremal eigenvalues**

> **Among binary diagonals of length 5k−1 with k ones, does placing the ones at sites 2, 7, …, 5k−3 in one-based indexing maximize the kth largest eigenvalue of the symmetric tridiagonal matrix whose neighboring diagonals are all ones, for every k ≥ 1?**

## Why a length ending in four?

Put the digits of a binary word $w$ on the diagonal of a symmetric tridiagonal matrix $H_w$. Put 1 immediately above and below the diagonal and zero elsewhere. The characteristic polynomial $P_w(z)=\det(zI-H_w)$ can be computed without a matrix. Start from $(0,1)$ and replace $(A,B)$ by $(B,(z-x)B-A)$ at each digit $x$. The final second entry is $P_w$, by expansion along the last row. Reading from the other end gives the same answer, since reversing the sites just reorders the basis.

Start with 0100. Its polynomial is

$$F(z)=z^4-z^3-3z^2+z+1.$$

After these four digits, if $F(z)=0$, the recurrence state has the form $(a,0)$. One separating zero changes it to $(0,-a)$, which restarts the same calculation up to a scalar. Thus 0100, 0100 0 0100 and all longer repetitions retain every root of $F$.

Persistence by itself says nothing about a root's rank or about other words. The numerical clue is that the **kth** largest eigenvalue stays very near 2.095294, even as the largest eigenvalue rises.

## A rational test

For a threshold $z$ the number of eigenvalues strictly above it equals the sign changes in the list of leading principal characteristic polynomials evaluated at $z$, starting with 1 and dropping zero entries. The program clears positive denominators, so all sign comparisons are on integers. It checks the proposed arrangement at the lower endpoint and every choice of $k$ sites at the upper endpoint. These two tests give a narrow enclosure and leave room for a competing arrangement inside it.

## Further reading

[Lieb-Thirring Inequalities for Jacobi Matrices](https://arxiv.org/abs/math-ph/0112027) studies the effect of perturbations on eigenvalues outside the free interval.

[The Sturm sequence property, `3.1](https://www2.eecs.berkeley.edu/Pubs/TechRpts/1996/Archive/CSD-96-904.pdf) explains eigenvalue counts for tridiagonal matrices, used here for rational comparisons.

[Lean statements and supporting proofs](../Strings/Spikes.lean) · [Reproduce the experiments](../experiments/strings.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
