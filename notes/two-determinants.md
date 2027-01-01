# Two readings outside the spectrum

**EE-170 · Polynomial sampling**

> **For a binary word w let P be the characteristic polynomial of the tridiagonal matrix with diagonal w and both neighboring diagonals all ones. For words of the same length, does agreement at 3 and 4 force equality of the full polynomials?**

## What to identify

Put the digits of a binary word $w$ on the diagonal of a symmetric tridiagonal matrix $H_w$. Put 1 immediately above and below the diagonal and zero elsewhere. The characteristic polynomial $P_w(z)=\det(zI-H_w)$ can be computed without a matrix. Start from $(0,1)$ and replace $(A,B)$ by $(B,(z-x)B-A)$ at each digit $x$. The final second entry is $P_w$, by expansion along the last row. Reading from the other end gives the same answer, since reversing the sites just reorders the basis.

Reversals and even some unrelated words can give the same polynomial. The target is to recover the polynomial, allowing ambiguity in the word.

Consider 0000111 and 0100110. Both give 157 at $z=3$. At $z=4$ they give 3941 and 3881 respectively. For each of these sample points, keeping the last **two** recurrence values would reveal much more than the final value alone. At 4 all factors $4-x$ are either 3 or 4. The successive positive denominators strictly increase. Thus the ceiling of the ratio of the final denominator to its predecessor recovers the last factor. Then the recurrence can be run backwards, one digit at a time.

The two readings in this question are instead the final values at two different points. The finite test groups words first by these values, then compares every coefficient within each group.

## Further reading

[Extremal values of semi-regular continuants](https://arxiv.org/abs/2105.00496) studies extremal arrangements for the same type of recurrence. The question here asks about equality of two evaluations.

[Lean statements and supporting proofs](../Strings/Samples.lean) · [Reproduce the experiments](../experiments/strings.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
