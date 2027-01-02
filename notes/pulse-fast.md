# How often should the shear switch?

**EE-505 · Switched linear systems**

> **Let A = ((1,1),(0,1)) and B = ((1,0),(−1,1)). Score a word by the absolute trace of its matrix product. For n ≥ 12 put t = 2⌊n/8⌋, adding 2 if the remainder on division by 8 is at least 2. Among all length-n words, does a maximum occur at alternating runs of A and B with lengths ⌊(i+1)n/t⌋ − ⌊in/t⌋ for i = 0,…,t−1?**

## A sharp turn between 25 and 26

Write the product in the displayed order. On column vectors the rightmost matrix acts first. Both shears have determinant one, so a score above two means one eigenvalue has modulus greater than one. Repeating that schedule makes an eigenvector grow. A larger score then gives a larger growth factor per period.

Read $444445$ as $A^4B^4A^4B^4A^4B^5$. It scores 3482. Give the player one more pulse and the prediction changes to $33343334$, scoring 4622. There can be ties. At length 18 both $333333$ and $5454$ score 322. At length 11 the rule gives 26 for $2333$, below the 28 from $56$.

## How to check every word without listing it

Put $J=ABA=BAB$. Then $J^2=-I$ and passing $J$ through a letter exchanges $A$ with $B$. Replace an alternating triple by $J$ and move it to the end. Repeat, keeping $j$ copies there. Cyclic trace allows a cut anywhere, with the letters moved past the end exchanged when $j$ is odd. Thus a singleton run in a remainder of length at least three can also be removed across the cut.

Once this stops, choose a cut at a switch. Runs have lengths at least two. Their number has the parity of $j$ because the last letter borders the first one with this possible exchange. A word with no switch even across the cut scores two. Remainders shorter than three score at most two as well.

Up to a sign and possibly a global exchange, the resulting product is a product of

$$C(r)=-A^rJ=\begin{pmatrix}r&-1\\1&0\end{pmatrix}.$$

In coordinates $(x-y,y)$ this becomes

$$D(r)=\begin{pmatrix}r-1&r-2\\1&1\end{pmatrix}.$$

Every entry is nonnegative. Keep products separately by total run length and parity of run count. If one product is at least another in all four entries, every continuation preserves that comparison. This cuts down the search substantially. Conversely, append $j$ copies of $ABA$ to any listed alternating schedule of total length $n-3j$ with the right parity. The score is attained by a real word. The script checks this reduction against all binary words through length 16.

## Further reading

[Joint spectral radius, Sturmian measures, and the finiteness conjecture](https://arxiv.org/abs/1501.03419) studies infinite products of pairs of matrices. This question asks for each finite horizon.

[Partitions of unity in SL(2, ℤ), negative continued fractions, and dissections of polygons](https://arxiv.org/abs/1710.02996) discusses the matrices C(r) used in the reduction.

[Lean statements and supporting proofs](../Pulses/Fast.lean) · [Reproduce the experiments](../experiments/pulses.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
