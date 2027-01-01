# Take the smaller drop

**EE-148 · Greedy algorithms**

> **Start with unit mass at zero on the nonnegative integers and repeatedly average neighboring masses. A greedy move takes a largest adjacent drop. Is there an ε > 0 such that for arbitrarily large t every greedy schedule, even with the best tie choices, attains at most 1−ε times the greatest possible center of mass after t moves?**

## A small but strict gap

An edge number means the site on its left. Compare these lists.

| Schedule | Moves |
| --- | --- |
| Optimal | `0 1 2 3 0 1 2 3 4 1 0 1 2 3` |
| Best greedy | `0 1 2 0 1 3 2 0 1 3 2 4 3 0` |

After the common first three moves the masses are $1/2,1/4,1/8,1/8,0,\ldots$. Taking edge three advances the center by $1/16$, whereas edge zero advances it by $1/8$. The first schedule accepts the smaller gain.

## How to check all tie choices

The finite search stores one path per resulting profile. This is enough because the available next moves and the payoff of any continuation depend only on the current profile. The restricted search branches over **all** edges attaining the largest drop.

Edges of zero drop can be omitted in the unrestricted search. Delete every idle move and append as many positive moves as necessary. A positive move always exists since there is a rightmost positive mass. The script compares the two optima in exact integer units at every step. Lean checks the two different immediate gains.

## Further reading

[Concentration and central limit theorem for the averaging process on ℤᵈ](https://arxiv.org/abs/2404.02351) studies random nearest-neighbor averaging. Here the sequence of edges is a choice.

[Lean statements and supporting proofs](../Sweeps/Greedy.lean) · [Reproduce the experiments](../experiments/sweeps.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
