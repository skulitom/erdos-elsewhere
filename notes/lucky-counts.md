# How many get their first choice?

**EE-102 · Log-concavity**

> **Permute n labeled drivers, each parking in the first free space at or above their preference on 0 through n−1. Assume their sorted preferences satisfy pᵢ ≤ i starting at zero. Let aⱼ count the orders in which exactly j drivers get their first choice. Must bⱼ = aⱼ / binomial(n,j) satisfy bⱼ² ≥ bⱼ₋₁ bⱼ₊₁ for 0 < j < n?**

## Fix the list, randomize the people

A driver is lucky if they park exactly where they wanted. At preferences $0,0,1,2$ there are two orders with one lucky driver, ten with two and twelve with three. Swapping the names of two drivers with equal preferences still counts as changing the order.

The normalization has a direct meaning. After dividing by $n!$, $b_j$ is the probability of $j$ successes divided by the number of possible sets of that size. It is the average mass of a particular set of lucky drivers.

## A stronger guess fails

For preferences $0,0,0,1,1,2,3,4$ the polynomial $\sum a_j x^j$ equals

$$ 12x(81+526x+1209x^2+1160x^3+384x^4). $$

The factor in parentheses has discriminant $-19911741440$. A polynomial with all roots real has nonnegative discriminant, by the product of squared differences. The script checks this sign with the integer determinant of the Sylvester matrix. The normalized coefficient sequence nevertheless satisfies all the proposed inequalities.

To compute the counts, branch on the identity of the last driver. Each remaining sublist parks on the original street. Whether the last driver is lucky is determined by that sublist alone, since swapping adjacent arrivals preserves the occupied set. So the new count polynomial is a sum of smaller ones, some multiplied by $x$. Such a sum needs more structure for a log-concavity argument.

Lean clears the binomial denominators. The factor on $a_j^2$ is $j(n-j)$, while the product of the two neighboring counts gets $(j+1)(n-j+1)$.

## Further reading

[Lucky cars and lucky spots in parking functions](https://arxiv.org/abs/2412.07873) studies drivers who obtain their preferred spaces and the positions they occupy.

[Lean statements and supporting proofs](../Parking/Lucky.lean) · [Reproduce the experiments](../experiments/parking.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
