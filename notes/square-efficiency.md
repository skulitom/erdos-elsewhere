# How much area per vertex?

**EE-301 · Extremal geometry**

> **Choose n ≥ 3 vertices from the four corners of [−1,1]², allowing repetitions. Close the chain. In each round simultaneously move each vertex to the midpoint with its successor. For each t ≥ 0, is the maximum signed area after t rounds divided by n, over all choices including n, attained by going once counterclockwise with m copies of each corner in succession for some m ≥ 1?**

## Eliminate a whole coordinate

Write $x,y$ for the two lists of signs. At time zero twice the signed area is $\sum_i(x_{i-1}-x_{i+1})y_i$, even if the edges cross. Let $S$ shift a list by one place. Applying $(I+S)/2$ to both coordinates transfers $(2I+S+S^{-1})/4$ to one side of this scalar product. All these operators commute.

So start with $d_i=x_{i-1}-x_{i+1}$ and apply $d_i\gets d_{i-1}+2d_i+d_{i+1}$ simultaneously $t$ times. The optimal $y$ takes the signs of the result, with either choice at zeros. The exact optimum for this $x$ is $\sum|d_i|/(2n4^t)$. This cuts an enumeration of $4^n$ corner lists down to $2^n$ sign lists before exploiting rotations.

## Where the scale changes

Among uniform laps with $m\le 12$ the first winning block sizes are

| Rounds | 0 | 1 | 2–4 | 5–9 | 10–15 |
|---|---:|---:|---:|---:|---:|
| Best $m$ | 1 | 1 or 2 | 2 | 3 | 4 |

At round two the ordinary four-corner square has efficiency $1/4$. Doubling every corner gives $7/16$. Can a mixture of short and long visits do better? [EE-302](square-crossover.md) keeps the number of vertices fixed.

## Further reading

[Schwartz, The Projective Heat Map](https://www.math.brown.edu/reschwar/Papers/heat2.pdf) introduces the midpoint iteration and its Fourier analysis before developing a projective analogue.

[Lean statements and supporting proofs](../Chasing/Efficiency.lean) · [Reproduce the experiments](../experiments/chasing.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
