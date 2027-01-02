# Keep the lengths close

**EE-506 · Matrix rearrangements**

> **Let A = ((1,1),(0,1)) and B = ((1,0),(−1,1)). Score a word by the absolute trace of its matrix product. Given r ≥ 1 and p,q ≥ 2r, consider products of r successive pairs AᵃBᵇ, each exponent at least two, with total A and B counts p and q. Can one always maximize the score with all A exponents differing by at most one and all B exponents differing by at most one?**

## Two different meanings of balanced

Use four pairs. After setting every run length to two we have one extra $A$ and two extra $B$ pulses. Suppose the two extra $B$ pulses go into different runs. Should we put those runs opposite each other? Fix the longer $A$ run in the last pair. The two opposite arrangements are

$$23\,22\,23\,32 \qquad\text{and}\qquad 22\,23\,22\,33.$$

Both score 76. Put the long $B$ runs next to each other in the cyclic list of pairs and $23\,23\,22\,32$ scores 86. There are only $4\cdot10=40$ schedules with the required totals. None scores higher.

## An exchange with a complication

Use the $C(r)$ matrices of [EE-505](pulse-fast.md). Hold all but two runs of one letter fixed. Before taking absolute values the trace has the form

$$a x y + b x + c y + d.$$

If $x$ and $y$ have fixed sum, the quadratic term favors equal lengths when $a>0$. But $b$ and $c$ depend on the runs between and around these two. Can an extreme difference in lengths always be reduced somewhere, possibly after a cyclic rearrangement of intervening pairs?

The script keeps the best possible products by counts of the two extra letters and the number of pairs. It saves a witness with each product and checks its run lengths. The problem only asks for one well-balanced winner.

## Further reading

[Partitions of unity in SL(2, ℤ), negative continued fractions, and dissections of polygons](https://arxiv.org/abs/1710.02996) gives a continued fraction setting for the same matrix products.

[Lean statements and supporting proofs](../Pulses/Lengths.lean) · [Reproduce the experiments](../experiments/pulses.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
