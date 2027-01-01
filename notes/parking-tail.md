# Who pays for the traffic?

**EE-101 · Extremal probability**

> **On spaces 0 through n−1, each of n drivers parks at the first free space at or above their preferred number. Assume the sorted preferences satisfy pᵢ ≤ i, indexing from zero. Write D = ∑(i−pᵢ). With uniform random arrival order, is the expected sum of distances driven beyond the first t extra spaces per driver at most ∑ from j=t+1 to D of (1−t/(j+1)), for every integer t ≥ 0?**

## A charge that depends on the order

The sorted condition ensures that every driver parks. In sorted order the car of rank $i$ takes space $i$. Swapping two successive arrivals leaves the occupied set unchanged. If their first free choices differ, each gets that choice in either order. If they coincide, the same two spaces are filled. Thus the total distance is $D$ for every order.

Charge $(d-t)_+=\max(d-t,0)$ for a drive of length $d$. Take preferences $0,0,1,2$. Arriving in that order gives distances $0,1,1,1$. In order $0,1,2,0$ they are $0,0,0,3$. At $t=1$ the bills are zero and two.

## Where the proposed answer comes from

Write $C_j$ for the expected charge on $j+1$ spaces with two zeros followed by $1,\ldots,j-1$, and put $C_0=0$. Set $g(i)=(i-t)_+$. Whichever car arrives last gets the final space. If it wants zero, all the earlier drivers are lucky. If it wants $i>0$, only the initial chain on spaces $0$ through $i$ can incur any earlier charges. Its induced order is uniform. Thus

$$ (j+1)C_j=2g(j)+\sum_{i=1}^{j-1}(g(j-i)+C_i). $$

Subtract the recursion one step earlier. This gives $(j+1)(C_j-C_{j-1})=2g(j)-g(j-1)$, which equals $j+1-t$ for $j>t$ and zero otherwise. Summing gives the proposed bound. For $D=0$ no car moves.

A positive answer would also maximize the expected sum of **squared** distances at a given $D$, allowing the street size to vary. For integer $d$, its square is $d+2\sum_{t=1}^d(d-t)$. The same idea works for any convex charge vanishing at zero, using its nonnegative second differences as weights.

The experiment deletes the last driver recursively and counts every delay with multiplicity. The order independence of the occupied set makes this possible without keeping all arrival histories.

## Further reading

[Probabilizing Parking Functions](https://arxiv.org/abs/1611.09821) studies random parking functions. Here we fix the multiset of preferences before randomizing the arrival order.

[Lean statements and supporting proofs](../Parking/Squares.lean) · [Reproduce the experiments](../experiments/parking.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
