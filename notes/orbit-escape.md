# How far from a small table?

**EE-471 · Discrete geometry**

> **Cut [0,m]² by x+y ≤ 2m−k. From an exterior point reflect through the vertex for which the directed line from the point to the vertex puts every other vertex strictly on the left. Repeat. For integers 1 ≤ k < m start at (m+1/4, 1/2). Is the maximum of max(|x|,|y|) along the entire orbit at most 4m(m−1)−1/2, with equality exactly when k = 2 and m ≡ 1 mod 4?**

## A narrow starting strip

The distance of the starting point from the vertical side is only a quarter. Here are some record coordinates for a cut of two.

| Side | Time of first maximum | Point in quarter units |
| --- | --- | --- |
| 5 | 1539 | (19, 318) |
| 9 | 11781 | (35, 1150) |
| 13 | 42835 | (51, 2494) |

The horizontal coordinate in this table sits a quarter **inside** the vertical line through the start-side edge. The vertical coordinate is almost four times the area of the original square.

## How to test it

Compare the two absolute integer coordinates at every step until the first return, then divide the record by four. The question includes attainment when the congruence holds. It only asks about the specific starting point, since allowing arbitrary starts makes a bound depending solely on the table impossible. See [EE-469](orbit-side.md) for the support test.

## Further reading

[Outer Billiards, Arithmetic Graphs, and the Octagon](https://arxiv.org/abs/1006.2782) explores polygonal outer billiards on a different table. The clipped squares here have integral vertices.

[Lean statements and supporting proofs](../Orbits/Escape.lean) · [Reproduce the experiments](../experiments/orbits.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
