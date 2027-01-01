# A ring of best meeting places

**EE-262 · Metric location theory**

> **In the 3^r by 3^r grid, indexed from zero, retain a cell if its two coordinates never both have digit 1 at the same ternary position. Move between retained cells sharing a side. For r ≥ 1 put s = 3^(r−1). Is the minimum sum of distances to all retained cells 8^r(7s+1)/4, attained precisely at (s−1,y) and (2s,y) and their coordinate swaps, where y is s−1, 2s or s+i for 0 ≤ i < s with no ternary digit 1?**

## The middle of the side need not win

At level two the central hole has side three. Along column two the winning row coordinates are $2,3,5,6$. The nearest point to the geometric center in that column is in row four. It loses on total distance even though it is well placed for reaching distant corners.

## A recurring pattern

The proposed sites sit just outside the four sides of the central hole. On each side include the two outer corner cells and $2^{r-1}$ more positions from ternary strings using only zero and two. Adjacent sides share their corner cells, giving $4(1+2^{r-1})$ winners.

If the formula holds, the minimum average distance grows from $A$ to $3A-1/2$ in the next carpet. The verification computes all distances independently of the single-hole proposal in [EE-261](largest-hole.md).

## Further reading

[Metric compactification of infinite Sierpiński carpet graphs](https://arxiv.org/abs/1501.03178) studies metric questions for related infinite graphs.

[Lean statements and supporting proofs](../Carpets/Hubs.lean) · [Reproduce the experiments](../experiments/carpets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
