# How close is the next occupied site?

**EE-499 · Limited independence and discrete geometry**

> **Place m−1 labelled tokens on a circle of m sites. Each location is uniform and every set of at most three labels has independent locations. From an independent uniform site walk clockwise to the first occupied site, taking zero steps if already there. For m ≥ 12, is the minimum expected number of steps equal to 1/3 + 3/(2m) − 29/(6m²) + 5/m³ exactly when m is not congruent to 3 modulo 6?**

## A visitor arrives

If three consecutive sites are empty before the next token, visitors starting there walk three, two and one steps. Write $W$ for the sum of the waits from all $m$ starting sites. A run of $g$ empty sites contributes $g(g+1)/2$. This is the discrete version of the gap cost in [EE-433](stop-slack.md). The expected wait is $\mathbb E W/m$.

With pairwise independence the shortest mean wait is about $3/m$, as shown below. Adding just one more label to the independence test changes the answer to at least about a third of a step. For the opposite extremum see [EE-500](longest-wait.md).

## A bound from one edge

Write $a_i$ for the count at site $i$, with cyclic indices. Let

$$ X=\frac{(m-1)(m-2)}m,\qquad Y=\frac{(m-1)(m-2)(m-3)}{m^2}. $$

For a fixed offset, the expected number of ordered pairs of distinct labels at that offset is $X$. For any two prescribed offsets from a first label, the corresponding expected count of ordered triples of distinct labels is $Y$. Repeated sites are allowed. For example the expected sum of $a_i(a_i-1)a_{i+1}$ is $Y$.

Put $F(x)=-1-(x-1)(x-3)(x-4)/4$. For two neighboring counts define

$$ P(x,y)=\frac{F(x)+F(y)}2+\frac{xy(36-7(x+y))}{24}. $$

Then

$$ P(x,y)\le\frac{[x=0]+[y=0]}2+[x=y=0]. $$

The brackets denote indicators. Indeed $F(0)=2$ and $F(x)\le-1$ at positive integers. For two positive counts only sums at most five need checking. Equality is possible precisely at the unordered pairs **00, 01, 03, 04, 12, 13**.

Summing the right side gives the number of empty sites plus the number of adjacent empty pairs. This is at most $W$, with equality exactly when there is no run of three empty sites. Expand the left side in falling factorials. The single-site terms give $3-m+5X/4-Y/4$ in expectation. The mixed terms give $11X/12-7Y/12$. Hence

$$ \mathbb E W\ge 3-m+\frac{13}6X-\frac56Y
=\frac m3+\frac32-\frac{29}{6m}+\frac5{m^2}. $$

Lean verifies the pointwise inequality scaled by 24, its polynomial expansion and the last simplification.

## Why fifteen fails

Suppose equality holds. Every positive-probability outcome must have only the six kinds of edges listed above. Let $s,d,t,u$ count sites with one, two, three and four tokens respectively. Let $L_{12},L_{13}$ count edges of the indicated unordered types, counting each circular edge once.

The adjacent product sum is $2L_{12}+3L_{13}$. Multiplying each adjacent product by the sum of the two counts minus two gives a total of $2L_{12}+6L_{13}$. Their expectations are $X$ and $2Y$. A double site must have two single neighbors, so

$$ 2\mathbb E d=\mathbb E L_{12}=X-Y. $$

Subtract the third falling factorial from the second at each individual site. This gives $\mathbb E(2d-12u)=X-Y$, so fours disappear almost surely. Consequently $6\mathbb E t=Y$.

No two singles touch, so $q=m-2s$ is nonnegative. The total mass gives $s+2d+3t=m-1$, whence

$$ q+2d=2-m+6(d+t). $$

For $m\equiv3\pmod 6$, this nonnegative integer must be at least five. But

$$ \mathbb E(q+2d)=2-m+3X-2Y=5-\frac{16}m+\frac{12}{m^2}<5. $$

This explains the failures at 15, 21 and 27. The question is whether the other residue classes always admit equality from 12 onward.

## Checking equality

For each remaining size through 30 the experiment lists count vectors. It solves for their probabilities by exact elimination. Choose a vector with those weights, toss a fair coin to reflect it, rotate uniformly and assign the labels uniformly among the tokens. Check the triple counts for **every** pair of offsets, including all coincidences, and check the resulting mean wait.

This works because random rotation makes the first site uniform given the offsets, and random labelling makes every ordered triple equivalent. Conversely, symmetrizing any admissible law in this way preserves the wait. Lean uses finite lotteries of count vectors with the offset equations. A reflection can simply be another row in the lottery. The reductions to and from labelled tokens are explained here in words.

## Comparison with just pairs

Here is a separate pencil-and-paper calculation. Retain only pairwise independence. For $m\ge7$ the minimum of the **total** $\mathbb E W$ is

$$ 3-3/m\quad(m=2h),\qquad 3-1/h\quad(m=2h+1). $$

Divide by $m$ for the visitor's mean. The proof below uses both parity cases so the comparison is uniform in the ring size.

### Two pointwise estimates

Let $e$ be the number of empty sites, $b$ the number of empty runs and $p=m-e-b$ the number of edges joining occupied sites. There is at least one empty site and at least one token. Write $Z=\sum_i a_i(a_i-1)$ and $C=\sum_i a_i a_{i+1}$. Both have expectation $X$.

