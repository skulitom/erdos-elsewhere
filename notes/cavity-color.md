# One color of cavities

**EE-453 · Cubical geometry**

> **Inside an intact outer shell is an n by n by n array of cubes. Remove cells with no two sharing a face. Every remaining cell must reach the shell by face steps through remaining material. For every positive n, can a maximum number of removals be achieved with all removed cells having the same parity of x+y+z?**

## Five layers

Number the coordinates from 0 to 4. Begin by hollowing out all 63 sites of even coordinate sum. Fill these four back in.

```text
(1,2,1)   (1,2,3)   (3,1,2)   (3,3,2)
```

They let the other interior cells reach the shell. The script checks the paths by flooding from all solid sites on the six outside faces.

## Certifying the maximum

Branch on a still available site. Hollowing it rules out its six neighbors. Keeping it excludes just that site from the remaining candidates. A matching in the graph of available sites subtracts one possible removal per matched edge. Also prune if an interior solid site would have all six neighbors hollow. Together these tests rule out 60 holes without any restriction on the colors.

## Further reading

[High-dimensional holeyominoes](https://arxiv.org/abs/2104.04558) studies asymptotically many holes in connected unions of cubes. These questions fix a container or use periodic boundaries.

[Lean statements and supporting proofs](../Cavities/Color.lean) · [Reproduce the experiments](../experiments/cavities.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
