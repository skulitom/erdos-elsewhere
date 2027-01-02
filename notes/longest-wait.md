# The longest walk to the next token

**EE-500 · Limited independence and harmonic analysis**

> **Place m−1 labelled tokens on a circle of m ≥ 3 sites. Each location is uniform and every pair is independent. Start at an independent uniform site and walk clockwise until reaching an occupied site, taking zero steps if already there. Let Mₘ be the largest expected number of steps over all such laws. Does Mₘ − (4/π²) log m tend to a finite real limit, with natural logarithms?**

## One more lap

[EE-001](empty-arc.md) began with pairwise independent points on a circle. We returned to an [empty arc](one-empty-arc.md), a [parking space](last-empty-space.md), a [hole after toppling](one-hole-on-the-ring.md) and a [cut through the crowd](one-cut-on-the-circle.md). This time a single visitor arrives. The tokens stay put.

With fully independent tokens the probability of walking at least $t$ steps is $(1-t/m)^{m-1}$ for $1\le t\le m$. The mean stays bounded. With only pairwise independence, even though every fixed arc still has the same count variance, the maximum mean grows logarithmically. Compare the [shortest wait](shortest-wait.md).

Write $a_i$ for the count at site $i$. An empty run of $g$ sites contributes $g(g+1)/2$ to the sum $W$ of the waits from all sites. The visitor sees $\mathbb E W/m$.

## Five sites

Choose one of these rows, rotate it uniformly, and assign the labels uniformly. Write $C_d=\sum_i a_i a_{i+d}$ with cyclic subscripts.

| Counts | Probability | $C_1$ | $C_2$ | Waits in site order |
| --- | ---: | ---: | ---: | --- |
| 22000 | $3/10$ | 4 | 0 | 0, 0, 3, 2, 1 |
| 20200 | $3/10$ | 0 | 4 | 0, 1, 0, 2, 1 |
| 11110 | $2/5$ | 3 | 3 | 0, 0, 0, 0, 1 |

Each nonzero offset has expected count $12/5$, and the mean wait is $17/25$. For any $m$, the conditions $\mathbb E C_d=(m-1)(m-2)/m$ for $1\le d<m$ are necessary by counting ordered pairs of distinct labels. With the two randomizations above they suffice. The count for offset zero follows by subtraction from the total number of ordered pairs.

For every five-site row of mass four,

$$ 4W+7C_1+9C_2\le52. $$

Lean checks all 70 rows, averages this inequality and verifies the attaining lottery. The experiment uses the same method with exact fractions for larger sizes. The last column subtracts $(4/\pi^2)\log m$.

| Sites | Exact maximum | Mean steps | Remainder |
| ---: | ---: | ---: | ---: |
| 3 | $5/9$ | 0.55556 | 0.11030 |
| 4 | $9/16$ | 0.56250 | 0.00066 |
| 5 | $17/25$ | 0.68000 | 0.02772 |
| 6 | $3/4$ | 0.75000 | 0.02383 |
| 7 | $403/490$ | 0.82245 | 0.03380 |
| 8 | $1297/1536$ | 0.84440 | 0.00164 |
| 9 | $1978/2241$ | 0.88264 | -0.00786 |
| 10 | $1336/1475$ | 0.90576 | -0.02744 |
| 11 | $1131/1210$ | 0.93471 | -0.03712 |
| 12 | $259657/269856$ | 0.96221 | -0.04489 |
| 13 | $100925/101569$ | 0.99366 | -0.04588 |
| 14 | $1037021/1019760$ | 1.01693 | -0.05264 |

The table alone is too short to distinguish convergence from slow drift. Here is the reason for subtracting that particular logarithm. The rest of this note is an informal argument, including the approximation and rounding steps.

## A semicircle and its boundary derivative

We use Fourier transforms with the exponential $e^{-2\pi i x\xi}$. Put $g_r(x)=\sqrt{(r^2-x^2)_+}$ on the real line. Let $P_y$ denote convolution with the Poisson kernel $y/(\pi(x^2+y^2))$. For $z=x+iy$ in the upper half-plane,

$$ P_y g_r(x)=\operatorname{Im}\big(\sqrt{z^2-r^2}-z\big), $$

