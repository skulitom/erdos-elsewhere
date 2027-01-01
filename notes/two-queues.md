# The same queue both ways

**EE-104 · Scheduling**

> **There are n spaces numbered from zero. In arrival order each driver parks at the first free space at or above their preference. Sorted preferences pᵢ satisfy pᵢ ≤ i, indexing from zero. Can the drivers be ordered so that in both that order and its reverse the sum of squared extra distances is at most twice ∑(i−pᵢ)²?**

## Start at either end

Take preferences $0,0,1$. The two cars preferring zero both have to beat the third car for a cost of two. This cannot happen in both directions. When a zero-preferring car arrives last it drives two spaces, giving a cost of four. The factor two really is needed.

For a general input the sorted order has cost $\sum_i(i-p_i)^2$. It minimizes cost over all assignments. If $a\le b$ are assigned to $y>x$ in that order, then uncrossing the assignments saves $2(b-a)(y-x)$ and both new spaces are still legal. The sorted queue realizes the uncrossed assignment.

## Interlace the ranks

Number drivers by increasing preference, breaking ties arbitrarily. Try the even ranks in descending order followed by the odd ranks in ascending order. At preferences $0,0,1,2,3$ this reads $3,1,0,0,2$. The forward delays are $0,0,0,2,2$, with total cost eight. Running the list backward gives $0,0,1,2,1$, with total cost six. The benchmark is four.

Here is one reason to split at every other rank. If $k=\max_i(i-p_i)$, no single driver in either direction travels more than $2k$. Consider the moment rank $i$ arrives. Give every lower rank priority by adding any that are still absent. This can only move the first free space forward. By the order independence of the occupied set, those lower ranks may park first, filling $0,\ldots,i-1$. Among the higher ranks already present there is only one parity. At most $k$ of them have rank at most $i+2k$, and all later ranks prefer spaces above $i+k$. Thus some space from $i$ to $i+k$ is free, even on an extended street.

This bound on the largest delay alone does not control the required sum of squares when only a few sorted delays are large. The question allows any queue.

## Further reading

[Statistics on ℓ-interval parking functions](https://arxiv.org/abs/2507.07243) studies parking with a limit on how far a car may travel from its preference.

[Lean statements and supporting proofs](../Parking/Pairs.lean) · [Reproduce the experiments](../experiments/parking.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
