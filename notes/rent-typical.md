# The price of one more roommate

**EE-424 · Probabilistic combinatorics**

> **Roommate i gets room i. Their other rooms are ranked 1 to n−1 without ties. Nonnegative integer rents p, normalized by min p = 0, are fair if pᵢ−pⱼ ≤ the rank of j for i whenever j ≠ i. Let Eₙ be the expected number of fair vectors under independent uniform rankings. Does Eₙ₊₁/Eₙ converge to a number strictly between 3.55 and 3.60?**

## Count one row at a time

Fix a candidate rent vector. Write $m_j$ for the number paying $j$ and $W_i=\sum_{j\ge i}m_j$. A roommate paying $j$ can place only rooms of price at least $j-r$ in rank $r$. The home room and the $r-1$ earlier choices meet this bound already. Hence the probability that this row works is

$$ \prod_{r=1}^{j-1}\frac{W_{j-r}-r}{n-r}, $$

with a zero as soon as a choice becomes impossible. Rows are independent. Raise each probability to the corresponding $m_j$th power and multiply by $n!/\prod_j m_j!$ to count price assignments.

## Why that interval?

For a fixed finite histogram of proportions $p_j$ let $w_j=\sum_{i\ge j}p_i$. Taking logs per person in the histogram formula suggests maximizing

$$ -\sum_j p_j\log p_j+\sum_{j\ge1} w_{j+1}\log w_j. $$

A numerical search on eleven price levels gives a base near 3.56 after exponentiation. This heuristic neither controls the number of relevant levels nor justifies a limit of consecutive ratios. The experiment reports the finite means separately.

## Further reading

[Fully Polynomial-Time Approximation Schemes for Fair Rent Division](https://arxiv.org/abs/1807.04163) discusses envy-free solutions in rent division with general utility functions.

[Lean statements and supporting proofs](../Rents/Typical.lean) · [Reproduce the experiments](../experiments/rents.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