using the branch asymptotic to $z$. Indeed the right side is harmonic, has boundary values $g_r$ and tends to zero at infinity. Differentiating in $y$ and taking the boundary limit gives the function

$$ \phi_r(x)=
\begin{cases}
-1 & |x|<r,\\
|x|/\sqrt{x^2-r^2}-1 & |x|>r.
\end{cases} $$

The derivatives converge in $L^1$. In the differentiated formula $\operatorname{Re}(z/\sqrt{z^2-r^2}-1)$ the two singularities are bounded by constants times inverse square roots of distance to the endpoints. The tails are $O_r(|x|^{-2})$ uniformly for $0<y\le1$.

Since the Poisson multiplier is $e^{-2\pi y|\xi|}$, we get $\widehat\phi_r(\xi)=-2\pi|\xi|\widehat g_r(\xi)$. Pair the negative derivative with $g_r$ and let $y$ decrease to zero. Plancherel and monotone convergence give

$$ \int_{\mathbb R}2\pi|\xi|\,|\widehat g_r(\xi)|^2\,d\xi
=-\int g_r\phi_r=\int g_r=\frac{\pi r^2}2. $$

In particular, for $\phi=\phi_{1/2}$ the quantity used in the construction below is

$$ I=\int_0^\infty|\widehat\phi(u)|^2\,\frac{du}{u}=\frac{\pi^2}{8}. $$

## Upper bound from the empty stretches

On the unit circle let $f=a_i-\rho$ on bin $i$ of length $1/m$, where $\rho=(m-1)/m$. The function has mean zero. Define

$$ Q=\sum_{k\ne0}\frac{|\widehat f(k)|^2}{|k|}. $$

For $k\ne0$, pairwise independence cancels the mixed terms in the Fourier sum over labels, giving

$$ \mathbb E|\widehat f(k)|^2=\frac{m-1}{m^2}
\left(\frac{\sin(\pi k/m)}{\pi k/m}\right)^2. $$

At nonzero multiples of $m$ both sides vanish by integration over a bin. Summing up to $m$ and bounding the tail by a constant times $m^2\sum_{k>m}k^{-3}$ gives $\mathbb E Q\le(2\log m+O(1))/m$.

For each empty interval of length $\ell=g/m$ put a semicircle of radius $\ell/2$ on it. Write $G$ for their sum, extended periodically. Then

$$ D=\sum_{k\ne0}2\pi|k|\,|\widehat G(k)|^2\le\int_0^1 G=\frac\pi8\sum\ell^2. $$

To see the inequality, choose the cut in an occupied bin. Express $D$ as the limit of $\int_0^1 G(G-P_yG)/y$ as $y$ decreases to zero. On each semicircle the other copies can only increase $P_yG$, by positivity of the kernel. The corresponding single-interval limit on the line is its area by the preceding calculation.

On the support of $G$ the function $f$ equals $-\rho$. Weighted Cauchy–Schwarz gives

$$ \rho^2\left(\int_0^1G\right)^2
=\left|\int_0^1 fG\right|^2\le QD/(2\pi). $$

Thus $\sum\ell^2\le4Q/(\pi^2\rho^2)$. Finally $W/m=(m/2)\sum\ell^2+\tfrac12\sum\ell$, proving

$$ M_m\le\frac4{\pi^2}\log m+O(1). $$

## Lower bound in three steps

The derivative $\phi$ is $-1$ throughout a hole of length one. Its positive part redistributes the missing mass near the ends. We will use scaled versions of this profile, leave a little room in every Fourier mode for rounding, then turn the profiles into integer token counts.

### 1. Make profiles with a prescribed covariance

Fix $R>1$ and $0<\delta<1$. Truncate the positive part of $\phi$ outside $[-R,R]$ and multiply what remains of the positive part by a constant so its integral is one. Leave the negative part unchanged. Call the resulting mean-zero function $\psi$, and define $I_R$ like $I$ using $\psi$.

