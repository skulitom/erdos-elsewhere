# Two ramps chosen one at a time

**EE-379 · Greedy approximation**

> **Take n steps of ±1, equally many of each, starting at height zero. For a set S of open interior times, take the least concave majorant of the points at S and both endpoints. Its score is the sum of horizontal length times squared slope over its segments. Choose the best single time, breaking ties arbitrarily, then the best distinct addition. For even n ≥ 4, does this pair always achieve at least 2(√2−1) times the maximum two-time score?**

## A tie with consequences

For `++-+-++-+--+-+--`, the [best single times](ramp-leverage.md) are $2,7,9,14$, each scoring $16/7$. Choosing 7 first gives a best partner at 14 and a score of $24/7$. Starting at 2 and adding 14 gives 4 instead. The ratio is $6/7$.

## Why this number?

For $i<j$ put $\rho(i,j)=\sqrt{i(n-j)/(j(n-i))}$. If the two positive single scores agree at $B$, inserting both points gives $2B/(1+\rho(i,j))$ by summing the three squared-slope contributions.

For $i<j<k$ the correlations multiply, $\rho(i,k)=\rho(i,j)\rho(j,k)$. If all three single scores tie and both neighboring correlations equal $x$, choosing the middle first gives ratio $(1+x^2)/(1+x)$ against choosing the ends. Completing the square gives minimum $2(\sqrt2-1)$. The question includes unequal single scores and configurations with redundant points.

## Further reading

[Distribution-free properties of isotonic regression](https://arxiv.org/abs/1812.04249) connects monotone fitting to hulls of random walks.

[Lean statements and supporting proofs](../Ramps/Greedy.lean) · [Reproduce the experiments](../experiments/ramps.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
