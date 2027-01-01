# Where to put the second arrow

**EE-373 · Synchronizing automata**

> **On states 0,…,n−1, A adds 1 modulo n. For 2 ≤ d < n, B sends 0 and d to 1 and fixes all other states. A reset word sends all starting states to one common state. For n ≥ 5, is the largest shortest reset length over d equal to (n−1)(n−2)/2 plus one if n is even, attained at d = ⌊n/2⌋+1?**

## Deterministic moves with an unknown start

At $n=7,d=4$, B sends $\{0,1,4\}$ to 1. After the first B the possible states are $\{1,2,3,5,6\}$. Apply six As, which together rotate that set one place backwards. A second B leaves $\{1,2,5\}$. Another six As and a B give the singleton $\{1\}$.

The lengths found at the five choices $d=2,\ldots,6$ are $9,10,15,14,13$. The longest word needed is thus $BA^6BA^6B$.

## Certifying a minimum

Start a breadth-first search at all singleton destinations. A backward step replaces a subset by its preimage under A or B. The first depth reaching the full dial is the minimum reset length. At each smaller depth the search has already exhausted every possible preimage. The accompanying Lean examples check the words in the forward direction.

## Further reading

[Černý Conjecture](https://mathworld.wolfram.com/CernyConjecture.html) introduces the problem of bounding the shortest reset word.

[Lean statements and supporting proofs](../Resetting/Funnel.lean) · [Reproduce the experiments](../experiments/resetting.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
