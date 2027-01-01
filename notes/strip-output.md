# The most popular output diagram

**EE-392 · Schur support**

> **For each partition ν of 2n count the ordered pairs 0 ≤ a,b ≤ ⌊n/2⌋ for which sν occurs in s(n−a,a) s(n−b,b). For n ≥ 1 is the maximum ⌊(2n²+cn+10)/10⌋, where c = 7 for even n and 5 for odd n? If n = 10k, is (12k,6k,2k) the unique maximizer?**

## Rows of a different kind

Fix $n=10$ and $\nu=(12,6,2)$. Each row in the square below holds the short row length $a$ fixed while $b$ runs from zero to five. Each entry is the [coefficient](strip-staircase.md) before discarding its magnitude.

```text
0 0 1 1 1 0
0 1 2 2 2 1
1 2 3 3 3 1
1 2 3 3 2 1
1 2 3 2 1 0
0 1 1 1 0 0
```

The six rows contribute $3+5+6+6+5+3=28$ occupied cells. At $n=5$, both $(7,3)$ and $(6,3,1)$ occur in eight products. Only the latter can have multiplicity greater than one.

## Scale and parity

The proposed winning diagram at multiples of ten has row lengths in the ratio $6:3:1$. The proposed coverage approaches four fifths of the square of input pairs. A proof has to control the cells along the boundary as well, since rounding the grid contributes a linear term of the same order as the parity effect.

## Further reading

[Schur polynomials](https://www.symmetricfunctions.com/schur.htm) gives the Jacobi–Trudi determinant and background on Schur functions.

[Lean statements and supporting proofs](../Strips/Output.lean) · [Reproduce the experiments](../experiments/strips.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
