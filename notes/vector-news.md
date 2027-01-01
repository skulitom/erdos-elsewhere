# How big is the news?

**EE-099 · Vector balancing and dissemination**

> **Let m run through powers of two. Place 2m planar vectors of Euclidean length at most one and total sum zero at the leaves of a perfect binary tree, in any order. The load is the greatest length of a sum below any node, leaves included. If B(m) is the worst possible minimum load over such lists, does m times (2 − B(m)) tend to 4?**

Give each fact in [EE-092](four-friends.md) a vector as in [EE-088](small-diameter.md). Number the callers from $0$ through $2m-1$. In round $j$, starting at zero, each caller phones the person whose binary label differs in bit $j$ alone, counting from the least significant bit. Both learn the union of their facts.

After $k$ rounds a caller knows the facts in a consecutive block of size $2^k$ starting at a multiple of $2^k$. These are precisely the leaf sets under the nodes, with the leaves read from left to right. Count a fact once even when several people know it.

## A rounding argument

Suppose an even-sized group has sum $S$. Give each vector weight $1/2$. Preserve the sum of the weights and the two coordinates of the weighted sum. While more than three weights are fractional, a nonzero linear dependence among the corresponding triples $(1,x,y)$ lets us move along a line until another weight hits zero or one.

The remaining fractional weights sum to an integer, either one or two if any remain. In the second case complement the fractional weights and undo the complement after rounding. For weights summing to one, let $X$ be the random vector they select, with mean $z$. Then

$$ \mathbb E\|X-z\|^2=\mathbb E\|X\|^2-\|z\|^2\le 1. $$

Some choice is within one of $z$. Rounding to that choice splits the group equally with both sums of length at most $\|S\|/2+1$. Recursing from zero gives $2-2/2^j$ at depth $j$. Stop at pairs, whose depth is $\log_2 m$. Singletons already have length at most one. Thus $B(m)\le 2-2/m$ for $m\ge2$.

## The stubborn pair

Take $m+1$ copies of $(m-1)/(m+1)$ and $m-1$ copies of $-1$ on a line. Two positive entries must form a pair, so $B(m)\ge 2-4/(m+1)$. This gives

$$ 2\le m(2-B(m))\le\frac{4m}{m+1}. $$

At $m=4$ a natural guess that the collinear obstruction is exact already fails. In units of $1/20$, take

$$ A=(8,0),\quad P=(13,15),\quad Q=(13,-15),\quad L=(-20,0) $$

with multiplicities $1,2,2,3$. Among the five rightward vectors two must share a pair. Their sum has squared length at least $666/400$, strictly above $(6/5)^2$. The order $A,P,L,Q,L,P,L,Q$ attains this lower bound for the list. Does this planar advantage persist on the scale $1/m$?

The experiment recursively tries every equal split, fixing the first index in the left half by symmetry. It also checks all 1,484 zero-sum multisets of size eight on a specified set of sixteen vectors. Lean states the missing direction of the limit as a uniform placement guarantee for every positive tolerance.

## Further reading

[Small subset sums](https://arxiv.org/abs/1502.04027) studies a prescribed size of subset of a zero-sum family. Here all the groups must fit together in a tree, and a group being split can have nonzero sum.

[Lean statements and supporting proofs](../Reunion/Messages.lean) · [Reproduce the experiments](../experiments/reunion.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
