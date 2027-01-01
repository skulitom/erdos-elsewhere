# Two stacks

**EE-036 · Geometric extremal problems**

> **Pair 2n equally spaced points around a circle by straight chords. Forbid three chords that cross pairwise in their interiors. Score each chord by the square of the number of unit gaps on its shorter arc. Can a maximum total always be obtained with two stacks, each nested internally and every chord in one crossing every chord in the other?**

## A stack of one can matter

Use the circular order $A B A^{\rm rev} B^{\rm rev}$, where $A$ and $B$ list distinct labels and each label appears twice altogether. Join equal labels. In a stack of size $a$, the spans in order are

$$ n-|a-1-2i|,\qquad 0\le i<a. $$

With eight points a split of $2+2$ gives four threes. The split $1+3$ gives $4,2,4,2$, raising 36 to 40. Counting crossings alone favors the first arrangement.

## The benchmark

For one stack the sum of the absolute offsets is $\lfloor a^2/2\rfloor$ and their squared sum is $a(a^2-1)/3$, by summing the two arithmetic progressions on either side of zero. Write $b=n-a$. The whole score simplifies to

$$ \frac{n^3-n}{3}+nab+n\big((a\bmod 2)+(b\bmod 2)\big). $$

This leaves a tiny optimization. For odd $n$ take the closest sizes. For even $n$ the bonus is $2n$ for two odd sizes. Moving one unit away from equal sizes only costs $n$ in the product term, so take the closest pair of odd sizes. This gives maxima $1,8,17,40,75,136,203,304$ through $n=8$.

## Formal scope

The Lean question uses the explicit endpoint lists of the two stacks and asks for domination of every admissible score. The supporting proofs check the eight-point example and the bound of $n^2$ per chord. The experiment visits every matching through 16 points, discarding a branch as soon as it contains a forbidden triple.

## Further reading

[Analytic combinatorics of chord and hyperchord diagrams with k crossings](https://www.ub.edu/comb/vincentpilaud/documents/publications/PilaudRue_QuasiPlanarFamilies_DM.pdf) gives context for counting crossings in chord diagrams. Here the forbidden pattern is a triple and the objective depends on length.

[Lean statements and supporting proofs](../Chords/Stacks.lean) · [Reproduce the experiments](../experiments/chords.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
