# Three strings, one spectrum

**EE-169 · Inverse spectral theory**

> **For every k is there a length n with k different binary diagonals, no two reversals, giving the same characteristic polynomial for the symmetric tridiagonal matrix with ones just above and below the diagonal?**

## Build a polynomial from a row of switches

Put the digits of a binary word $w$ on the diagonal of a symmetric tridiagonal matrix $H_w$. Put 1 immediately above and below the diagonal and zero elsewhere. The characteristic polynomial $P_w(z)=\det(zI-H_w)$ can be computed without a matrix. Start from $(0,1)$ and replace $(A,B)$ by $(B,(z-x)B-A)$ at each digit $x$. The final second entry is $P_w$, by expansion along the last row. Reading from the other end gives the same answer, since reversing the sites just reorders the basis.

The recurrence has integer coefficients. The Lean statement uses lists in ascending degree order, padding with zeros as needed. The experiment reads in the opposite direction.

## Three witnesses

```text
001001101001101011
001010011010011011
001101001011010011
```

Every word here has nine ones. Their shared polynomial has constant term $-1$, linear coefficient 13 and leading terms $z^{18}-9z^{17}+19z^{16}$. Checking those few entries would be weak evidence. Lean compares all nineteen coefficients.

To see why joining two copies may fail, let $u'$ discard the last digit of $u$ and $v'$ discard the first of $v$. Expansion across the joining edge gives $P_{uv}=P_uP_v-P_{u'}P_{v'}$ for nonempty words. The second term asks for information the full polynomial need not provide.

## Further reading

[Ambarzumian-type problems for discrete Schrödinger operators](https://link.springer.com/article/10.1007/s11785-021-01169-5) studies inverse spectral questions for discrete operators with partial information about the diagonal.

[Lean statements and supporting proofs](../Strings/Chorus.lean) · [Reproduce the experiments](../experiments/strings.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
