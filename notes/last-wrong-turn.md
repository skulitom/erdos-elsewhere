# One turn facing the other way

**EE-304 · Random polygons**

> **Choose n vertices independently and uniformly from the corners of [−1,1]² and close the chain. Simultaneously take midpoints with cyclic successors for ⌊q n²/8⌋ rounds. Let p(n,q) be the chance that determinants of consecutive edge pairs include both signs. Does e^(3π²q/16) p(n,q) tend to a finite positive limit as integers q grow, taking n sufficiently large depending on q?**

## Area can be misleading

At round five the [eight-corner chain](area-reversals.md) has positive signed area, yet seven of its eight local turns are negative. Signs are read from determinants of the incoming and outgoing edge. A zero supplies neither sign.

## A rate to test

The amplitude multiplier at frequency $j$ is $|\cos(\pi j/n)|$ per round. With $q$ fixed, the second frequency relative to the first therefore tends to $\exp(-3\pi^2 q/16)$. The first mode alone traces an ellipse or a segment. A very thin ellipse might let the second mode decide the sign at a few vertices. Does the chance of being thin enough have exactly this order, with a limiting constant?

The question asks for a constant $L>0$ such that for every tolerance, all large $q$ and then all sufficiently large $n$ give a scaled probability within that tolerance of $L$. Finite alphabets allow exact degeneracies at any fixed length. Here are counts from the same 2,000 draws within each row, computed using integer edge differences.

| $n$ | $q=1$ | 2 | 3 | 4 |
|---|---:|---:|---:|---:|
| 16 | 1307 | 250 | 47 | 30 |
| 32 | 1372 | 290 | 45 | 7 |
| 64 | 1399 | 254 | 47 | 8 |

## Further reading

[Schwartz, The Projective Heat Map](https://www.math.brown.edu/reschwar/Papers/heat2.pdf) introduces the midpoint iteration and its Fourier analysis before developing a projective analogue.

[Lean statements and supporting proofs](../Chasing/Corners.lean) · [Reproduce the experiments](../experiments/chasing.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
