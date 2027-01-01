# Three unavoidable ties

**EE-188 · Electrical network identification**

> **In an n by n grid of unit wires with n ≥ 3, measure conductance between the upper left corner and one noncorner vertex on the right side. Can the second contact be chosen so that after one wire is removed the reading identifies it, except for the two wires incident to each of the three uncontacted corners?**

## One fixed pair of contacts

Take vertices $(x,y)$ with coordinates from 0 to $n-1$, top left $(0,0)$. Join nearest horizontal and vertical neighbors by wires of conductance one. Hold $(0,0)$ at 1 and $(n-1,j)$ at 0. Every other vertex averages its remaining neighbors. Read the current leaving the first contact.

An uncontacted corner has degree two. After deleting either incident edge, the corner takes the potential of its only remaining neighbor, so that last wire carries no current. As far as the rest of the grid is concerned both deletions simply remove the corner. There are three disjoint pairs of such wires.

## A tie with different potentials

For $n=3$ and $j=1$, scale the first contact to 89. Deleting the top right horizontal wire gives this table.

```text
89 64  0
58 39  0
46 34 17
```

Deleting the uppermost wire on the right side instead changes only the upper right potential, from 0 to 64. Both readings equal $56/89$. In the same setup, removing the horizontal wire immediately left of the second contact gives $80/137$.

The program fixes the contacts **before** comparing all deletions. It groups readings as exact fractions. Replacing conductance by its reciprocal preserves exactly the same ties.

## Further reading

[Layering boundary graphs and networks](https://arxiv.org/abs/1601.00247) studies recovery of networks from boundary measurements. Here only two vertices serve as contacts.

[Lean statements and supporting proofs](../Panels/Tip.lean) · [Reproduce the experiments](../experiments/panels.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
