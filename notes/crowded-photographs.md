# The fewest visible dots

**EE-166 · Discrete projections**

> **Runners with speeds 0 through n−1 start at arbitrary integer positions. In each frame t = 0,…,n−1 count each occupied position once. For some fixed ε > 0 and arbitrarily large n can the total count over the n frames be at most (5/8−ε)n²?**

## Crop the film

Write $b_i+it$ for the position of runner $i$. The number of dots saved by an occupied point containing $k$ runners is $k-1$, at most the number of pairs there. Each pair meets only once, giving the lower bound $n^2-\binom n2$ on visible dots.

Take $d=\lfloor(n-3)/2\rfloor$ for $n\ge3$, and let $b_i=di-i(i-1)$. Runners $i$ and $j$ meet at $i+j-1-d$. No three meet together. In the square of ordered pairs $(i,j)$, the camera misses two corner triangles, where the sum of the indices is too small or too large. Each triangle has legs $n/2+O(1)$ and contains $n^2/8+O(n)$ lattice points. Omitting the diagonal and dividing by two leaves $3n^2/8+O(n)$ recorded pairs.

At $n=8$ the numbers saved by frame are $2,2,3,3,4,3,3,2$. Thus 42 dots remain from a possible 64. The small search restricts adjacent differences $b_i-b_{i+1}$ to $[-2,n+1]$. The question allows starts outside that box.

## Further reading

[Algebraic Methods in Discrete Analogs of the Kakeya Problem](https://arxiv.org/abs/0812.1043) studies geometric incidence problems with lines and directions. Here the slopes and the times of observation are prescribed.

[Lean statements and supporting proofs](../Runners/Frames.lean) · [Reproduce the experiments](../experiments/runners.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
