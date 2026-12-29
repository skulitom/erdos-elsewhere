# The moving station

**EE-016 · Metric geometry**

Towns sit on a tree of roads. Each town $t_i$ has population $w_i>0$. You can build a station anywhere along the roads, including between junctions. For a real exponent $p>1$ choose its location $x_p$ to minimize

$$
\sum_i w_i\,d(x_p,t_i)^p,
$$

where $d$ is road distance. Increasing $p$ puts more emphasis on the longest trips. How far does the **station itself** travel as you turn up $p$?

Take any finite tree with positive edge lengths and any nonempty finite list of towns. Let $D$ be the largest distance between towns.

> **For every $1<p_0<\cdots<p_m$, must**
>
> $$
> \sum_{j=0}^{m-1}d(x_{p_j},x_{p_{j+1}})\le D/2\,?
> $$

The cost has a unique minimizer. On any path each town's distance is a constant plus the absolute distance to its projection on that path. Raising to $p>1$ gives a strictly convex function there. A minimum exists by compactness. It lies in the subtree spanned by the towns, since walking toward that subtree from outside shortens every trip.

## It can turn around

Consider three roads from one junction, each ending at a town.

| Town | Road length | Population |
| --- | --- | --- |
| A | 1 | 16 |
| B | 4 | 4 |
| C | 6 | 1 |

At $p=1.5$ the station is on A's arm. At $p=2$ it is at the junction. At $p=3$ it is exactly $2/13$ along B's arm. By $p=5$ it has walked back past the junction and out toward C. The proposed travel budget is five.

Two towns alone show the factor $1/2$ cannot be reduced. With populations 2 and 1 at opposite ends of a road of length $D$, the station is $D/(1+2^{1/(p-1)})$ from the larger town. This approaches zero as $p$ decreases to one and $D/2$ as $p$ increases without bound.

## One trip always fits

Put $q=p-1$. Moving from $x$ a tiny distance toward another point $y$ initially shortens the trips in that branch and lengthens the others. Each town contributes $w_i d(x,t_i)^q$ to the directional derivative divided by $p$, with a minus sign for the shortening trips. A town at $x$ contributes zero. The sum must be nonnegative at an optimum. Conversely, by convexity these tests suffice.

Suppose two optimal locations at possibly different exponents were $L>D/2$ apart. At each location divide the derivative toward the other by its own $pL^{p-1}$. Each town now contributes a signed population times a power of its distance divided by $L$.

- If the path from $y$ to the town goes through $x$, its positive contribution at $x$ is strictly less than its population, since its distance to $x$ is at most $D-L<L$. At $y$ it contributes at most minus its population.
- Interchange $x,y$ for the reverse case. Otherwise both contributions are negative.

Summing produces a contradiction. [Lean](../Branches/Station.lean) proves this single-trip bound. The question asks whether we can add up arbitrarily many trips and still stay within the same budget.

## A star with one town at each tip

Here the whole bound holds. Write $L_i$ for arm lengths and measure station distances from the hub. Assume at least two arms. Give arm $i$ coordinate $s_i(q)$ equal to the station's distance along it, or zero when the station is elsewhere.

**Each excursion has a single peak.** For $0<s<L_i$, the station is at least $s$ along arm $i$ exactly when the outward cost derivative there is nonpositive. This says

$$
\sum_{j\ne i} w_j\left(\frac{L_j+s}{L_i-s}\right)^q\le w_i.
$$

The left side is convex in $q$, being a sum of exponentials. Thus each positive level is reached on an interval. The coordinate rises and then falls, allowing either part to be absent. The same test at $s=0$ with strict inequality tells us when the station is on that open arm.

**Later excursions have a smaller budget.** List the visited arms in chronological order. A visit requires $w_i L_i^q$ to beat the sum on all other arms. For consecutive visited arms $i,j$ the ratio $(w_j/w_i)(L_j/L_i)^q$ goes from below one to above one. Hence $L_j>L_i$ and $w_j<w_i$. At distance $s$ along $j$ the balance requires

$$
w_j(L_j-s)^q\ge w_i(L_i+s)^q.
$$

So $2s\le L_j-L_i$. Even a round trip on $j$ costs at most this difference of lengths. Lean checks the peak inequality and the balance in the example at $p=3$.

For the first visited arm, say $i$, the budget is $L_i$. If $w_i$ exceeds all other populations combined, the station tends to that tip as $q$ tends to zero, by the positive-level test. Its coordinate can only decrease. Otherwise it can never exceed $L_i/2$, by the same test at $s=L_i/2$. Either way the budget holds.

**Save the final return trip.** Adding these budgets gives at most the length of the last visited arm, with no travel at all if none is visited. Let $M\ge N$ be the two greatest lengths. As $p\to\infty$, the station tends to the center of the longest path, at distance $(M-N)/2$ from the hub. Indeed the $p$th root of the cost lies between the farthest distance times $(\min_i w_i)^{1/p}$ and that distance times $(\sum_i w_i)^{1/p}$. The limit minimizes the farthest distance, uniquely at this midpoint.

If $M>N$, the last arm has length $M$, and its return to the hub was overcharged by at least $(M-N)/2$. If $M=N$, the budget already suffices. Either way the total is at most $(M+N)/2=D/2$. This argument bounds every finite sample because distances on a star are sums of absolute coordinate differences.

With towns beyond a second junction, a branch's contribution can itself be a sum of several powers. The interval argument for a single excursion then needs another idea.

## Checks and related work

[The Python check](../branches_checks.py) uses $p=2,3,5,9,17$ on 8,564 weighted tree inputs. On two through six vertices, each vertex after the first attaches to any earlier one. An edge between indices $i,j$ has length $1+((i+j)\bmod 3)$, and every vertex has population 1 or 3. Integer bisection locates each optimum within $1/4096$ of a distance unit. Adding the full error allowance to the sampled travel still gives at most half the diameter in each case.

The Lean target scales distances to at most one and uses the [four-point condition](https://mathworld.wolfram.com/Four-PointCondition.html) on distances between marked points. Any finite table satisfying this condition and the metric axioms is realized on a tree. It suffices to retain the towns and sampled locations. Every branch containing a town can be tested by moving toward that town. Branches without towns cannot improve the cost.

Romon and Brunel study directional derivatives for [convex generalized Fréchet means in a metric tree](https://arxiv.org/abs/2310.17435). Kovchegov studies how the ordering of means as $p$ varies relates to skewness on the real line in [A new life of Pearson’s skewness](https://sites.science.oregonstate.edu/~kovchegy/web/papers/skewness.pdf). Here we ask for a sharp bound on the entire journey, including all backtracking.

This AI-assisted proposal and its arguments have not undergone independent mathematical review. Novelty and open status remain unverified.

[Back to the collection](../README.md)
