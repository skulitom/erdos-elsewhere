# What does a limit on the slope cost?

**EE-599 · Extremal probability and optimal transport**

> **Place m−1 labelled tokens on a cycle of m ≥ 3 sites. Each location is uniform, every pair is independent and no site ever holds more than two tokens. Split their unit masses and transport them in either direction until each site holds (m−1)/m. Work is mass times edges travelled. Let Bₘ be the largest possible expected optimal work divided by m. Is liminf as m → ∞ of (√(m/12) − Bₘ) at least 1/6?**

## Six sites

In [EE-598](leveling-minimum.md) we tried to make the work small. Here the law tries to make it large, while each shipment is still chosen as cheaply as possible. Use the same cumulative excess $h_0=0$, $h_{i+1}-h_i=a_i-(m-1)/m$ for a count row $a$. The least work per edge is $W=\min_c m^{-1}\sum_i|h_i-c|$. Put $T=m^2 W$.

| Counts | Weight | $T$ |
| --- | ---: | ---: |
| 221000 | 1/12 | 27 |
| 211001 | 1/3 | 21 |
| 210200 | 1/12 | 17 |
| 210020 | 1/2 | 19 |

Rotate uniformly and assign labels uniformly. Each correlation $C_d=\sum_i a_i a_{i+d}$ for $0<d<6$ has expectation $10/3$, which is exactly the pair constraint. Lean checks the lottery and the matching bound $4T+8C_1+14C_2+9C_3\le184$ on every capped row. Thus $B_6=121/216$. Without the cap the answer is $143/252$.

At eight sites the difference $\sqrt{m/12}-B_m$ is about $0.1573$, below $1/6$. The question concerns the eventual lower limit.

## A loss from crossing zero

Here and below expectations include a uniform edge $i$. Center the heights by the **row mean**, writing $y_i=h_i-\overline h$. Counting tokens in a length $d$ arc gives

$$\mathbb E(y_{i+d}-y_i)^2=(m-1)(d/m)(1-d/m),\qquad A^2=\mathbb E y_i^2=\frac{(m-1)(m^2-1)}{12m^2}.$$

The second identity averages the first over all $d$ and divides by two. Use a maximizing law, which exists by finite-dimensional compactness. Then

$$D=\mathbb E(|y_i|-A)^2=2A(A-\mathbb E|y_i|)\le 2A(A-B_m).$$

For the lower limit it suffices to consider subsequences where the deficit is bounded. Then $D=O(A)$, so $y_i/A$ differs in mean square by $o(1)$ from its sign, choosing either sign at zero. For fixed $0<\alpha<1$ take $l=\lfloor\alpha m\rfloor$. Applying the increment identity to these two approximate signs gives

$$\Pr(\text{opposite signs at distance }l)=3\alpha(1-\alpha)+o(1).$$

The same estimate holds if we also require both magnitudes to exceed $A/2$.

## Keep some of the short increments too

The cap gives $|y_{i+1}-y_i|\le L=1+1/m$. Take $t=\lfloor A/L\rfloor$ and $f(x)=2\max(A/2-|x|,0)^2$. Lean proves the scalar inequality

$$(|x|-A)^2+(|z|-A)^2\ \ge\ (x-z)^2/2+f(x)+f(z)\qquad (|x-z|\le A).$$

Apply it at lag $t$. The increment term already contributes $(1+o(1))A/2$ to the lower bound on $2D$. We still have $2\mathbb E f(y_i)$.

Every long arc counted above crosses the support of $f$. Its sum of $f$ over the $l$ starting vertices of its steps is at least $(1-o(1))A^3/6$. Indeed a crossing with steps of size at most $L$ samples the interval from $-A/2$ to $A/2$ with mesh at most $L$. Use successive record heights in the direction of crossing. A lower Riemann sum, divided by $L$, gives the estimate since $\int f=A^3/6$ and $L\to1$.

Average over all starts. Every vertex occurs $l$ times in the sums, so

$$\mathbb E f(y_i)\ \ge\ \big(3\alpha(1-\alpha)+o(1)\big)\frac{A^3}{6l}.$$

Divide by $A$, pass to the lower limit, then let $\alpha$ decrease to zero. This gives at least $1/24$. Hence the deficit has lower limit at least $1/8+1/48=7/48$. Is the extra $1/48$ needed to reach the proposed $1/6$ also forced?

