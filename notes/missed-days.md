# A week without planting

**EE-113 · Interval coverings**

> **For even k ≥ 4, each day plant one seed on a path of k²/2 sites. At the deadline the seeds have radii k−1 down to zero, reaching all sites within that many steps. Can a fixed plan still cover the path after any d consecutive plantings are canceled, whenever 0 ≤ d ≤ k and 2(k−d)² ≥ k²?**

## Two rows with no slack

Number plantings by their eventual radius $i$, in reverse order. If we can lose even one planting, every site needs at least two seeds within reach. Since $\sum_{i=0}^{k-1}(2i+1)=k^2$, there is no slack for a clipped patch or a third seed at any site.

Such a cover splits into two tilings. Starting at the left end, assign the two intervals there to different rows. Whenever a patch ends, fill the freed row with an interval starting at the next site. Where both end at once the choice is free. Two patches crossing the same site must have radii differing by at least $d$.

## Eight plantings

For $k=8$ the path has 32 sites. Take these two lists of radii, laying each row end to end.

| Row | Radii in path order | Lengths |
| --- | --- | --- |
| Top | 7, 6, 1, 0 | 15, 13, 3, 1 |
| Bottom | 5, 4, 2, 3 | 11, 9, 5, 7 |

The only possible partners of radius six here have radii four, two or three. The other overlaps also have separation at least two. Deleting the three oldest seeds leaves at most $5^2=25$ covered sites.

The script appends a patch to the shorter row, checking its overlap with the active patch on the other row. Lean gives the separation argument for any two witnesses at a site and checks the arithmetic obstruction at eight.

## Further reading

[How to burn a graph](https://arxiv.org/abs/1507.06524) introduces the graph process behind the growth rule.

[Lean statements and supporting proofs](../Gardens/Outage.lean) · [Reproduce the experiments](../experiments/gardens.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
