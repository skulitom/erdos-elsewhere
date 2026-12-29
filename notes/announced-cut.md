# The announced cut

**EE-004 · Probability**

A machine cuts a stick at a uniformly random fraction of its length. To start a round, it tells you the fraction. **You then choose which piece goes into the machine.** What is that advance information worth?

## The question

Start with one stick of length $x>0$. At each round draw a fresh independent $U$ uniformly from $(0,1)$. After seeing $U$, select any current piece of length $y$ and replace it by two pieces of lengths $Uy$ and $(1-U)y$. You must use each draw immediately. You may cut an already short piece. Stop as soon as every piece has length at most one.

Let $T(x)$ be the infimum of the expected number of cuts over measurable strategies using only information available so far.

> **What is the exact value of the limiting cost per unit length?**
>
> $$c=\lim_{x\to\infty}\frac{T(x)}{x}$$

The limit exists. The arguments below give

$$
\frac{76}{75}\le c\le 2-\frac{1}{1536}.
$$

Perfectly placed cuts would have limiting cost one. If you had to pick the piece before hearing the fraction, the limiting cost would be two. Both comparisons are strict.

## First try cutting without listening

Pick any piece longer than one before looking at the fraction. Define its remaining work by

$$
V(y)=
\begin{cases}
0 & y\le1,\\
2y-1 & y>1.
\end{cases}
$$

For $y>1$, the expected work of its two children is

$$
\frac{2}{y}\int_1^y (2t-1)\,dt=2y-2=V(y)-1.
$$

Thus the sum of the work over all pieces drops by one in conditional expectation per cut. Stop after at most $h$ cuts. The expected number made plus the expected remaining work equals $V(x)$. The count therefore has finite expectation as $h$ increases, so play ends almost surely. The remaining work is bounded by $2x$ and tends to zero. This proves that the expected cost is exactly $V(x)$. Cutting a short piece blindly would spend a round with no drop in work.

## What the Lean definition computes

Write $S$ for the list of lengths and $S_{i,u}$ for the result of cutting piece $i$ at fraction $u$. Cap the number of paid cuts at $h$. The optimal expected capped cost $B_h(S)$ is zero when $h=0$ or every piece is short. In an unfinished position,

$$
B_{h+1}(S)=1+\int_0^1 \min_i B_h(S_{i,u})\,du.
$$

The minimum goes **inside** the integral because the choice can depend on the announcement. For each fixed list length, the functions are bounded and Borel by induction using the continuous split maps, a finite minimum and integration. Breaking ties by the first minimizing index gives a measurable optimal finite-horizon policy.

[Stick.lean](../Cuts/Stick.lean) defines the cost as $\sup_h B_h([x])$. Each capped value is at most $T(x)$. Conversely, use an optimal capped policy and finish blindly if the game is still going after $h\ge1$ cuts. On that event we have paid $h$, so its probability is at most $B_h([x])/h\le 2x/h$. The extra expected cost is at most $4x^2/h$. This proves equality with $T(x)$.

## Why there is a limit

The function $T$ is nondecreasing. On a shorter stick we can copy a strategy for a longer stick using the same draws and corresponding pieces, stopping early if possible.

Split once, then handle the two children separately. For $x>1$ this gives

$$
T(x)\le 1+\frac{2}{x}\int_0^x T(t)\,dt.
$$

For precision, round each child length up on a finite mesh, use near-optimal strategies for the finitely many rounded lengths, and simulate them on the actual pieces. The bound follows by taking finer meshes and smaller tolerances, since $T$ is monotone and locally bounded.

Put $F(x)=\int_0^x T(t)\,dt$. The inequality says that $F(x)/x^2+1/x$ has nonpositive derivative almost everywhere on $(1,\infty)$. This function is locally absolutely continuous and nonnegative, so $F(x)/x^2$ has a finite limit $A$.

For $\lambda>1$, bound $T(x)$ between its averages on $[x/\lambda,x]$ and $[x,\lambda x]$. Dividing by $x$ and taking limits gives

$$
A(1+1/\lambda)\le\liminf_{x\to\infty}T(x)/x
\le\limsup_{x\to\infty}T(x)/x\le A(1+\lambda).
$$

Letting $\lambda$ decrease to one gives $c=2A$.

## A cost that no strategy can avoid

Take $x>1$ and any strategy with finite expected cut count. On a completed play let $N$ be the number of cuts and $W=N+1-x$ the total unused length in the final pieces, counting $1-y$ for each final length $y$.

