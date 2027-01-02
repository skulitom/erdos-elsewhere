# An extra row changes the period

**EE-469 · Polygonal dynamics**

> **Cut [0,m]² by x+y ≤ 2m−k. From an exterior point reflect through the vertex for which the directed line from the point to the vertex puts every other vertex strictly on the left. Repeat. Take integers m ≥ 2, k = 1 and start at (m+1/4, j+1/2) for an integer 0 ≤ j < m. Is the least positive return time 8m−2 if m and j have the same parity, 16m−14 if m is even and j odd, and 16m²−12m−6 otherwise?**

## Five possible mirrors

Name the vertices $A,B,C,D,E$ in counterclockwise order from $(0,0)$. Write $a=m$, $b=m-k$. At $C=(a,b)$ the two neighboring vertices lie to the left just when $x>a$ and $x+y<a+b$. Convexity handles the remaining vertices. Cycling the same test gives the five cases in Lean.

Multiplying all coordinates by four makes every reflection integral. The horizontal coordinate stays odd and the vertical coordinate stays two modulo four. Thus neither a horizontal, vertical nor diagonal side line can be hit. Reflecting an exterior point through the support vertex leaves it exterior.

## A return word

At $m=2,j=0$ the fourteen pivots are

```text
C D E A B D A B E A C E A B
```

The sum of the even-numbered pivots equals the sum of the odd-numbered ones. This explains closure once the itinerary is known. Showing that the right vertex remains eligible at each step is the harder part of using such words for a whole family.

## Further reading

[Outer Billiards, Arithmetic Graphs, and the Octagon](https://arxiv.org/abs/1006.2782) explores polygonal outer billiards on a different table. The clipped squares here have integral vertices.

[Lean statements and supporting proofs](../Orbits/Side.lean) · [Reproduce the experiments](../experiments/orbits.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
