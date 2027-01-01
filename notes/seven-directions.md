# Seven directions, thirty-five volumes

**EE-292 · Extremal geometry in space**

> **Given seven nonzero vectors in three-dimensional Euclidean space, divide each by its length. Must some triple of the resulting unit vectors span a parallelepiped of volume at most 0.30202?**

## A lower certificate

Try these seven rows, with indices starting at one. Each row will be normalized separately.

```text
  61211  -77322   16566
   3077   -1665   99939
  84738   10580   52034
 -86266  -48526   14263
  -6575  -85233   51885
 -26141   84030   47494
 -63273   26114   72901
```

Numerical optimization suggested these directions. The smallest volume after rounding the coordinates comes from rows 2, 3 and 7. Nine triples give volumes below $0.303$. The experiment sorts all the squared values as fractions before displaying decimal approximations.

## Why integers help

For three rows $a,b,c$, compare

$$100000^2\det(a,b,c)^2 \quad\text{and}\quad 30201^2\|a\|^2\|b\|^2\|c\|^2.$$

Every comparison is strict in favor of the left side. This gives a lower threshold independent of floating-point tolerances. The universal question uses 30202 on the right. A bound on the **average** of these squares could miss the nine small triples entirely.

## Further reading

[Frames, Graphs and Erasures](https://arxiv.org/abs/math/0406134) considers reconstruction after coefficients are erased. Here the objective is geometric.

[Lean statements and supporting proofs](../Frames/Seven.lean) · [Reproduce the experiments](../experiments/frames.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
