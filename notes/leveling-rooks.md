# Which rooks are hardest to spread out?

**EE-597 · Optimal assignment**

> **Place n rooks on an n by n board, one per row and column. Each rook sends out n units, one for each of n distinct destinations. Every square must receive one unit. A unit can stay put or move one king step at a time, at cost one per step. For n ≥ 4, is the minimum total cost at most n⌊n²/4⌋, with equality exactly when the rooks lie on one of the two long diagonals?**

## Why a diagonal costs so much

At side four, label each destination with the row of the rook that supplies it, counting from zero. The two boards below are optimal shipments for the diagonal and for the placement with the two middle rooks exchanged.

```text
0 0 1 2        0 0 1 1
0 0 1 2        0 0 1 1
1 1 2 3        2 2 3 3
3 2 3 3        2 2 3 3
cost 16        cost 12
```

To see why the first cannot improve, put $N=n-1$ and assign the square $(x,y)$ the height

$$g(x,y)=\min\{\max(x,y),\max(N-x,N-y)\}.$$

Each king move changes this by at most one, just as in [EE-593](kings-cube.md). Every shipment therefore costs at least the sum of the heights at the destinations minus the sum at the origins, counting each rook $n$ times. The identity

$$2g(x,y)=N+|x-y|-|x+y-N|$$

makes the destination sum $n^2N/2$ by reflection. A diagonal rook at $(i,i)$ starts at height $\min(i,N-i)$. Subtracting gives $n\lfloor n^2/4\rfloor$.

## Sort the destinations

Order squares by increasing $x+y$, breaking ties arbitrarily. Give the first $n$ to rook zero, the next $n$ to rook one, and so on. If $2i<N$, the group of rook $i$ lies in $2i\le x+y\le N$. Indeed, only $i(2i+1)\le in$ squares have sum below $2i$, and the lower triangle including its boundary contains $n(n+1)/2$ squares.

In that strip the distance from $(i,i)$ is $\max(x,y)-i$, exactly the gain in height. Reflect for $2i>N$. When $2i=N$ the middle group is the entire opposite diagonal, again giving equality. Reflecting one coordinate handles the other rook diagonal. What remains is a strict improvement for **every** other permutation.

## The search checks its own answers

For any fixed placement, start with each rook serving its own row. An arrow $i\to j$ records the cheapest change in cost for transferring one of $i$'s destinations to $j$. A negative cycle lets us improve while keeping all quotas. At termination, prices $p_i$ certify that every destination is assigned to a minimizer of distance minus price. Restoring $n\sum_i p_i$ gives a lower bound equal to the computed bill.

| Side | Cheapest placement | Most expensive | Number tied at the top |
| --- | ---: | ---: | ---: |
| 3 | 6 | 6 | 6 |
| 4 | 12 | 16 | 2 |
| 5 | 20 | 30 | 2 |
| 6 | 31 | 54 | 2 |
| 7 | 46 | 84 | 2 |
| 8 | 66 | 128 | 2 |

The experiment counts all boards, using rotations and reflections to save work. [EE-445](rook-step.md) studies another way to measure the unevenness of rook placements. In [EE-598](leveling-minimum.md), the destinations lie on a circle and units may split.

## Further reading

[The Hungarian method for the assignment problem](https://doi.org/10.1002/nav.3800020109) treats the assignment problem. Repeating each supply point n times gives that formulation here.

[Lean statements and supporting proofs](../Leveling/Rooks.lean) · [Reproduce the experiments](../experiments/leveling.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
