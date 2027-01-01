# Hidden edges

**EE-030 · Digital geometry**

> **Call two binary n by n images twins when all row, column and both diagonal counts agree. Count the horizontal and vertical neighboring pairs of different colors in each image. Can the difference between these two counts reach 2n(n−1) − (14−ε)n for some fixed ε > 0 and arbitrarily large odd n?**

## A checkerboard hidden in a pinwheel

Center a $(2r+1)$ by $(2r+1)$ grid at the origin. Draw the two coordinate axes and the two diagonals. Paint the cells on those lines white in both images. This leaves eight open triangular sectors.

Assign each sector the sign of $xy(x^2-y^2)$. In a positive sector make the first image black on the even squares ($x+y$ even) and leave the second white. In a negative sector make the first black on the odd squares and the second entirely black.

The signed difference of the two images vanishes on odd squares. It changes sign under reflection in any of the four lines. On each scan line, reflection in the perpendicular central line pairs the differences to zero. Thus all four projections agree.

## Counting the edges

Inside each sector every edge contributes one to the gap. The number of horizontal edges is $0+1+\cdots+(r-2)$, and the vertical count is the same. Across a sector boundary the contributions cancel. Indeed the off-line neighbors of any fixed boundary cell come in reflected pairs with opposite differences. An edge with both ends on the boundary contributes zero.

That gives $8(r-1)(r-2)=2n(n-1)-14n+30$ for $r\ge2$. The constant 30 alone cannot give the fixed improvement in the question.

Conversely, if a row is mixed in the first image, so is its twin. The second then pays at least one transition against at most $n-1$ in the first. A constant row contributes zero difference. Summing over rows and columns gives the upper bound.

## A local simplification

Keep the signed pixel differences fixed. On the cells where the two images agree we are free to choose their common color. Only edges between an agreeing and a differing cell affect the gap. At each agreeing cell independently, use white when more neighboring differences are positive, black when more are negative. Its optimal contribution is the absolute imbalance.

Lean checks the local edge identity, the reflection signs of the polynomial, the absolute ceiling and the expansion of the construction's count. The global pairing argument is given above.

## Further reading

[Regular switching components](https://www.sciencedirect.com/science/article/pii/S0304397519300234) studies changes invisible to projections. Here the objective measures visible edges inside the two pictures.

[Lean statements and supporting proofs](../Shadows/Contrast.lean) · [Reproduce the experiments](../experiments/shadows.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
