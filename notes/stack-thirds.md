# Two mistakes at the thirds

**EE-315 · Enumerative combinatorics**

> **On permutations of 0,…,n−1 let S be a stack pass. Read left to right. Before pushing a card, pop all smaller cards from the top to the output. Empty the stack to the output at the end. Let T be S conjugated by reversing and replacing x by n−1−x. Score a deck by the product of its numbers of preimages under S and T. Among decks with exactly two adjacent descents, is a maximum for every n ≥ 6 obtained from the identity by swapping the adjacent pairs starting at positions ⌊n/3⌋ and n−⌊(n+1)/3⌋, counted from one?**

## A compromise between two directions

At $n=8$ the proposed deck is $02135467$. It has 52 ordinary preimages and 24 mirrored preimages. The reflected deck has those counts reversed. At nine, $013246578$ achieves 143 from each side.

| Cards | 6 | 7 | 8 | 9 | 10 |
|---|---:|---:|---:|---:|---:|
| Best product | 4 | 81 | 1248 | 20449 | 298116 |

There can be ties outside the proposed family. At six, both $021435$ and $031425$ earn four.

## Searching farther within a family

For a target $v$ let $F(v)$ count ordinary preimages. If the last card is not the largest then $F(v)=0$. Otherwise remove the largest and sum $F(L)F(R)$ over all ways to split the remaining list into a prefix and suffix. This follows by locating the largest card in the input. Take $F(\varnothing)=1$.

For a deck formed by two disjoint adjacent swaps, the two subdecks after splitting still have this form with zero, one or two swaps after relabeling in order. A split inside a swapped pair simply removes that inversion in both subdecks. The restricted calculation uses this smaller state space.

## Further reading

[Defant, Preimages under the Stack-Sorting Algorithm](https://arxiv.org/abs/1511.05681) develops methods for counting preimages of a permutation.

[Lean statements and supporting proofs](../Stacks/Twins.lean) · [Reproduce the experiments](../experiments/stacks.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
