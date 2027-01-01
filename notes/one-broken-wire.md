# One break, one reading

**EE-185 · Inverse resistor problems**

> **In an n by n square grid of unit wires, n ≥ 2, clamp the left column at voltage 1 and the right at 0. After one horizontal wire is removed, does the total current identify that wire up to horizontal and vertical reflection?**

## The experiment

Use coordinates $(x,y)$ from 0 to $n-1$, with $y=0$ at the top. Join horizontal and vertical neighbors by unit conductances. Hold the left column at 1 and the right column at 0. Every other vertex takes the average of its remaining neighbors. A cut at $(i,j)$ removes the wire from $(i,j)$ to $(i+1,j)$.

The meter reads the total current out of the left column. In the Lean file a positive integer $V$ replaces 1, so potentials can be given by integer tables. The reading is the current divided by $V$. These equations have rational solutions at unit voltage because the connected grid gives a nonsingular integer linear system on the free vertices.

With no cut the potential is $1-x/(n-1)$, which explains the silent vertical wires. Reflecting top to bottom preserves the boundary voltages. Reflecting left to right swaps the voltages, but subtracting the reflected potential from 1 restores the original boundary data and the total current.

## A three by three test

Remove the upper left horizontal wire. With $V=19$, the middle column reads $4,8,9$ from top to bottom. The left column supplies $(19-8)+(19-9)=21$ units.

Removing the middle left horizontal wire instead gives $3,2,3$ at $V=7$, with current 8. Thus the readings are distinct even though the experiment has access only to the sum. For larger grids, there are $\lfloor n/2\rfloor\lceil n/2\rceil$ positions to distinguish after the reflections.

## Further reading

[Determining the Resistors in a Network](https://epubs.siam.org/doi/abs/10.1137/0150055) studies recovery from boundary data. This test uses just one scalar.

[Lean statements and supporting proofs](../Panels/Meter.lean) · [Reproduce the experiments](../experiments/panels.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
