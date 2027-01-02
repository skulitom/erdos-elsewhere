# Three breaks in the alternating pattern

**EE-546 · Extremal combinatorics on words**

> **Read an ordered full binary tree left to right, writing a for each even-depth leaf and b for each odd-depth leaf, starting at depth zero. Let R(i) be b followed by i copies of ab. Let F(i,j,k) count trees spelling R(i)R(j)R(k) with the final letter deleted. For nonnegative integers i,j,k with i ≥ j+2, is F(i−1,j+1,k) strictly larger than F(i,j,k)?**

## Three places to start

Join the ends **before** deleting the final b. The three junctions between the blocks are the only neighboring equal letters. The distances from one junction to the next are $2i+1,2j+1,2k+1$. In the actual linear input there may be fewer equal pairs.

Some pair of siblings must be leaves. That gives a compulsory equal pair in the input. It is tempting to collapse any such pair and count recursively, but trees with several sibling pairs then get counted several times. Splitting at the root, as in [EE-545](parse-blocks.md), avoids this issue.

## Holding the length fixed

With $i+j+k=5$ there are twelve leaves. For the displayed order of each triple the counts are

| Triple | Parses |
| --- | ---: |
| (5,0,0) | 1 |
| (4,1,0) | 5 |
| (3,2,0) | 10 |
| (3,1,1) | 14 |
| (2,2,1) | 19 |

The proposed transfer is local in the three parameters. An injection would have to keep the parity record of every leaf outside the changed stretches.

## Further reading

[The Nonassociativity of the Double Minus Operation](https://cs.uwaterloo.ca/journals/JIS/VOL20/Huang/huang3.pdf) links tree parenthesizations to the parities of the leaf depths.

[Lean statements and supporting proofs](../Parses/Balance.lean) · [Reproduce the experiments](../experiments/parses.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
