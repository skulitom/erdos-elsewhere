# One missing ruler

**EE-018 · Metric geometry**

Take a complete binary tree with $h$ levels of edges, all of length one. Each nonleaf has two children and all $2^h$ leaves are at depth $h$.

Draw the tree on a ruler. Put the root at zero. For each edge put the child one unit to the left or right of its parent. Points can coincide. The distance between two marks is at most the length of their path in the tree. It is exact precisely when that whole path goes in one direction along the ruler.

Make several such drawings. For any two leaves, read off the **largest** separation of their marks across the rulers. You want the true distance every time, even if someone takes away any one ruler.

Let $m(h)$ be the minimum number of rulers such that every pair of distinct leaves has its exact distance on at least two rulers. Repeated drawings are allowed.

> **Does $m(h)/h$ tend to $3/2$? More sharply, is $2m(h)-3h$ bounded above by an absolute constant?**

The following bounds leave room for both questions.

$$
\frac{3h+1}{2}\le m(h)\le 8\lfloor h/5\rfloor+2(h\bmod 5),\qquad h\ge1.
$$

## Five rulers for eight leaves

Number the root 1 and the children of $v$ by $2v,2v+1$. The following bits give steps to nodes $2,3,\ldots,15$ in order. The spaces separate the three levels. A zero steps left and a one steps right.

~~~text
01 0011 00001111
01 0101 00011011
01 0110 00101101
01 1001 01000111
01 1010 10001110
~~~

[Lean](../Branches/Ruler.lean) verifies that every leaf pair has at least two witnesses and proves that deleting one entry from any valid list still leaves a witness for each pair. [The Python check](../branches_checks.py) counts exactly two for each of the 28 pairs. The lower bound below shows five is optimal.

## Composing drawings

Without a missing ruler, $h$ drawings suffice. Use one per branching depth. At that depth send each left child and its entire subtree leftward and each right child and its subtree rightward. The earlier edges can be drawn arbitrarily. Two leaves that first separate there have their exact distance. Duplicating these drawings gives $m(h)\le2h$.

A sharper construction can be reused in blocks. For a tree of height $a+b$, first draw the top $a$ levels robustly. Below each of those leaves keep walking in the direction of its last incoming step on each ruler. This preserves both witnesses for every pair that separated in the top levels. Then use $m(b)$ new rulers for the bottom subtrees simultaneously, with arbitrary signs on the earlier edges. Thus

$$
m(a+b)\le m(a)+m(b).
$$

In particular $m(h)/h$ has a limit. For any fixed block size $b$, writing $h=qb+r$ gives $m(h)\le q\,m(b)+2r$, so the upper limit is at most the infimum of $m(b)/b$.

## Eight rulers for 32 leaves

Here is a five-level block attaining the lower bound. Label a leaf by its five choices $x_0,x_1,x_2,x_3,x_4$, with left child 0 and right child 1. Label a ruler by three bits $(g,i,j)$. Use the following signs along the root-to-leaf path. Sign 0 means a unit step left and sign 1 a unit step right.

1. Begin with sign $s=x_0$. Let $(a,b)=(i,j)$ if $s=0$ and $(a,b)=(j,i)$ if $s=1$.
2. At step $x_{1+g}$, if $x_{1+g}=a$, keep sign $s$ forever. Otherwise switch to $1-s$ for this step and continue.
3. At step $x_3$, if $x_3=b$, keep sign $1-s$ forever. Otherwise switch back to $s$ for this step and continue.
4. At step $x_4$, keep $s$ if $x_4=g$ and switch to $1-s$ otherwise.

Unmentioned steps keep their sign. Each decision uses only choices made so far, so every edge receives a consistent sign.

For leaves on opposite sides of the root, each choice of $g$ fixes exactly one successful $(i,j)$ by step 2. For leaves first differing at $x_1$ or $x_2$, take $1+g$ to be that index. Either choice of $a$ sends one path straight through step 2 and the other onto the opposite sign. Take $b$ to keep the latter straight at step 3.

If they first differ at $x_3$, choose either path to switch at step 3. Set $b$ opposite to that path's $x_3$ and $g$ equal to its $x_4$, so it keeps the new sign at step 4. Then set $a$ opposite to the common $x_{1+g}$, so both reach step 3. Finally, for a first difference at $x_4$, either $g$ works with $a,b$ chosen to switch at both earlier tests.

[The experiment](../branches_checks.py) independently checks all 496 pairs. Repeating this block gives the stated upper bound and a limiting ratio at most $8/5$.

## What can one ruler measure?

The lower bound comes from counting how much a ruler can do at all branching depths at once.

Fix a ruler. At a node $v$ let $p_v$ be the larger of two fractions among descendant leaves, the fraction reached from $v$ by all leftward steps and the fraction reached by all rightward steps. At a leaf set $p_v=1$.

For an internal node $v$ with children $u,w$, let $a$ be the fraction below $u$ reached by continuing the sign of the edge from $v$ to $u$. Define $b$ similarly for $w$. Then $a\le p_u$ and $b\le p_w$. Let $c_v$ be the probability that this ruler measures the distance exactly between independent uniform leaves, one below each child.

| Signs on the two child edges | $p_v$ | $c_v$ |
| --- | --- | --- |
| Same | $(a+b)/2$ | $0$ |
| Opposite | $\max(a,b)/2$ | $ab$ |

Let $f$ interpolate the square function linearly between consecutive marks $1,1/2,1/4,\ldots$ with $f(0)=0$. We claim

$$
f(p_v)+\frac34 c_v\le\frac{f(p_u)+f(p_w)}2.
$$

For equal signs this is convexity and monotonicity. For opposite signs suppose $a\ge b$. Since $f(a/2)=f(a)/4$, it suffices to prove $3ab\le f(a)+2f(b)$. For fixed $b$ the inequality is linear in $a$ between marks, so check a mark $a=t$. The required inequality is

$$
f(b)\ge \frac{3tb-t^2}{2}.
$$

The right side is the line through the graph at $t/2,t$. Convexity gives the result even outside this interval. The case $a=0$ is immediate.

Average the claim over nodes at one depth, then sum over all $h$ branching depths. The terms involving $f$ cancel except at the root and leaves. For this ruler we get

$$
f(p_{\rm root})+\frac34\sum_{\ell=0}^{h-1}
  2^{-\ell}\sum_{v\text{ at depth }\ell} c_v \le 1.
$$

Summing over rulers, each $c_v$ contributes at least two in total, since every pair has at least two witnesses. The root terms contribute at least $1/2$ in total because $4f(p_{\rm root})\ge4p_{\rm root}^2\ge c_{\rm root}$. Thus at least $1/2+3h/2$ rulers are needed.

Lean checks the chord estimates, the local arithmetic for both sign choices, the root inequality and the last algebraic step. The averaging argument and the five-level construction are given here in prose.

## Related work

With a single witness required, this is an isometric embedding for the maximum norm. Exact leaf paths cover paths between arbitrary vertices by extension. Logan Chalmers studies the usual requirement in [Isometric embeddings of trees](https://arxiv.org/abs/2608.16288). Here the tree is always complete binary and each distance must survive a lost coordinate.

This AI-assisted proposal and its arguments have not undergone independent mathematical review. Novelty and open status remain unverified.

[Back to the collection](../README.md)