Counting adjacent empty pairs and applying Cauchy to the run lengths give

$$ W\ge 2e-b=3e-m+p,\qquad W\ge e(1+e/b)/2. $$

Remove one token at every occupied site, leaving surpluses $x_i$ of total $e-1$. Then $Z=e-1+\sum x_i^2\le e(e-1)$. In $C$ the linear terms in the surpluses contribute at most $\min(p,2)(e-1)$, and their adjacent products are bounded by the sum over all unordered pairs. Thus with $B=p+\min(p,2)(e-1)$,

$$ C\le B+\tfrac12(e(e-1)-Z). $$

In either upper estimate for a combination of $Z$ and $C$ below we may therefore replace them simultaneously by $e(e-1)$ and $B$.

### Even rings

We claim $(m-2)W\ge2Z+C$. For $2e\le m-2$ put $v=p+2e-m\ge0$. Then $W\ge e+v$ and $B\le m-2+v$, which suffices since $2e(e-1)\le(m-2)(e-1)$.

Otherwise $u=m-2e$ is a nonpositive even integer. Use $B\le ep$ and the Cauchy bound for $W$. After multiplying the resulting difference by $2b/e$ we get

$$ (m-2)(m-p)-(4e-4+2p)b
=u(u+2)+(-3u-2)p+2p^2\ge0. $$

For $u=0$ use $p(p-1)\ge0$. Taking expectations proves the even bound.

To attain it, rotate and label each row uniformly. Unmentioned sites in a row are empty.

| Row | Probability | $W$ | Odd offset count | Nonzero even offset count |
| --- | --- | ---: | ---: | ---: |
| $h$ at zero, one at each other even site | $1/m$ | $h$ | 0 | $3h-2$ |
| $h-1$ at zero, one at each odd site | $(3h-2)/(m(h-2))$ | $h-1$ | $2h-2$ | $h$ |
| One everywhere except zero | remainder | 1 | $m-2$ | $m-2$ |

Each nonzero offset count has mean $X$. The zero offset follows by subtraction.

### Odd rings

This time the pointwise inequality is

$$ h^2(W-1)\ge(h+1)Z+h(C-(2h-1)). $$

For $e\le h-1$ use the same $v$ as before and $(h+1)e\le h^2$. At $e=h$ one has $p\ge1$. With $W\ge h+p-1$, the difference after substitution is zero for $p=1$ and $h(h-1)(p-2)$ for $p\ge2$.

For $e=h+1+u$ with $u\ge0$, first suppose $b\ge3$. Substitute $W\ge2e-b$, $Z\le e(e-1)$ and the joint estimate with $B$. Set $h=b+u+p$. The resulting difference has the following values or lower bounds.

| Case | Lower bound on the difference |
| --- | --- |
| $p=0$ | $(b-3)u^2+(b^2-b-3)u+b(b-2)$ |
| $p=1$ | $(b-3)u^2+(b^2-5)u+b^2-b-2$ |
| $p\ge2$ | $(b-3)u^2+(b^2+b-7)u+b^2-4$ |

In the last row, expanding in $p-2$ leaves only nonnegative coefficients of positive powers, so the displayed constant term suffices. All three bounds are nonnegative.

For $b\le2$, use $W\ge e^2/4+e/2$ and $B\le2h-1+e-b$. The right side is at most $(h+1)e^2-e-hb$, so $h\ge5$ follows from $h^2\ge4(h+1)$. For $h=3,4$, substitute each $e=h+1,\ldots,2h+1-b$ in the original estimates using $W\ge\lceil e(1+e/b)/2\rceil$. The smallest differences for $b=1,2$ respectively are 24 and 0 at $h=3$, and 108 and 16 at $h=4$. This proves the odd inequality, whose expectation gives the claimed lower bound.

For attainment let $w=(2h-1)/(mh(h-1))$. Row $j$, for $0\le j\le h$, puts $h$ tokens at zero and one at each site in

$$ 1,3,\ldots,2j-1\qquad\text{and}\qquad 2j+2,2j+4,\ldots,2h. $$

Each interior row has weight $w$. Each endpoint row has weight $(h+1)w/2$. Use the remaining probability for one token everywhere except zero. Rotate and label as before.

At offset $\pm2r$ modulo $m$, $1\le r\le h$, the singles contribute $h-r$ pairs in each row $j$ because they form a block in steps of two. The spike at zero contributes $h$ times the number of singles at the two sites $\pm2r$. That number is one in each endpoint row and sums to $2(r-1)$ over the interior rows. Thus the weighted count from the spike rows is

$$ w\big(2h(h-r)+h(h+1+2(r-1))\big)=wh(3h-1), $$

independent of $r$. Adding the remaining row gives $X$. The endpoint waits total $h$ in each row and the interior waits total $h+1$, so $\mathbb E W=1+(2h+1)(h-1)w=3-1/h$.

## Further reading

[Tight Probability Bounds with Pairwise Independence](https://arxiv.org/abs/2006.00516) studies extremal probabilities for sums of indicators subject to moment constraints.

[3-wise Independent Random Walks can be Slightly Unbounded](https://arxiv.org/abs/1807.04910) examines what can change when independence is imposed only on small sets of random variables.

[Lean statements and supporting proofs](../Intersections/Near.lean) · [Reproduce the experiments](../experiments/intersections.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
