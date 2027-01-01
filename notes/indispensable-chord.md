# The indispensable chord

**EE-038 · Noncrossing matchings**

> **Color 2n points on a circle red and blue, n of each, with n ≥ 2. Suppose the colors do not strictly alternate. Pick uniformly among noncrossing perfect matchings that join unlike colors. With s = ⌊n/2⌋, must some single chord occur with probability at least (s+1)/(4s−2)?**

## One edge, two smaller circles

A matching always exists. Remove two neighboring opposite colors, match them, and repeat until empty. If $F(w)$ counts noncrossing matchings of a circular word, fixing a chord $ij$ of unlike colors leaves two independent open arcs. The number of matchings using it is the product of their counts. The empty arc has count one.

For `RBRBBRBR` there are four matchings. The edge from position 0 to position 1 appears in exactly two. For `RBRBRBRB` there are fourteen and that same edge appears in five. Strict alternation really does need an exception.

## Why half the circle enters the answer

Compare the coloring with `RBRB…`. Every chord has an even number of endpoints on each open arc, so it joins positions of opposite parity. Since the colors must also be opposite, its two ends either both agree with the reference or both disagree. Each class has equally many reds and blues. Both classes are nonempty, so a point in the smaller one has at most $s$ possible partners. This proves $1/s$ by averaging, enough through $s=2$.

## A sharp example if the answer is yes

Write an alternating block of length $2s$ beginning with R, followed by an alternating block of length $2(n-s)$ beginning with B. The agreement classes are contiguous and the choices on them are independent. On an alternating block of length $2t$ the count is the Catalan number $C_t$, since every noncrossing matching respects the colors.

A chord inside such a block cuts off two parts with $2j$ and $2(t-1-j)$ vertices. It occurs with probability

$$ \frac{C_j C_{t-1-j}}{C_t}\le\frac{C_{t-1}}{C_t}=\frac{t+1}{4t-2}. $$

Concatenate the two smaller matchings to see the inequality. Equality holds for neighboring endpoints. The ratio decreases with $t$, so the smaller block gives the largest fraction. With interleaved agreement classes, counting each class separately can overcount because their chords can cross each other.

## Formal scope

Lean splits at the first vertex, with recursion fuel equal to the word length. The bound is cross-multiplied. Supporting lemmas check the two words above. The experiment tries one rotation representative per balanced word and compares rational probabilities exactly.

## Further reading

[Enumeration of non-crossing pairings on bit strings](https://www.math.lsu.edu/~mahlburg/preprints/10.pdf) investigates total counts and their dependence on runs. The fraction using a specified edge is a different statistic.

[Lean statements and supporting proofs](../Chords/Colors.lean) · [Reproduce the experiments](../experiments/chords.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
