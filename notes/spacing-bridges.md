# Which bridges to keep?

**EE-187 · Discrete potential theory**

> **Cut a 2m by 2m unit grid between the middle columns, keeping k horizontal bridges there, 1 ≤ k < 2m. With voltage 1 on the left and 0 on the right, can total current be maximized by choosing row centers nearest the midpoints of k equal bands, breaking ties appropriately?**

## Rounding a continuous guess

Use coordinates $(x,y)$ from 0 to $n-1$, with $y=0$ at the top. Join horizontal and vertical neighbors by unit conductances. Hold the left column at 1 and the right column at 0. Every other vertex takes the average of its remaining neighbors. A cut at $(i,j)$ removes the wire from $(i,j)$ to $(i+1,j)$.

The meter reads the total current out of the left column. In the Lean file a positive integer $V$ replaces 1, so potentials can be given by integer tables. The reading is the current divided by $V$. These equations have rational solutions at unit voltage because the connected grid gives a nonsingular integer linear system on the free vertices.

Write $n=2m$. All cuts have $i=m-1$. Measure height from the outside of the top row, so row $y$ has center $y+1/2$. For the $j$th bridge, starting at zero, require

$$\left|y+\frac12-\frac{(2j+1)n}{2k}\right|\le\frac12.$$

This includes both choices when the target falls between row centers. Only **one** optimal rounding is requested. With four rows and two bridges both $(0,2)$ and $(0,3)$ satisfy the rounding test, yet their currents differ.

## Six rows, two bridges

The band centers are 1.5 and 4.5, so keep rows 1 and 4. The measured current is $38/51$, the largest of the fifteen possibilities. As a comparison, without any cuts the current is $6/5$.

For each size the experiment lists all subsets of the central wires, groups them by cardinality and compares the best rounded placement with the unrestricted maximum.

## Further reading

[Explicit Rayleigh's Principles for Resistive Electrical Networks](https://arxiv.org/abs/2411.02111) discusses how voltages and resistances change under deletion of edges.

[Lean statements and supporting proofs](../Panels/Bridges.lean) · [Reproduce the experiments](../experiments/panels.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
