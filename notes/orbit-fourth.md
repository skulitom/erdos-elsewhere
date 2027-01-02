# The fourth difference

**EE-472 · Arithmetic dynamics**

> **Cut [0,m]² by x+y ≤ 2m−k. From an exterior point reflect through the vertex for which the directed line from the point to the vertex puts every other vertex strictly on the left. Repeat. Put k = 2 and m = 9+4r for an integer r ≥ 0. Starting at (m+1/4, 1/2), is the least positive return time exactly 22916 + 61384r + 75680 C(r,2) + 44608 C(r,3) + 10240 C(r,4), where C denotes a binomial coefficient?**

## A difference table

The first six return times for this subsequence give

```text
22916   84300   221364   478716   911204   1583916
  61384   137064   257352   432488   672712
    75680   120288   175136   240224
      44608   54848   65088
        10240   10240
```

The first five entries determine the displayed candidate. Every subsequent return provides another check. Extrapolating backward by one step fails. At side five the orbit closes in 2988 steps, whereas the polynomial at $r=-1$ gives 2844.

## Why degree four might be possible

The proposed excursion in [EE-471](orbit-escape.md) would place these orbits in a box with side proportional to $m^2$. There are only order $m^4$ quarter-lattice points in such a box. The formula predicts a positive fraction of this scale even though each move is determined by just five possible pivots.

## Further reading

[Outer Billiards, Arithmetic Graphs, and the Octagon](https://arxiv.org/abs/1006.2782) explores polygonal outer billiards on a different table. The clipped squares here have integral vertices.

[Lean statements and supporting proofs](../Orbits/Fourth.lean) · [Reproduce the experiments](../experiments/orbits.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
