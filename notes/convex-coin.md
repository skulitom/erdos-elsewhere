# The convex coin

**EE-049 · Shape constraints**

> **For n ≥ 1 let A be a subset of {0,…,n} containing n but excluding 0. Write P(x) for the probability that n independent tosses of a coin of bias x give a heads count in A. If P is convex on [0,1], must A consist of n alone?**

## Endpoint tests

Write $a_i$ for the indicator of acceptance. Convexity and the endpoints give $P(x)\le x$. Since $P'(0)=na_1$ and $P'(1)=n(1-a_{n-1})$, the first slope must be at most one and the last at least one. Thus for $n\ge2$ both neighboring bits vanish.

These tests are insufficient. With four tosses and $A=\{2,4\}$ the values at $1/4,1/2,3/4$ are $55/256,112/256,135/256$. The middle value exceeds the average of its neighbors.

## The next bit is almost convincing

For $n\ge4$ try $A=\{n-2,n\}$. Factoring $n(n-1)x^{n-4}$ from the second derivative leaves

$$ 2x^2-2(n-2)x(1-x)+\tfrac12(n-2)(n-3)(1-x)^2. $$

At $x=(n-2)/n$ this is $-2(n-2)/n^2$. The negative value in this factor tends to zero, which makes a coarse numerical test risky.

## Exact rejection certificates

Differentiate the Bernstein basis twice. The coefficients of $P''/[n(n-1)]$ in degree $n-2$ are $a_{i+2}-2a_{i+1}+a_i$. At $x=j/50$ the denominator can be cleared by multiplying by $50^{n-2}$. The script finds a strictly negative sample for every nontrivial remaining candidate through 20 tosses. One such sample disproves convexity. Passing the tests alone would give no proof of convexity.

Lean checks the midpoint obstruction and derives the chord inequality $P(x)\le x$ from convexity and endpoint values.

## Further reading

[Bernstein Polynomial](https://mathworld.wolfram.com/BernsteinPolynomial.html) gives the basis functions. Here their sum over the accepted indices is required to be convex.

[Lean statements and supporting proofs](../Curves/Convex.lean) · [Reproduce the experiments](../experiments/curves.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
