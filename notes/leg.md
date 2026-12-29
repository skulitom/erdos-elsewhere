# The longest leg

**EE-017 · Tree metrics**

A courier has one delivery at each leaf of a finite tree with positive road lengths. Pick a starting leaf, visit every other leaf exactly once, then return to the start. A leg follows the unique path between consecutive deliveries, including the return leg. Internal junctions may be crossed freely.

The courier wants the **shortest possible longest leg**. Among tours that achieve this, let $L$ be the least total distance. Write $W$ for the sum of the lengths of all roads and $n\ge2$ for the number of leaves.

> **Is $L\le4W$ for every tree? If there are $n=2m$ leaves with $m\ge2$, is $L\le4mW/(m+1)$?**

For two leaves there is only one tour and it costs $2W$.

Without the limit on leg length, the shortest tour has length $2W$. Every road must be crossed in both directions. Conversely, walk around the tree in depth-first order, taking each road once each way. Between successive leaves this walk follows their unique connecting path.

## Two hubs

Put four long roads of length 10 on the left hub, four short roads of length 1 on the right hub, and a bridge of length 8 between the hubs. There are three possible leg lengths.

| Pair of deliveries | Distance |
| --- | --- |
| Both left | 20 |
| Both right | 2 |
| One on each side | 19 |

Visiting all four left leaves together, then the four right leaves, costs 104. To keep the longest leg at 19, separate every two left deliveries by at least one right delivery. This forces perfect alternation. The courier now pays **152**.

More generally, use $m\ge2$ roads on each side, of length 1 on the left and $\varepsilon$ on the right, with bridge length $1-2\varepsilon$ for $0<\varepsilon<1/2$. Every tour must cross the bridge, so its longest leg is at least $2-\varepsilon$. Alternation achieves that bound and is necessary since two consecutive left deliveries would cost 2. Hence

$$
\frac{L}{W}=\frac{2m(2-\varepsilon)}{m+m\varepsilon+1-2\varepsilon}
\ \longrightarrow\ \frac{4m}{m+1}
\quad\text{as }\varepsilon\downarrow0.
$$

Taking $m$ large shows why no constant smaller than four can work for all trees.

## A forbidden shortcut

Fix a shortest tour under the optimal cap $B$ on leg length, and orient it. Take an edge dividing the leaves into two sides. Consider two legs crossing the edge in the same direction, from $a$ to $b$ and from $c$ to $d$. Removing those two legs and joining $a$ to $c$ and $b$ to $d$ still gives one tour. It reverses the section from $b$ to $c$.

The new legs stay on their respective sides. Their total length drops by at least twice the edge length, by the triangle inequality on each side. So

$$
\max\{\operatorname{dist}(a,c),\operatorname{dist}(b,d)\}>B.
$$

This observation proves the sharper bound whenever there are just two internal junctions, with arbitrary positive lengths.

Let the bridge length be $r$ and let the courier cross it $s$ times each way. Then $s\le m$ since these $2s$ crossings occur on distinct legs. Each spoke is used twice, so $L=2W+2(s-1)r$. If $s=1$, the ordinary shortest distance is achieved.

Otherwise pair any left-to-right leg with a different left-to-right leg. Let their spoke lengths be $a,b$ and $c,d$, respectively. The shortcut is forbidden, so either $a+c>B$ or $b+d>B$. Since $c+r+d\le B$, at least one of $a,b$ exceeds $r$. The $s$ left-to-right legs use distinct spokes. Together with the bridge this gives $W\ge(s+1)r$. Consequently

$$
L\le \frac{4s}{s+1} W\le \frac{4m}{m+1} W.
$$

In particular this covers four leaves. After suppressing degree-two junctions there are at most two internal junctions, and in a star every tour costs $2W$.

## A general bound with a logarithm

Here is a preliminary bound for arbitrary trees.

$$
L\le4W\lceil\log_{3/2} n\rceil.
$$

First replace high-degree junctions by trees of zero-length edges so every junction has degree at most three. Among the tours attaining $B$ and $L$, choose one with the fewest edge traversals in this expanded tree, counting even the new edges. The shortcut argument still applies to a zero-length edge. A feasible shortcut could only lower the total length or preserve it while saving at least two traversals.

Consider the minimal subtree spanning any subset of at least two leaves. Let its length be $U$. Choose an edge of that subtree and a point $x$ in its interior, keeping the two sides distinct even if the edge has length zero. We bound the lengths of the tour legs whose endpoints belong to the subset and which cross this edge in one specified direction.

1. If a leg starts at distance at least $B/2$ from $x$, mark its first $B/2$ units. The other endpoints of any two such legs are within $B/2$ of $x$ and hence at most $B$ apart. The forbidden shortcut says the starting points must be farther than $B$ apart. Thus the marked segments are disjoint.
2. Among the remaining legs, if a leg ends at distance at least $B/2$ from $x$, mark its last $B/2$ units. The same proof works from the other end. These marks lie on the opposite side of the cut from the first group.
3. At most one leg has both ends strictly within $B/2$ of $x$, since two would permit a shortcut. Mark this entire leg. It cannot overlap the first group's marks in positive length. Its starting point must be farther than $B$ from every starting point in that group, as the ending points are close enough. The other side works the same way.

Each leg has at least half its length marked and the marked lengths sum to at most $U$. Thus these legs cost at most $2U$, or $4U$ counting both directions.

Split the subset at an edge with at most two thirds of the leaves on either side. To find one, move toward a side holding more than half the leaves until there is no such side. For at least three leaves the stopping point is a junction and its largest branch holds between one third and one half of the leaves. Two leaves can be split anywhere along their path.

Charge the legs crossing this split and recurse on the two subsets. At a given depth the spanning subtrees have disjoint edges, so the total charge is at most $4W$. Every leg is charged exactly when its endpoints first separate. At most $\lceil\log_{3/2} n\rceil$ levels suffice. Removing this logarithmic loss is the main difficulty.

## Checks and related work

[The Lean file](../Branches/Leg.lean) encodes each edge by its length and the set of leaves below it after rooting at a junction. These sets are nested or disjoint. Conversely, attaching each distinct set below its smallest strict superset, using the full leaf set as root, gives a tree. Repeated sets subdivide an edge. Singleton sets give all the leaves. A leg pays for exactly the edges separating its ends. The two-leaf case can be rooted at an interior point.

The formal targets use **any feasible cap**. This is equivalent to asking about the smallest cap because there are finitely many leaf orders and any tour at the smallest cap works at every larger feasible one. Lean proves the $2W$ lower bound, the local inequalities used in the shortcut and marking arguments, and the arithmetic for the two-hub bound and example. The combinatorial arguments and recursive bound are given in prose.

[The finite check](../branches_checks.py) compares every cyclic order up to reversal on 8,768 weighted examples with four to six leaves. It uses all unlabelled binary tree shapes of those sizes, spoke lengths from $\{1,4\}$ and internal lengths from $\{0,1,2,4\}$, where zero means contraction. It also checks the 2,520 orders of the eight-leaf example.

Hochbaum and Shmoys discuss the bottleneck traveling salesman problem in [A Unified Approach to Approximation Algorithms for Bottleneck Problems](https://hochbaum.ieor.berkeley.edu/html/pub/H-Shmoys-BottleneckProblemsJACM1986.pdf). Here the metric comes from a tree, the longest leg must be exactly optimal, and the question concerns the cost of that requirement in total distance.

This AI-assisted proposal and its arguments have not undergone independent mathematical review. Novelty and open status remain unverified.

[Back to the collection](../README.md)
