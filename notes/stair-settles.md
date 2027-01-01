# When do the corners settle?

**EE-231 · Hilbert functions**

> **In a two-variable monomial ideal, write the minimal generators as exponent pairs, starting on the y-axis and ending on the x-axis. Each step increases x by 1 or 2 and decreases y by 1 or 2. Write a(k) for the number of minimal generators of the kth power and n = a(1) ≥ 3. Is a(k+2) + a(k) = 2a(k+1) for every k ≥ 2n − 5?**

## A small delay

Use the digits $0,1,2,3$ for the four possible (rise in $x$, drop in $y$) pairs $(1,1),(1,2),(2,1),(2,2)$ in that order. To multiply, add exponent pairs and discard repetitions and every point dominated coordinatewise by a smaller one.

For $213$ the counts start $4,7,11,16,21,26$. The increments $3,4,5,5,5$ give the cutoff $3$. Insert another step of type $3$ between the $2$ and the $1$, and the counts become

$$5,\ 9,\ 13,\ 18,\ 24,\ 31,\ 38,\ 45,\ 52,\ 59.$$

Here the first two increments agree, then change again. A single vanishing second difference is a poor stopping rule.

## Tracking the final change

The general test family has one $2$, then $n-4$ copies of $3$, then $13$. Each insertion appears to buy two more steps before linear growth. The finite experiment checks all words and observes only the prefix ending at power $2n$. A uniform argument must also rule out arbitrarily late changes.

## Further reading

[Minimal generating sets of large powers of bivariate monomial ideals](https://arxiv.org/abs/2503.21466) studies the eventual structure of these powers.

[Lean statements and supporting proofs](../Stairs/Settle.lean) · [Reproduce the experiments](../experiments/stairs.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
