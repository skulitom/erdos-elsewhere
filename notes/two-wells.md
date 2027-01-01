# The closest pair of notes

**EE-172 · Spectral gaps**

> **For each n ≥ 3, among symmetric tridiagonal matrices with n binary diagonal entries and all neighboring entries one, can the smallest possible gap between distinct eigenvalues be attained by r zeros, then n−2r ones, then r zeros for some 1 ≤ r < n/2?**

## A pair of identical ends

Put the digits of a binary word $w$ on the diagonal of a symmetric tridiagonal matrix $H_w$. Put 1 immediately above and below the diagonal and zero elsewhere. The characteristic polynomial $P_w(z)=\det(zI-H_w)$ can be computed without a matrix. Start from $(0,1)$ and replace $(A,B)$ by $(B,(z-x)B-A)$ at each digit $x$. The final second entry is $P_w$, by expansion along the last row. Reading from the other end gives the same answer, since reversing the sites just reorders the basis.

A long middle stretch of ones can separate two regions where a low-energy mode concentrates. Reflection then gives two candidates with nearly the same energy, one symmetric and one antisymmetric. Making the end regions longer also shortens the central stretch. Which effect wins?

For 010 the polynomial is $z(z+1)(z-2)$. The lower two eigenvalues are one unit apart. At six sites, 011110 has a smallest gap above 0.26 while 001100 has one below 0.25. The experiment uses sign changes and integer bisection to enclose these gaps.

The search may discard word reversals and also complement every digit. Indeed, alternating the signs of the basis vectors changes the signs of both off-diagonals. Conjugating $I-H_w$ this way gives $H_{1-w}$, so the spectrum reflects across $1/2$ and every spacing survives.

## Further reading

[Eigenvalue repulsion estimates for the one-dimensional Anderson model](https://arxiv.org/abs/1102.2109) gives lower bounds for the spacing of eigenvalues with bounded potentials.

[The Sturm sequence property, `3.1](https://www2.eecs.berkeley.edu/Pubs/TechRpts/1996/Archive/CSD-96-904.pdf) explains eigenvalue counts for tridiagonal matrices, used here for rational comparisons.

[Lean statements and supporting proofs](../Strings/Gap.lean) · [Reproduce the experiments](../experiments/strings.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
