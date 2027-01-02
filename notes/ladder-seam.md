# A pair of long gaps in the middle

**EE-406 · Extremal graph theory**

> **A ladder has two parallel paths starting and ending at rungs. Consecutive rungs have gaps 1 or 2, measured in edges along each path. Write cⱼ for the number of spanning trees using exactly j rungs. With m ≥ 1 gaps of each length, is the total number of spanning trees maximized only by (12)^⌈m/2⌉ (21)^⌊m/2⌋ and its reversal, with powers denoting repetition?**

## A break in the alternation

Two long gaps in succession seem wasteful. Yet the four-gap arrangement 1221 has 513 trees, compared with 505 for 1212. At eight gaps the word 12122121 has 247281 trees. The single repeated digit appears where the alternating halves meet.

| Gaps of each length | One maximizing word | Tree count |
| ---: | --- | ---: |
| 1 | 12 | 23 |
| 2 | 1221 | 513 |
| 3 | 121221 | 11263 |
| 4 | 12122121 | 247281 |
| 5 | 1212122121 | 5428919 |

## Why this differs from the minimum

In the [polynomial update](ladder-ends.md), set $z=1$ and multiply the column $(S,H)$ at each gap by the matrix with rows $(1+2g,1)$ and $(2g,1)$. Exchanging adjacent gaps changes the matrix product. The sign of the effect may depend on what lies to either side, so sorting by gap length alone cannot explain the seam.

## Further reading

[Probability on Trees and Networks](https://rdlyons.pages.iu.edu/prbtree/book_corr.pdf) gives background on uniform spanning trees and electrical networks.

[Lean statements and supporting proofs](../Ladders/Balanced.lean) · [Reproduce the experiments](../experiments/ladders.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
