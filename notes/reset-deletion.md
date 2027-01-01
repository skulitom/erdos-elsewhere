# A button press goes missing

**EE-376 · Fault-tolerant automata**

> **On states 0,…,n−1, A adds 1 modulo n. For 2 ≤ d < n, B sends 0 to 1 and d to d−1 and fixes all other states. For n ≥ 4, is the shortest word sending all states to the same fixed destination even if any one letter is deleted of length 3n−5, attained by B(ABB)^(n−2)?**

## Opposite arrows

At $n=5,d=3$, B moves 0 to 1 and 3 to 2. The word BABBABBABB sends every state to 2. If a B in a double press is lost, the other B does the same work because B is idempotent. Losing an A joins consecutive runs of Bs. Losing the very first B leaves a rotation acting on a full set of possible starts.

The proposed word leaves one extra rotation available. A proof of minimality must also handle other patterns, possibly with far fewer double presses.

## Two sets of possible states

Let $U$ be the image with no deletion and $V$ the union of images after exactly one deletion so far. Start with the full set and the empty set. On reading letter $f$, update simultaneously by

$$ U'=f(U),\qquad V'=f(V)\cup U. $$

The old $U$ accounts for losing the new letter. A breadth-first search stops when the union is a singleton. This tests a stronger requirement than each deletion being some [reset word](reset-funnel.md).

## Further reading

[Černý Conjecture](https://mathworld.wolfram.com/CernyConjecture.html) introduces the problem of bounding the shortest reset word.

[Lean statements and supporting proofs](../Resetting/Deletion.lean) · [Reproduce the experiments](../experiments/resetting.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
