# Mean squared distance

**EE-090 · Geometric inequalities**

> **A nonempty finite list of planar vectors of length at most one has sum zero. Can we reorder it so that the average of the squared distances from the origin after each step, including the final return, is at most 2/3?**

## Two shapes to compare

If all arrows can be paired with their negatives, take the pairs in succession. Every other vertex is zero and the intervening ones have squared length at most one.

Now take three unit vectors separated by angles of $120$ degrees. Whatever order is chosen, the first vertex has length one. The second is the negative of the final step and also has length one. The last vertex is zero, so the average is $2/3$. Lean checks the three-step identity for any unit vectors summing to zero.

## A recurrence for exact search

For a remaining multiset $R$ the current vertex has to be $-\sum R$. Charge its squared length now, then choose the next arrow. With $E(\varnothing)=0$,

$$ E(R)=\left\|\sum R\right\|^2+\min_{v\in R} E(R\setminus\{v\}). $$

This counts the initial zero instead of the final zero. The two conventions give the same total. The experiment uses coordinates from $\{0,\pm3,\pm4,\pm5\}$, keeping nonzero vectors of length at most five, then divides by five. All comparisons can be made on integers.

## Further reading

[On the Power of Linear Dependencies](https://www.renyi.hu/~barany/cikkek/steinitz.pdf) discusses worst-prefix bounds. Here we minimize a sum of squared distances.

[Lean statements and supporting proofs](../Arrows/Energy.lean) · [Reproduce the experiments](../experiments/arrows.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
