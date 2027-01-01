# Red, blue, red, blue

**EE-091 · Colored vector balancing**

> **There are equally many red and blue arrows in the closed Euclidean unit disk in the plane. Their combined sum is zero. Can we order them, starting with red and alternating colors, so that every partial sum has length at most √2?**

## The colors need not balance separately

Take red arrows $(1,0),(-1,0)$ and blue arrows $(0,1),(0,-1)$. After the second step every legal order reaches a corner of the square $[-1,1]^2$. If the colors could be ignored, taking the two red arrows together would immediately return the walk to the origin.

## A bound from grouping

Arbitrarily pair each red arrow with a blue one. The pair sums have length at most two and sum to zero. Bergström's planar theorem applied after dividing by two gives an ordering of pairs with norm at most $\sqrt5$ after complete pairs. Going through each pair red first can add one to the bound at intermediate times. Closing this gap appears to require coordinating the pairing and the order.

## An exact experiment

Use the [same grid](walking-energy.md) as for the average-distance question. At each step choose a red arrow from the remaining first list, then swap the two lists for the next recursive call. The current position is determined by all remaining arrows together. Caching this minimum worst squared distance avoids recomputing the same order choices. The search includes examples with a nonzero total in each color.

## Further reading

[A matrix version of the Steinitz lemma](https://arxiv.org/abs/2308.10102) studies permutations within rows and bounds after complete columns. We also constrain intermediate sums within each pair.

[On the Power of Linear Dependencies](https://www.renyi.hu/~barany/cikkek/steinitz.pdf) gives the two-dimensional Euclidean bound used for the preliminary estimate.

[Lean statements and supporting proofs](../Arrows/Colors.lean) · [Reproduce the experiments](../experiments/arrows.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
