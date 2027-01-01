# Where to look

**EE-085 · Reconstruction**

> **Before seeing a domino tiling of the 2n by 2n square, n ≥ 1, mark some cells. At each marked cell learn only whether its domino is horizontal or vertical. If these answers always determine the entire tiling, must there be at least 2n²−1 marked cells?**

## A band of two rows

Suppose two columns in the band have neither cell marked. Tile the rectangle from the first of these columns through the second by alternately matching successive cells around its perimeter. The two alternating choices differ in orientation only at the four corners. Extend either choice by vertical dominoes in the rest of the band and tile the rows outside the band in pairs.

For this argument an arbitrary adjacent pair of rows works too. The remaining strips have even width, so use horizontal dominoes there. Thus at least $2n-1$ probes are needed in each disjoint two-row band, giving $2n^2-n$. The script prunes candidate sets using this condition in both directions.

## Why a checkerboard almost suffices by itself

Color the cells black and white. Overlay two different tilings and remove common edges. What remains is a disjoint union of simple alternating cycles on the lattice of cell centers. Exactly the turns of each cycle change their orientation answers.

Each cycle has an even number of black turns. Count incidences of horizontal cycle edges with black vertices. Each horizontal edge counts once, each black turn contributes one, and a straight black vertex contributes zero or two. A closed walk uses an even number of horizontal edges.

Could all turns be white? Each straight run between turns would then have even length. After translation every corner would have both coordinates even. The area would be a multiple of four and the perimeter a multiple of four, by dividing the polygon by two and using that a lattice polygon with axis-aligned edges has integer area and even perimeter. Pick's theorem would give an odd number of strictly interior lattice points. But these are cell centers whose partners must also lie strictly inside. A crossing edge is impossible, and cycle vertices are occupied. This contradiction shows there are at least two black turns.

Reading all black cells except any one therefore distinguishes the tilings. The question asks if another choice can use fewer.

## Further reading

[The reconstruction of a subclass of domino tilings from two projections](https://www.sciencedirect.com/science/article/pii/S0166218X05001289) uses aggregate projections. Here we ask for individual orientations in fixed cells.

[Pick’s Theorem](https://mathworld.wolfram.com/PicksTheorem.html) gives the area and boundary identity used in the checkerboard argument.

[Lean statements and supporting proofs](../Tiles/Fixed.lean) · [Reproduce the experiments](../experiments/tiles.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