Draw the binary tree of cuts. Call a cut a *cherry* if neither child is ever cut again. Let $C$ count the cherries. A tree with $C$ cherries has exactly $C-1$ cuts whose two children are both cut again. This follows by counting edges in the tree obtained by removing the final leaves.

Write $q=\min(U,1-U)$ at each cut. If $q\ge1/4$ and the parent is longer than four, both children still need cuts. For smaller parents, group the cuts into disjoint subtrees starting when a branch first reaches a piece of length at most four. Each such subtree with any cuts contains a cherry. A subtree rooted at length $y\le4$ with total unused length $w$ has $y+w$ final leaves and at most $3+w$ cuts. Consequently,

$$
\#\{q\ge1/4\}\le(C-1)+3C+W=4C-1+W.
$$

At a cherry of length $y$ we have $(1-q)y\le1$. Its two final leaves contribute $2-y$ to $W$. The following bound charges the cherry partly to that waste and partly to the quality of its announcement,

$$
1\le\frac92(2-y)+(16q-7)_+,\qquad z_+=\max(z,0).
$$

Indeed, if $q\le7/16$, then $y\le16/9$. Otherwise $(1-q)y\le1$ gives $(1-q)(2-y)\ge1-2q$, with $1-q\le9/16$. Summing over cherries gives $C\le(9/2)W+\sum_{\text{all cuts}}(16q-7)_+$.

Whether a round is reached is decided before its announcement. Thus the expected sum of any nonnegative score of $q$ over all cuts is its one-round mean times $\mathbb E N$. The variable $q$ is uniform on $(0,1/2)$, so the event $q\ge1/4$ has probability $1/2$ and the positive-part score has mean $1/16$. Therefore,

$$
\frac{\mathbb E N}{2}\le4\mathbb E C-1+\mathbb E W,\qquad
\mathbb E C\le\frac92\mathbb E W+\frac{\mathbb E N}{16}.
$$

Substituting $W=N+1-x$ yields $\mathbb E N\ge(76x-72)/75$. This holds for every policy, giving the lower bound on $c$.

## A way to beat the blind rule

Suppose two pieces have lengths $4/3\le a<b\le4$. We plan to cut $a$ and then finish blindly. Change just one decision. If $q<1/4$, cut $b$ instead.

In this range either candidate $y$ has $qy\le1$ and $(1-q)y>1$. Hence the drop in blind work is $2qy$. The expected saving, averaging over the announcement, is

$$
2\int_0^{1/4}2q(b-a)\,dq=\frac{b-a}{8}.
$$

We can create many opportunities for this switch. For $x>4$, first split blindly until every piece has length at most four. The expected number of resulting pieces with lengths in $dL$ is $x\,dL/8$ on $(0,4)$. To verify this, take any bounded nonnegative Borel function $f$ on $(0,4]$. Assign a piece the value $f(y)$ for $y\le4$ and $(y/8)\int_0^4 f$ for $y>4$. Direct integration shows the sum of the values has unchanged conditional expectation at each blind cut of a long piece.

If $M$ bounds $f$ and $N_4$ counts cuts until the threshold four is reached, the running sum is at most $M(N_4+1+x/2)$. Scaling the earlier blind calculation shows $N_4$ is integrable. Thus the sum at termination has the same expectation by dominated convergence.

For each resulting piece of length $L\in[3,4]$, split it blindly once. The shorter child $a$ belongs to $[4/3,3/2]$ with probability $1/(3L)\ge1/12$. When it does, use the switch on the next draw with $b=L-a$. Here $b-a\ge L-3$. Finish the pieces blindly after this one adjustment, processing the different families in order. The expected total saving over blind play is at least

$$
\frac{x}{8}\int_3^4 \frac{1}{12}\frac{L-3}{8}\,dL=\frac{x}{1536}.
$$

This proves the upper bound. The strategy only lets siblings compete for one announced cut. How much better can we do by comparing all the pieces at every round?

## Related work and status

The blind longest-first rule is Kakutani's random interval-splitting process. [Pyke and van Zwet](https://doi.org/10.1214/aop/1078415840) study the resulting division points and spacings. [Daly and Wade](https://arxiv.org/abs/2508.20749) give the blind stopping-time mean in equation (2.1), with threshold $1/x$ on a unit stick. Here the cut ratio is revealed before the choice of piece.

This is an AI-assisted candidate. Its novelty and open status remain unverified. The Lean file checks selected steps, including conservation of length, the first cut, the cherry charge, the combination of expected counts and the gain from switching siblings. The probabilistic and limiting arguments in this note still need independent review.

[Back to the collection](../README.md)
