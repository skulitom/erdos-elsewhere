# Two retained leaves change the order

**EE-367 · Extremal probability**

> **Start with one root. A schedule has m generations of type 2 and m of type 3 in any order. In type k each current vertex independently has k children with probability 1/k and none otherwise. Retain each vertex of the final level independently with probability p. For each m ≥ 1 and 0 < p < 1, is the probability of retaining exactly two vertices maximized by some schedule in which all type 2 generations are consecutive?**

## A genuine crossover

With $a,b,c$ the probabilities of zero, one and two retained leaves in a subtree, the update for $c$ under type 2 is $ac+b^2/2$. Under type 3 it is $a^2c+ab^2$. This accounts for a pair in one branch or a single leaf in each of two branches. The [other coefficients](branch-singleton.md) evolve independently of $c$.

For two generations the probability for 32 minus that for 23 is

$$ \frac{p^4}{24}(-12+20p-5p^2). $$

It is negative at one half and positive at four fifths. In contrast, for one retained vertex the order 32 always wins on the open interval.

## More generations

At $m=3$, enumeration suggests the following maximizers.

| $p$ | 0.1 | 0.3 | 0.5 | 0.8 |
|---|---|---|---|---|
| Order | 222333 | 322233 | 332223 | 333222 |

The question asks if one block of 2s is always enough, without assuming that its optimal location moves monotonically.

## Further reading

[Yaglom’s limit for critical Galton-Watson processes in varying environment](https://arxiv.org/abs/2005.10186) studies the final population conditional on survival.

[Lean statements and supporting proofs](../Generations/Pair.lean) · [Reproduce the experiments](../experiments/generations.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
