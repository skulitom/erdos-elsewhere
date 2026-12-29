# Two maps, one pair

**EE-019 · Metric geometry**

Make two road maps. Each is a finite tree with positive edge lengths totaling at most $k$, where $k\ge2$ is an integer. Put the same list of labels on both maps. A label can go anywhere along a road or at a junction. Several labels may share a location on one map.

Call two labels **separated** if their road distances on the two maps add up to at least two. Let $N(k)$ be the greatest possible number of labels with every pair separated.

> **Is $N(k)=k^2+1$ for every $k\ge2$? Does $N(k)/k^2$ tend to one?**

Here are bounds and a case in which the proposed answer is exact.

$$
k^2+1\le N(k)\le 2k^2.
$$

## The extra label

Draw two stars with $k$ spokes of length one. A label $(i,j)$ sits at tip $i$ of the first star and tip $j$ of the second. Use all $k^2$ ordered pairs.

For any two different labels at least one coordinate changes, giving distance two on that map. Now add one more label $O$ at both hubs. Each of its distances to an old label is one. This gives $k^2+1$ labels, including ten on a pair of three-armed stars.

## When both trees have unit edges

If a tree has just one vertex, attach an unused unit edge first. Allow the labels to sit anywhere along the edges. On each tree choose one edge and keep both its endpoints. Starting there and working outward, assign every other edge its farther endpoint and its interior. Each point belongs to exactly one piece. In every piece except the first, any two points are **strictly** less than one unit apart.

Group the labels by the pair of pieces they occupy. There are at most $k^2$ groups. Two labels in the same group need distance exactly one on **both** maps. This is possible only in the group using the first edge of each tree. Even there, each map must put them at opposite endpoints, so at most two labels fit.

The same proof works whenever both maps can be built from at most $k$ pieces of length at most one, each new segment attached at one end. Integer lengths work by subdivision. With arbitrary lengths, rounding every edge up separately can use far more than $k$ pieces.

## A bound without restrictions on the lengths

Walk around each tree once, taking every edge once each way at unit speed. If needed, wait at the start so that both walks have period $2k$. Pick a visit time $x$ for each label on the first map and $y$ on the second. Adding any multiple of $2k$ to either time gives another visit. The distance between two labels on a map is at most the absolute difference of the chosen visit times on that map.

Set

$$
u=\frac{x+y}{2},\qquad v=\frac{x-y}{2}.
$$

We can arrange that $0\le u<k$ and $0\le v<2k$. First change $x$ by a multiple of $2k$ to put $u$ in range. Then add a multiple of $2k$ to $x$ and subtract the same amount from $y$ to put $v$ in range without disturbing $u$.

This rectangle has $2k^2$ half-open unit squares. Two labels in the same square would have

$$
|\Delta x|+|\Delta y|
=|\Delta u+\Delta v|+|\Delta u-\Delta v|
=2\max\{|\Delta u|,|\Delta v|\}<2.
$$

That would contradict separation. This proof uses just one visit to each label. A walk often visits the same place more than once. Can that freedom save a factor of two?

## Small grids

[The finite search](../branches_checks.py) subdivides the maps into edges of a specified step size and puts the labels only on vertices. It tries every pair of unlabelled tree shapes of that size, including identical shapes. Every vertex of the first tree paired with a vertex of the second is a possible label location. Two such locations are compatible if the distances add to at least two. The search asks for a set of $k^2+2$ mutually compatible locations. A greedy coloring bounds how many more locations can fit at each stage of the search.

| Length per map | Step size | Pairs of shapes | Largest number of labels |
| --- | --- | --- | --- |
| 2 | 1/2 | 6 | 5 |
| 2 | 1/3 | 66 | 5 |
| 3 | 1/2 | 66 | 10 |
| 4 | 1/2 | 1,128 | 17 |

The stars attain all four maxima. A shorter map on the same grid can be padded with unused edges. These checks leave open what happens between grid points.

## Formal statement and related work

[Lean](../Branches/Twins.lean) represents a map by rooting the tree and recording the labels below each edge, subdividing at the marked points. The sets are nested or disjoint. Conversely, attach each nonempty set beneath its smallest strict superset, with all labels as the root. Repeated sets give consecutive edges. Place each label at the end of its deepest edge or at the root if it belongs to no set. Sets containing every label and empty sets can be discarded, since they contribute no distance. Two labels pay for exactly the edges separating them.

Lean checks the two-star construction, the counting argument given the unit pieces and the rectangle bound given the normalized visit coordinates. The passages from a tree to those pieces or coordinates are written arguments above. The asymptotic target asks for the upper estimate because the stars give the other direction.

Gawrychowski, Krasnopolsky, Mozes and Weimann study how to select well-separated vertices of a **single** weighted tree in [Dispersion on Trees](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ESA.2017.40). Here we can choose the shapes of both trees, and a short distance on one map can be compensated by the other.

This AI-assisted proposal and its arguments have not undergone independent mathematical review. Novelty and open status remain unverified.

[Back to the collection](../README.md)
