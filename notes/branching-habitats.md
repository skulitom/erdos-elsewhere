# Two neighborhoods or a checkerboard?

**EE-399 · Spatial branching processes**

> **Label a cycle of 2m sites with m twos and m threes. Start one particle at a uniformly random site. At each generation a particle at k produces k children with probability 1/k and none otherwise. Each child moves to either neighbor with equal probability. All choices are independent. For every m ≥ 2 and t ≥ 2 is the probability of a nonempty generation t greatest with two contiguous blocks and least with alternating labels?**

## Same mean, different risk

The cyclic arrangement comes from [EE-337](single-drift.md) and the two reproduction laws from [EE-365](branch-correction.md). Every particle has expected offspring one. At a two it has variance one, at a three variance two. The motion itself has no drift.

Let $p_i(t)$ be the survival probability after $t$ generations from one particle at $i$, starting with $p_i(0)=1$. If $x=(p_{i-1}(t)+p_{i+1}(t))/2$, then

$$ p_i(t+1)=\frac{1-(1-x)^{k_i}}{k_i}. $$

Averaging over sites gives the objective. The averaging over neighbors comes **before** the power, because the children move independently.

## Four sites

In the blocked arrangement 2233, each particle sees one neighbor of each type. At time two, starting on a two gives $95/288$, starting on a three gives $1385/5184$. In the alternating arrangement 2323 the corresponding numbers are $5/18$ and $7/24$. Averaging gives a difference of $143/10368$.

For larger rings the experiment bounds each probability between multiples of $10^{-20}$. The update is increasing on the unit interval, so rounding the endpoints outwards at every step preserves the bounds. Comparing the resulting intervals distinguishes a genuine gap from floating-point noise.

## Further reading

[Global survival of branching random walks and tree-like branching random walks](https://arxiv.org/abs/1703.04499) gives background on survival in branching random walks.

[Lean statements and supporting proofs](../Confluence/Habitats.lean) · [Reproduce the experiments](../experiments/confluence.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
