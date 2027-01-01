# Two octagons, one bag

**EE-217 · Inverse problems for friezes**

> **Starting from (1,0),(0,1), repeatedly insert the sum of two consecutive vectors between them. Record all pairwise absolute determinants as a multiset. Can arbitrarily many rows give exactly the same multiset while their cyclic lists of determinants between each vertex’s two neighbors are pairwise different up to rotation and reversal?**

## The polygon hiding in a row

Start with $(1,0),(0,1)$. A move inserts the sum of two consecutive vectors between them. Number the gaps from zero at each step. Insertion never uses the gap from the last vector back to the first. For each unordered pair write down its absolute determinant $|ad-bc|$ for vectors $(a,b),(c,d)$.

The vectors stay in increasing angular order. Consecutive determinants stay one, by bilinearity. Regard the list as vertices in cyclic order. The closing edge also has weight one, and each new vertex has weight one to each parent. Any other weight to it is the sum of the old weights to the parents. This is the ear insertion rule for a Conway–Coxeter frieze.

At each vertex write the weight between its two neighbors. Call this cyclic list the profile. It records the number of incident triangles. A 1 marks an ear, and removing the ear subtracts 1 at the two neighboring vertices. This recovers the triangulation inductively, so comparing profiles up to rotation and reversal is a convenient way to compare shapes.

## The first twins

Try the two gap lists $0,1,2,3,4,3$ and $0,1,2,3,3,2$. Starting at the first vertex the profiles are

```text
1 2 2 3 1 3 1 5
1 2 3 1 4 1 2 4
```

Only one has a 5, so no symmetry relates them. Yet both bags have thirteen ones, five twos, five threes, two fours, two fives and one seven. The experiment keeps a representative of each cyclic profile only after generating all rows of the required size.

## Further reading

[Subpolygons in Conway–Coxeter frieze patterns](https://arxiv.org/abs/2003.14208) uses weights on polygon edges and diagonals satisfying Ptolemy relations.

[Lean statements and supporting proofs](../Friezes/Twins.lean) · [Reproduce the experiments](../experiments/friezes.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
