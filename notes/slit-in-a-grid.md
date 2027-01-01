# A slit from the top

**EE-186 · Extremal network geometry**

> **In an n by n grid of unit wires clamped at 1 on the left and 0 on the right, remove k horizontal wires, 1 ≤ k < n. Is the least total current achieved by cutting the first k rows from the top along a single division between the two central columns, choosing either central division for odd n?**

## How to cut the panel

Use coordinates $(x,y)$ from 0 to $n-1$, with $y=0$ at the top. Join horizontal and vertical neighbors by unit conductances. Hold the left column at 1 and the right column at 0. Every other vertex takes the average of its remaining neighbors. A cut at $(i,j)$ removes the wire from $(i,j)$ to $(i+1,j)$.

The meter reads the total current out of the left column. In the Lean file a positive integer $V$ replaces 1, so potentials can be given by integer tables. The reading is the current divided by $V$. These equations have rational solutions at unit voltage because the connected grid gives a nonsingular integer linear system on the free vertices.

There is always an intact row because $k<n$. All vertical wires remain, so every vertex has a route to that row. The proposed break uses column index $\lfloor(n-1)/2\rfloor$ and rows 0 through $k-1$.

## Four rows

For the two-wire slit the following integer potential table solves the averaging equations. The missing links are between the two inner columns in the first two rows.

| Left | Inner | Inner | Right |
| ---: | ---: | ---: | ---: |
| 87 | 82 | 5 | 0 |
| 87 | 77 | 10 | 0 |
| 87 | 62 | 25 | 0 |
| 87 | 59 | 28 | 0 |

The two surviving bridges carry $37+31=68$. The reading is $68/87$. Cutting rows 1 and 3 instead gives $80/91$. Moving the slit to the left clamp gives $2099/2482$. Both changes let more current through.

The experiment reduces a proposed set of $k$ deletions to a linear system of size $k$, reusing the same inverse for the intact grid. It also solves the displayed examples directly.

## Further reading

[Explicit Rayleigh's Principles for Resistive Electrical Networks](https://arxiv.org/abs/2411.02111) discusses how voltages and resistances change under deletion of edges.

[Lean statements and supporting proofs](../Panels/Slit.lean) · [Reproduce the experiments](../experiments/panels.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
