# Four missing marks on a loop

**EE-504 · Inverse geometry**

> **Start with all m equally spaced sites marked on a loop, where m ≥ 9 is odd. Remove four marks. For each remaining triple, cut the loop there and record the squared area of the triangle made of the three lengths, using zero for a failed cut. Does the unordered list with multiplicities always determine the surviving marks up to rotation and reflection?**

## What the instrument returns

[EE-105](four-missing-marks.md) removes four marks from a straight ruler and records distances. Here the loop has no preferred start, and each observation uses three surviving marks.

Use the integer statistic of [EE-502](loop-area.md). It equals $16/m$ times the squared area, taking the circumference to be $m$. Only the multiset is visible.

On an even loop, removing two adjacent marks or two opposite marks can give identical data. Neither pair is in a successful triangle. Indeed an adjacent pair leaves two integer lengths adding to $m-1$, one at least $m/2$.

## A family with five holes

Let $m=2h+1$ with $h\ge5$. In both patterns remove the last three sites $2h-2,2h-1,2h$ and site $h$. The fifth missing mark is either $h-1$ or $h-2$.

For eleven sites the surviving lists are `012367` and `012467`. Both return twelve zeroes followed, after sorting, by $9,9,9,21,21,21,25,45$. Only the first missing set has three adjacent pairs. This distinction works for every $h\ge5$.

To verify the collision, first restore $h$. Reflection $x\mapsto2h-3-x$ modulo $m$ exchanges the two four-hole sets. Now remove $h$ again. The positive readings lost in this last step agree because the only difference involves a triple containing $h$ and either $h-1$ or $h-2$. To form a triangle, the third site would have to be $2h$ in the first case, or $2h-1$ or $2h$ in the second. All are missing. The total number of readings is fixed, so the zero counts agree too.

## Checking four missing sites

For a statistic summed over triples, inclusion-exclusion subtracts the four single-site contributions, adds the six pair contributions and subtracts the four triples of missing sites. The first two terms, the complete sum and the single-site deduction, are constant. The pair contributions depend only on spacing.

The program uses this observation to compare the first three power sums cheaply. It compares the full lists whenever those three numbers tie. It enumerates the gaps between missing sites up to rotations and reversals.

## Further reading

[On the determination of sets by their triple correlation in finite cyclic groups](https://arxiv.org/abs/math/0603415) studies the richer data obtained by tracking translations of individual patterns. Here many shapes can give the same reading.

[Things to do with a broken stick](https://arxiv.org/abs/1009.0890) describes the three-piece geometry.

[Lean statements and supporting proofs](../Loops/Missing.lean) · [Reproduce the experiments](../experiments/loops.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
