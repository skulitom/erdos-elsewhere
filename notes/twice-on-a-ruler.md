# Use each distance at most twice

**EE-106 · Additive combinatorics**

> **Can two different finite sets of nonnegative integers, each starting at zero, have arbitrarily many marks, identical multisets of positive pairwise distances, and no distance used more than twice, without being reflections of each other?**

## Nine marks

Try the following two lists.

$$
\begin{aligned}
A&=(0,1,4,5,11,16,18,24,26),\\
B&=(0,1,6,7,11,14,22,24,26).
\end{aligned}
$$

The distance list has 36 entries in each case. An easy way to compare them is to list the distances used once and twice separately. Lean checks the permutation of the complete lists and the multiplicity bound for the first ruler. The second bound follows from equality of the lists.

For comparison, take $0,1,4,10,12,17$ and $0,1,8,11,13,17$. Each uses fifteen distances just once. Enlarging this example by a common integer scale keeps the number of marks fixed. Replacing each mark by a translated copy of the same short pattern repeats each of its internal distances at least six times.

## A search that stops early

Fix the two endpoints. Insert interior marks in increasing order. A new mark contributes one distance to each earlier mark and one to the right endpoint. Discard any partial ruler that already uses a distance three times. At the end represent a reflection class by its lexicographically smaller list.

The script stores three bits per distance. Each step adds at most two copies of any distance, so no addition before the rejection test can carry into a neighboring field. Since $n(n-1)/2$ readings have multiplicity at most two, only spans at least $n(n-1)/4$ need to be tried.

## Further reading

[Golomb Ruler](https://mathworld.wolfram.com/GolombRuler.html) describes the case in which every positive distance is distinct.

[The Structure of Homometric Sets](https://epubs.siam.org/doi/10.1137/0603035) studies sets with equal multisets of differences.

[Lean statements and supporting proofs](../Echoes/Twice.lean) · [Reproduce the experiments](../experiments/echoes.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
