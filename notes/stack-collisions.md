# Agreement across directions

**EE-316 · Probabilistic combinatorics**

> **Draw two independent uniform permutations of 0,…,n−1. Read left to right. Before pushing a card, pop all smaller cards from the top to the output. Empty the stack to the output at the end. Let A_n be the probability the two outputs agree. Let B_n be the agreement probability if the second operation is conjugated by reversing and replacing each x by n−1−x. Is B_n ≤ ρ^n A_n for all large n with some fixed 0 < ρ < 1?**

## A sum of squares

Write $f(v)$ and $g(v)$ for the numbers of preimages of $v$ under the ordinary and mirror operations. The denominator in both probabilities is $(n!)^2$. The two numerators are $\sum f(v)^2$ and $\sum f(v)g(v)$. Reflection permutes the entries of $f$ to give $g$, so their difference equals $\frac12\sum (f(v)-g(v))^2$. This proves the weak comparison $B_n\le A_n$.

| Cards | Same direction | Opposite directions | Ratio |
|---:|---:|---:|---:|
| 6 | 29,064 | 20,480 | 0.705 |
| 7 | 411,172 | 248,458 | 0.604 |
| 8 | 6,573,624 | 3,352,588 | 0.510 |
| 9 | 117,448,188 | 50,076,127 | 0.426 |

## Which decks matter?

At length three the ordinary output frequencies are five for $012$ and one for $102$. The mirror moves that singleton to $021$. At larger sizes [EE-315](stack-thirds.md) asks which targets with two descents contribute the most to the mixed count. Here all targets compete together, including entire classes of individually unlikely outputs.

## Further reading

[Defant, Fertility Monotonicity and Average Complexity of the Stack-Sorting Map](https://arxiv.org/abs/2003.05935) studies sorting times and numbers of preimages for the ordinary pass.

[Lean statements and supporting proofs](../Stacks/Collisions.lean) · [Reproduce the experiments](../experiments/stacks.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
