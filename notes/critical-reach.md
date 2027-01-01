# The root farthest from help

**EE-372 · Zero localization**

> **Take the monic polynomial P whose roots are n distinct vertices of the regular 2n-gon of complex 2n-th roots of unity. Exclude the two choices that are themselves regular n-gons. Score P by the largest, over its roots, of the distance to the nearest zero of P′. For n ≥ 5 is the maximum score attained by indices 0, 1, 3, 5, …, 2n−5, 2n−4 in cyclic order starting at 1?**

## An almost regular set

Index zero denotes the complex number $1$. Increase the index by one at each counterclockwise step.

Begin with all the odd indices. Delete $2n-3$ and $2n-1$, inserting $0$ and $2n-4$. At $n=8$ the result is

```text
0, 1, 3, 5, 7, 9, 11, 12
```

Its widest gap lies between 12 and 0, yet in the numerical search the hardest roots to reach are at 5 and 7, across the circle from this gap. A nearby critical point need not come from the pair bounding the widest gap.

## Order of the optimizations

First hold a root fixed and minimize its distance over the critical points. Then maximize over roots. Swapping those operations would give a different statistic. The Lean statement compares the chosen witness root of the proposed arrangement against **each** root of a competing arrangement, using squared distances.

## Further reading

[On approximate Gauss-Lucas theorems](https://arxiv.org/abs/1706.05410) discusses the location of critical points relative to the original zeros.

[Lean statements and supporting proofs](../Critical/Reach.lean) · [Reproduce the experiments](../experiments/critical.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
