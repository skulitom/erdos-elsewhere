# One change of sign

**EE-477 · Random allocations**

> **Each of m labels independently chooses one of a boxes uniformly. Each box then independently chooses one of b bins uniformly, carrying all its labels together. All choices are independent. Write D(j) for the probability of exactly j occupied bins minus the corresponding probability with a and b exchanged. For 2 ≤ a < b and m ≥ 4, is there a cutoff h such that D(j) ≥ 0 up to h and D(j) ≤ 0 thereafter?**

## Comparing two experiments

A uniform random function on $m$ labels with $a$ possible values uses exactly $j$ values with probability

$$K_a(m,j)=S(m,j)\,(a)_j/a^m,$$

where $S$ counts set partitions and $(a)_j$ is a falling factorial. The final law is row $m$ of $K_a K_b$. The two transition matrices agree in either order on the first three rows. On the fourth the excess at one bin is

$$\frac{(a-1)(b-1)(b-a)}{a^3 b^3}.$$

## Why the signs matter

Since the differences sum to zero, a single crossing would imply that smaller-first always makes the final count stochastically smaller. It would also say that a single threshold test is as effective for distinguishing the orders from that count as **any** set of counts. There can be zeros between the two signs.

## Further reading

[Local limit theorems for finite and infinite urn models](https://arxiv.org/abs/math/0604397) studies distributions of occupancy counts. Here an intermediate allocation forces some labels to travel together.

[Lean statements and supporting proofs](../Mergers/Crossing.lean) · [Reproduce the experiments](../experiments/mergers.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
