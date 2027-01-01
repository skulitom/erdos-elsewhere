# The smallest room for a period

**EE-255 · Tropical linear algebra**

> **Start with n scores equal to zero. For a fixed n by n matrix A with entries 0, 1 or 2, replace each score i by max over j of A(i,j) plus the old score j, then subtract the new minimum from every score. For p ≥ 2, can least eventual period p occur in dimension n exactly when there is a nonempty list of positive integers with sum at most n, least common multiple p and a common divisor greater than one?**

## Synchronizing the losses

Two circuits of lengths four and six can have rewards $1122$ and $112212$ in cyclic order, with every other entry zero. They have common mean $3/2$. Their combined score vector returns after twelve steps and no earlier.

In contrast, a two-cycle and a three-cycle with integer rewards cannot share a nonintegral mean. Could both contribute periods at an integral mean? Every edge worth two has a return edge worth at least zero. Such two-step walks constrain the dynamics when the best average is one.

## A proposed building block

For length $bm$ and common divisor $b$, start with $m$ copies of a one followed by $b-1$ twos. If $m>1$, move the second one one place earlier. This preserves the average while marking a phase. The script tests pairs of such blocks. The hard part is excluding unwanted shortcuts and explaining necessity even for matrices that have no visible block structure.

## Further reading

[Generalizations of Bounds on the Index of Convergence to Weighted Digraphs](https://arxiv.org/abs/1307.3716) studies optimal walks at growing lengths in weighted digraphs.

[Weak CSR expansions and transience bounds in max-plus algebra](https://arxiv.org/abs/1310.2475) derives transient bounds in the broader theory of max-plus matrix powers.

[Lean statements and supporting proofs](../Tropics/Period.lean) · [Reproduce the experiments](../experiments/tropics.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