We have $I_R\to I$ as $R\to\infty$. Indeed the profiles converge in $L^1$. At low frequency their transforms are uniformly $O(\sqrt u)$ by mean zero and the bounded absolute moment of order $1/2$. For $u\ge1$, split each positive tail at distance $1/u$ from its singular endpoint. The first piece has mass $O(1/\sqrt u)$ and monotonicity on the rest gives the same Fourier bound by integration by parts. The negative interval contributes $O(1/u)$. These bounds allow dominated convergence.

Take a large integer $B$ and a circle of length $B$ with unit bins. For $2\le t\le B/(2R)$, periodize $\psi(x/t)$ and translate uniformly around the circle. Let $v_j$ be its integral on bin $j$. Then $v_j\ge-1$ and $\sum_j v_j=0$. Use the following **measure of profiles**, whose total mass need not be one,

$$ d\mu=\frac{(1-\delta)B}{I_R}\frac{dt}{t^3}
\quad\text{times uniform translation}. $$

Write $P=I_B-\mathbf1\mathbf1^{\mathsf T}/B$ for projection onto the mean-zero vectors. We claim that $\int vv^{\mathsf T}\,d\mu\le(1-\delta)P$ as quadratic forms.

The matrix is circulant by translation invariance. For mode $1\le k<B$, its eigenvalue is $B$ times the integral of the squared modulus of $B^{-1}\sum_jv_j e^{-2\pi i kj/B}$. Before binning, the Fourier coefficient at integer $n$ has modulus $(t/B)|\widehat\psi(nt/B)|$. Integrating over a unit bin multiplies this by $|\operatorname{sinc}(\pi n/B)|$, where $\operatorname{sinc}(x)=\sin(x)/x$. Sampling the bin integrals at integer places keeps all $n\equiv k\pmod B$. The uniform translation kills cross terms between them.

For clarity, this computation can be made in $L^2$ of the translation variable. Each bin integral is bounded by the profile's total absolute mass. The contribution at $n$ to the eigenvalue is

$$ \frac{1-\delta}{I_R}\operatorname{sinc}^2(\pi n/B)
\int_2^{B/(2R)}|\widehat\psi(nt/B)|^2\,\frac{dt}t
\ \le\ (1-\delta)\operatorname{sinc}^2(\pi n/B). $$

Sum over $n=k+jB$. The squared sinc factors sum to one by Parseval on $[0,1]$ applied to $e^{2\pi i kx/B}$. This proves the claim.

Let $H(v)$ be the sum of squares of the lengths in bins of the runs where $1+v_j=0$, divided by $2B$. Cut between the last and first bins, so runs are counted linearly. With probability $1-t/B$ the width-$t$ hole misses this cut, and it contains at least $t-2$ complete bins. Consequently

$$ \int H\,d\mu
\ge\frac{1-\delta}{2I_R}\int_2^{B/(2R)}(1-t/B)(t-2)^2\frac{dt}{t^3}
=\frac{1-\delta}{2I_R}\big(\log B-O_R(1)\big). $$

### 2. Keep the holes and make the moments exact

For fixed $B,R,\delta$, round the entries of $1+v$ on a fine rational grid while keeping their sum $B$. Round down first, then add one grid step to as many entries with positive fractional remainders as needed. A zero stays zero. This gives finitely many profiles with uniformly small errors. Average over cyclic shifts to restore translation symmetry. The original measure was translation invariant, so this preserves the lower estimate for the integrated $H$ even though $H$ uses a cut.

The first moment is zero. By the slack $\delta$, for sufficiently fine rounding the second moment matrix is still strictly below $P$ on its range. Round the total weight of each orbit down to a nearby rational number, losing at most one unit in the integral of $H$. Now the residual matrix $A=P-\int vv^{\mathsf T}\,d\mu$ is rational, positive semidefinite and annihilates $\mathbf1$.

If $A\ne0$, take a positive diagonal entry $a$ and its column $c$. Subtract $cc^{\mathsf T}/a$ from $A$. The result remains positive semidefinite by minimizing the quadratic form along the chosen coordinate. Its row and column there vanish. Realize the subtracted matrix by the two profiles $\pm c/L$ of equal weight $L^2/(2a)$ each, with rational $L\ge\max_i|c_i|$ positive. The column sums to zero, so both profiles are valid. Repeat until the residual vanishes.

We have a finite list of rational profiles and weights $(v,w_v)$ satisfying

