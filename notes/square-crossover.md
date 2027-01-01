# The last rival to a single lap

**EE-302 · Geometric dynamics**

> **Take 8m vertices at the corners of [−1,1]², repetitions allowed, and move each to the midpoint with its cyclic successor for t rounds. Compare one counterclockwise trip with 2m consecutive copies per corner to two such trips with m copies per visit. For every m ≥ 1 and integer t ≥ 0, if the single trip has at least as much signed area as the double, does it maximize signed area over all corner lists of that length?**

## The two clocks

The [area per vertex problem](square-efficiency.md) lets us pick a period. Fixing one changes the rules. At time zero one lap encloses area four and two enclose eight. Taking midpoints on a doubled periodic list is exactly the same as taking them on one period and repeating the result, so the double trip contributes twice the signed area from the smaller period.

Here are the first rounds when the single trip catches the double. Only these two competitors enter the table.

| Length | 8 | 16 | 24 | 32 | 40 | 80 |
|---|---:|---:|---:|---:|---:|---:|
| Round | 1 | 6 | 14 | 26 | 40 | 160 |

The entries suggest a time near $n^2/40$. For instance at length 16 the two signed areas, multiplied by $2\cdot4^t$, go from $8000$ against $8960$ to $31296$ against $30592$. A frequency of $k$ circuits per lap contributes an area factor $\cos^{2t}(\pi k/n)$, which makes a quadratic time scale natural. That observation leaves the main difficulty intact. A list using pieces of several different periods might be better than either regular one.

## Further reading

[Schwartz, The Projective Heat Map](https://www.math.brown.edu/reschwar/Papers/heat2.pdf) introduces the midpoint iteration and its Fourier analysis before developing a projective analogue.

[Lean statements and supporting proofs](../Chasing/Crossover.lean) · [Reproduce the experiments](../experiments/chasing.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