## Why the loss stays bounded

This construction adapts the alternating blocks of [EE-600](leveling-maximum.md) to the cap. We spell out the rounding because a construction only for divisible sizes would leave the general upper bound on the deficit unsettled.

Start with $m$ tokens. A reference row has counts $1+X_i$. For odd $m$ choose one zero among the $X_i$ and equally many signs of each kind. For even $m$ choose zero or two zero entries with equal chances, again balancing the signs. Permute uniformly. The expected number of zeros is one, so the centered vector $X$ has covariance $P_m=I-\mathbf1\mathbf1^\top/m$. This is exactly the pairwise condition after uniform labelling.

Take $K$ the largest power of two at most $\sqrt m$, and $\ell$ the largest even integer at most $m/K$. Only large $m$ matter. Write $U=K\ell$, $R=m-U<2K$. Keep the last $R$ entries of the reference row. Condition on them and on the number $J$ of zeros in the first $U$ entries. Their sum $S$ on those first entries is forced. In particular $|S|\le R$ and $S\equiv J\pmod2$. The conditional reference mean on the first $U$ sites is $S/U$ and the covariance is $\gamma P_U$, where

$$\gamma=(U-J-S^2/U)/(U-1)=1+O(1/U).$$

We replace this first part while matching both moments.

1. Make $K$ blocks of length $\ell$. Choose bounded integer residuals with sum $S$ and exactly $J$ odd entries. For $S\ge0$, put a one at $J$ positions and distribute the remaining $(S-J)/2$ units of size two as evenly as possible, allowing negative units. For $S<0$ negate the vector for $-S$. Randomly permute the residuals. Their covariance is $\beta P_K$ with $\beta=O(1)$.
2. Independently pick $d=1,2,4,\ldots,K/2$ with probability $3/(4d^2(1-K^{-2}))$. Put alternating values $+H,-H$ at $2d$ equally spaced blocks and zero elsewhere, then rotate uniformly. Randomize $H$ between neighboring even integers to obtain
   $$\mathbb E H^2=K(\ell\gamma-\beta)(1-K^{-2})/3.$$
   The Fourier calculation in EE-600 gives covariance $(\ell\gamma-\beta)P_K$ for this wave. Thus the block sums, residuals plus wave, have covariance $\ell\gamma P_K$.
3. Fill each block independently conditional on its sum, using a uniform arrangement of signs with that sum and one zero exactly when the sum is odd. This is feasible for sufficiently large $m$ since $H=\sqrt{m/3}+O(1)$ and $\ell\ge\sqrt m-2$.

The site means are $S/U$, and the diagonal second moments are $1-J/U$. Between blocks the covariance is the block covariance divided by $\ell^2$. Within any block distinct pairs have equal covariance by permutation symmetry. Each covariance row sums to zero, fixing this last number as well. This proves the required conditional moment match. After uniform labelling delete one uniform label. Every remaining pair has the prescribed law, and the cap holds.

Condition now only on $|S|,J$ and the wave. The reference law is symmetric under sign reversal and the wave law depends on $S$ only through its magnitude. Thus the residuals and the retained tail average to zero. After deletion the conditional mean excess on a block is its wave entry times $(m-1)/(m\ell)$.

The cost is convex in the excess vector, since flows can be averaged. It therefore suffices to lower-bound the cost of this conditional mean. On the first $U$ sites the cumulative profile has two equal-duration plateaus separated by $2d$ ramps. Replacing the ramps by jumps at the block boundaries changes the mean absolute deviation from any constant by at most $2dH/K$. Dropping the nonnegative tail cost, we get

$$B_m\ge\mathbb E\left[\frac Um\frac{m-1}{m}\frac H2-\frac{2dH}{K}\right]=\sqrt{m/12}-O(1),$$

since $\mathbb E d$ is bounded. In particular the deficit is on a constant scale. This asymptotic construction and the crossing argument are informal.

## Further reading

[Transportation Distances on the Circle and Applications](https://arxiv.org/abs/0906.5499) develops circular transport and the reduction to a suitable cut.

[Tight Probability Bounds with Pairwise Independence](https://arxiv.org/abs/2006.00516) studies other extremal problems with fixed pairwise information.

[Lean statements and supporting proofs](../Leveling/Capped.lean) · [Reproduce the experiments](../experiments/leveling.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