$$ \sum w_v v=0,\qquad \sum w_v vv^{\mathsf T}=P,\qquad
J=\sum w_v H(v)\ge\frac{1-\delta}{2I_R}\big(\log B-O_R(1)\big)-1. $$

The script checks this matrix repair and the resulting pair moments with fractions on four smaller families of profiles. It uses floating point only to suggest the initial shapes for this check.

### 3. Use the same list at many scales

Choose a positive integer $D$ divisible by every denominator in the **entries** of the profiles, large enough that $D\ge\sum w_v$. Begin with $b=DB^k$ sites and $b$ labels. In a block of $s=B L$ sites containing exactly $s$ labels, divide the sites into $B$ equal subblocks of length $L$.

* With probability $w_v/L$ choose profile $v$, putting $L(1+v_j)$ labels in subblock $j$. In each subblock place its labels independently and uniformly, then stop.
* With the remaining probability give each subblock exactly $L$ labels and recurse. At size $D$ use independent uniform positions.

In both cases allocate labels uniformly subject to the counts. Use independent randomness in distinct subblocks. All counts are integral, since each $L$ is a multiple of $D$. Their means equal $L$ and their covariance is $L P$. These are exactly the multinomial moments. In particular the expected count of ordered pairs of distinct labels in any given two subblocks, even the same one twice, is

$$ L^2+L(\mathbf1_{i=j}-1/B)-\mathbf1_{i=j}L
=s(s-1)/B^2. $$

Induction inside the subblocks therefore gives pairwise independent uniform sites. Lean checks this scalar identity and the quadratic minimization used in the repair.

A run of $g$ empty subblocks contributes at least $g^2L^2/2$ to $W$, even if other empty sites adjoin it. A reached block therefore contributes at least $sJ$ in expectation from the profile choices at that level alone. Count only the runs in blocks where recursion stops. These recorded intervals are disjoint, so their contributions add as lower bounds.

For a block of size $s$ the chance of being skipped is at most $\sum_{j\ge0}(\sum w_v)/(s B^j)$ by a union bound over ancestors. The losses in mean wait summed over the $k$ levels are bounded independently of $k$, because the block sizes form a geometric progression. Thus the mean wait is at least $kJ-O_{B,R,\delta}(1)$.

For arbitrary large $m$ take the largest such $b\le m/\log m$. Split the circle into consecutive blocks of length $b$ and a possible shorter remainder. Start with $m$ labels. With probability $1-1/m$ give each block exactly its length in labels, uniformly allocated, using the construction independently in full blocks and independent positions in the remainder. With probability $1/m$ select a block proportionally to length and put all labels independently and uniformly in it. For block lengths $s_i,s_j$, the pair probability of those two blocks is $s_i s_j/m^2$, including when $i=j$. This follows by adding the two branches, whose diagonal correction cancels. The sites are therefore pairwise independent.

Finally discard one fixed label. No wait can decrease. The full blocks occupy a fraction tending to one and $k/\log m\to1/\log B$. We conclude

$$ \liminf_{m\to\infty}\frac{M_m}{\log m}\ \ge\ \frac{J}{\log B}. $$

First send $B$ to infinity at fixed $R,\delta$, then let $\delta$ tend to zero and $R$ to infinity. The right side gives at least $1/(2I)=4/\pi^2$, matching the upper bound.

## What remains

The scale construction fixes the profile family before taking $m$ large. Its denominators can be enormous. It gives no uniform bound for how far the maximum might fall below the leading logarithm. Even a bounded two-sided error would be a useful step toward the limit in the question.

## Further reading

[Fractional calculus for power functions](https://arxiv.org/abs/1103.3387) computes fractional Laplacians of powers of the distance expression on a ball. The one-dimensional square-root case appears below.

[Fractional Laplacian on the torus](https://arxiv.org/abs/1209.6104) gives background on periodic fractional operators.

[Tight Probability Bounds with Pairwise Independence](https://arxiv.org/abs/2006.00516) studies extremal probabilities for sums of pairwise independent indicators.

[Lean statements and supporting proofs](../Intersections/Far.lean) · [Reproduce the experiments](../experiments/intersections.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
