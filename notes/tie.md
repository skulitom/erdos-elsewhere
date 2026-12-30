# Room for two

**EE-023 · Extreme values**

A table has $n$ players. Each draws one score independently from the same distribution on $0,1,2,\ldots$. You choose the distribution **once**, before learning the table size. A game is a success when exactly two players share the highest score.

Write $P_n$ for the success probability. The guarantee is $\liminf_{n\to\infty}P_n$, the level that survives along even the least favorable sequences of large tables.

> **Can the guarantee exceed 20.1%? Does some geometric distribution match or beat every distribution?**

A finite die has guarantee zero. Eventually its highest face is likely to appear more than twice. A score with no upper limit behaves differently. For example, count consecutive successes before the first failure in independent trials, with success probability $r$ each time. This is the geometric rule below.

| Choice of rule | Lower bound on best guarantee | Upper bound |
| --- | ---: | ---: |
| Geometric | 20.0600% | 20.0602% |
| Arbitrary | 20.0600% | 20.3633% |

## A universal budget

Write $x_j=\Pr(X\ge j)$, so $x_0=1$ and $x_j$ decreases to zero. For score $j$ put $x=x_j$ and $y=x_{j+1}$. Choose the two players who score exactly $j$ and put everybody else strictly below. Thus

$$
P_n=\binom n2\sum_{j\ge0}(x_j-x_{j+1})^2(1-x_j)^{n-2}.
$$

Sum $P_n/n$ over $2\le n\le N+1$. A single score with $x>0$ contributes at most

$$
\frac{(x-y)^2}{2}\sum_{k=0}^\infty(k+1)(1-x)^k
=\frac{(1-y/x)^2}{2}.
$$

Take $a=0.28467$ and $C=a(1-a)=0.2036329911$. For $0<r\le1$,

$$
(1-r)^2/2\le -C\log r.
$$

Indeed the difference between right and left has derivative $(r-a)(1-a-r)/r$. Only $a$ and 1 need checking as minima. At $a$ it suffices that $\exp((1-a)/(4a))\le1.874253$ and $1.874253^2 a\le1$. [Lean](../Dice/Tie.lean) checks both, using a Taylor bound for the first.

Use the following budget for the remaining scores, with $M=N+2$.

$$
B(x)=
\begin{cases}
1+C\log(Mx)&Mx\ge1,\\
(Mx)^2/2&Mx<1.
\end{cases}
$$

Each score costs at most $B(x)-B(y)$. Above the cutoff this is the logarithm inequality. A crossing costs at most $1/2$, covered by the jump. Below the cutoff, bounding $(1-x)^k$ by 1 gives at most $M^2(x-y)^2/2\le M^2(x^2-y^2)/2$, including $x=y=0$.

The budgets telescope to at most $1+C\log(N+2)$. If $P_n$ eventually stayed above $C$ by a fixed amount, the harmonic sum would grow faster. Lean proves this entire upper bound, including convergence of the sums and the passage to the lower limit.

## The best geometric rule

For $x_j=r^j$ with $0<r<1$, put $h(t)=t^2 e^{-t}$. A table of size $n$ can be written as $n=u r^{-m}$ with integer $m$ and $1\le u<1/r$. Define

$$
G_r(u)=\frac{(1-r)^2}{2}\sum_{i\in\mathbb Z}h(ur^i).
$$

The guarantee is the minimum of $G_r$ over a period $[1,1/r]$. To see this, set $i=j-m$ and $t=ur^i$ in the formula for $P_n$. The summand after extracting $(1-r)^2/2$ is

$$
(1-1/n)t^2(1-t/n)^{n-2}.
$$

For fixed $i$ this approaches $h(t)$ uniformly in the stated range of $u$. For $n\ge4$ it is bounded by $t^2 e^{-t/2}$, giving summable tails uniformly over $u$ by geometric decay on one side and faster decay on the other. Terms with $i<-m$ are taken as zero. All phases occur as limits by taking $n$ near $u r^{-m}$. Moving a phase by a factor of $r$ just reindexes the sum.

[The Python certificate](../dice_checks.py) verifies the following with rational bounds.

1. With $r=323/1000$, the terms from $i=-2$ to $8$ alone give more than $0.200600$ throughout the period. On each interval the minimum of each term is at an endpoint because $h$ increases to its peak at 2 and then decreases.
2. For $1/5\le r\le2/5$, try the phase $u=5r+1/10$. The sum is below $0.200602$ throughout. For $-4\le i\le9$ bound each term by its peak on the enclosing interval. The remaining positive-index tail before the prefactor is at most $u^2 r^{20}/(1-r^2)$. In the other tail, $t$ starts above 64 and at least doubles. There $h(t)\le2^{-t/2}$, giving a total below $2^{-31}$.
3. Outside this range, average $G_r$ over a period with measure $du/u$ and divide by $\log(1/r)$. The average is $(1-r)^2/(2\log(1/r))$ since $\int_0^\infty t e^{-t}\,dt=1$. Its derivative has the sign of $1-r+2r\log r$, which first falls and then rises to zero. It is positive at $1/5$ and negative at $2/5$. Both endpoint averages are below $0.200602$, using $\log 5>1.6$ and $\log(5/2)>0.91$.

For the interval checks, the code bounds $e^{-t}$ from below and above by $(1-t/B)^B$ and $(1+t/B)^{-B}$ with $B=2^{40}$ for $0\le t<64$. It rounds outward after each squaring and uses $0\le e^{-t}\le2^{-64}$ beyond that. The numerical bounds for the geometric rules are separate from the Lean proof.

Can a rule with varying ratios $x_{j+1}/x_j$ smooth out the low points of the geometric curve without losing too much of the average?

## Related work

Bruss and Grübel study [the multiplicity of the maximum in a discrete random sample](https://www.ivfm.uni-hannover.de/fileadmin/stochastik/Publications/Gruebel/rg_On_the_multiplicity_of_the_maximum.pdf). Their discussion of logarithmic oscillations in the geometric case helps explain why the question uses a lower limit.

This AI-assisted proposal and its arguments have not undergone independent mathematical review. Novelty and open status remain unverified.

[Back to the collection](../README.md)
