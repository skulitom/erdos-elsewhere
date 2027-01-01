# How many upsets preserve uniform play?

**EE-293 · Regular tournament games**

> **A tournament matrix A has diagonal zero and opposite signs ±1 in each pair of off-diagonal positions. Call a probability vector p secure when Ap ≤ 0 entrywise. Suppose n = 2m+1 with m ≥ 3 and every row sum is zero. Call an unordered pair good if negating both entries of that pair leaves a secure vector uniform on some nonempty subset. If more than m(n−4) pairs are good, must every pair be good?**

## A test using two players

Write $i\to j$ when $i$ beats $j$. Reverse that one result. Suppose the new secure vector is uniform on $S$ and use the indicator of $S$ to compute scores. Every score on $S$ must be zero by skew symmetry and security. Thus $|S|$ is odd, and all scores outside are negative odd integers.

The sum of all scores was zero before the reversal for every indicator. It can now be at worst $-2$, and $S$ cannot be the whole set. Exactly two moves have disappeared. They are $i$ and a move $k$ beating $i$. Indeed a move outside other than $i$ must beat the other excluded move to have negative score against $S$.

## Count by original winner

Against every third move, $i$ and $k$ must have opposite results to keep that third move's row sum zero on the remaining set. Conversely, such a $k$ works for every overturned win of $i$. Thus the count is a multiple of $m$. At order nine the experiment enumerates 46,144 regular matrices with the wins of move zero fixed by relabeling. The question asks why a nonzero shortfall might have to involve at least four original winners.

## Further reading

[Computing Possible and Necessary Equilibrium Actions (and Bipartisan Set Winners)](https://arxiv.org/abs/2104.14317) examines how control over game entries can affect equilibrium actions.

[Lean statements and supporting proofs](../Equilibria/Uniform.lean) · [Reproduce the experiments](../experiments/equilibria.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
