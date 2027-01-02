# How cheap is transport without triples?

**EE-598 · Harmonic analysis and transport**

> **Place m−1 labelled tokens on a cycle of m ≥ 3 sites. Each location is uniform, every pair is independent and no site ever holds more than two tokens. Split their unit masses and transport them in either direction until each site holds (m−1)/m. Work is mass times edges travelled. Let Cₘ be the least possible expected optimal work divided by m. Does Cₘ/log m tend to π²/(28ζ(3)), with natural logarithms and ζ(3) = 1 + 1/2³ + 1/3³ + …?**

## Balancing by cutting one edge

Write $a_i$ for the number at site $i$ and $\rho=(m-1)/m$. Start with $h_0=0$ and put $h_{i+1}=h_i+a_i-\rho$. The walk closes. A signed clockwise flow into site $i$ has to be $h_i-c$ for a single constant $c$, by conservation. Opposite transfers cancel and a median minimizes the sum of absolute values. Thus the work per edge is

$$W(a)=\min_c\frac1m\sum_i|h_i-c|=\frac{T(a)}{m^2},\qquad T(a)=\min_k\sum_i|H_i-H_k|,\quad H_i=mh_i.$$

One can always choose a median among the heights, leaving an edge unused. In the reader, choose which edge to close. For `20110` the heights in fifths are $0,6,2,3,4$. Cutting at height three costs $8/25$. Cutting at zero costs $15/25$.

The unconstrained minimum tends to just $1/2$, as shown at the end of this note. The cap prevents the rare event that makes that possible. [EE-599](leveling-capped.md) asks about the opposite extreme under the same cap.

## Five sites, exactly

As in [EE-500](longest-wait.md), choose a count row, rotate uniformly and distribute the labels uniformly. Put $C_d(a)=\sum_i a_i a_{i+d}$, with cyclic indices. The moment equations

$$\mathbb E C_d=(m-1)(m-2)/m,\qquad 1\le d<m$$

are necessary and sufficient for this procedure to give uniform pairwise independent locations. They count ordered pairs with each nonzero displacement. Subtracting from the total gives the count at displacement zero. Symmetrizing any law this way preserves the cost, so the finite laws used in Lean give the same optimum.

| Row | Weight | $C_1$ | $C_2$ | $T$ |
| --- | ---: | ---: | ---: | ---: |
| 22000 | 9/25 | 4 | 0 | 16 |
| 20110 | 12/25 | 1 | 4 | 8 |
| 11110 | 4/25 | 3 | 3 | 6 |

Every allowed row satisfies $5T+16C_1+22C_2\ge144$. Lean checks this inequality and combines it with the moments to match the table's cost of $264/625$. The experiment repeats both sides of this calculation through fourteen sites.

## Why logarithms enter

At an independent uniform edge $i$, the increment over $d$ sites is a centered count. Pairwise independence fixes its second moment,

$$\mathbb E(h_{i+d}-h_i)^2=(m-1)(d/m)(1-d/m).$$

Sum this divided by $d^2$ over $1\le d<m$ to get $\log m+O(1)$. On the other hand the slope bound is $L=1+1/m$. Write $x_i=|h_i-c|$ for a row median $c$. The squared increment is at most

$$\min(Ld,2x_i)^2+\min(Ld,2x_{i+d})^2.$$

Indeed the larger distance from $c$ alone suffices. Sum after division by $d^2$. Each endpoint contributes at most $\int_0^\infty\min(L,2x/t)^2\,dt=4Lx$, by monotonicity. Consequently $8LC_m\ge\log m-O(1)$.

## A construction for every length

First use $m$ tokens with counts $1+X_i$, where $\sum X_i=0$, $\mathbb E X_i=0$ and $\mathbb E X_i X_j=\mathbf1_{i=j}-1/m$. Random labelling gives the required pair moments since the expected ordered pair count at each pair of sites is $1-1/m$. Delete a uniform label to get $m-1$ tokens. Each partial sum changes by at most one after recentering.

Here is a recursive way to keep the partial sums small. For even length $n=2s$, construct balanced signs with zero means and common off-diagonal moment $-1/(n-1)$. At length two use a fair ordering of the two signs. For larger $n$, let $e$ be zero or one according to the parity of $s$. Choose a single fair sign on the first half and its opposite throughout the second half with probability

$$p=\frac{s^2/(2s-1)-e}{s^2-e}.$$

Otherwise use independent balanced halves for even $s$. For odd $s$ give the halves sums $+1,-1$ in random order, independently conditional on these sums. To make such a half, take a balanced row of length $s+1$, omit the last sign and flip the retained signs together if needed. Each resulting mean is the prescribed sum divided by $s$, by the common pair moment with the omitted sign. Products inside a half are unchanged by flipping. Reverse the second half to measure its partial sums from the right endpoint.

Within-half moments are constant, as are cross-half moments. The squared first-half sum has expectation $s^2/(2s-1)$ by design. Expanding its square and using the opposite second-half sum gives $-1/(2s-1)$ for both types of distinct pair.

Let $F(n)$ be the expected sum of absolute prefix sums divided by $n$, starting at zero. The single long wave contributes $ps/2$. For the other case put $b=s+e$. Omitting an endpoint and reversing as above bounds the contribution by $(1-p)(b/s)F(b)$. Thus

$$F(n)\le 1/4+O(1/n)+(1+O(1/n))F(b).$$

The lengths are halved with rounding to the next even integer. Their reciprocals along the chain have bounded sum. More precisely, above any length $r\ge 4$ the sum is $O(1/r)$ by geometric growth going backwards. Unrolling gives $F(n)\le(\log_2 n)/4+O(1)$, since the accumulated factor at a term of size $r$ is $1+O(1/r)$.

For even $m$ replace the entire balanced row by zeros with probability $1/m$. For odd $m$ insert one zero in a uniformly chosen slot of a balanced row of length $m-1$. Both give the desired moments. The insertion duplicates just one uniformly chosen partial sum, so it preserves the bound. Taking the flow constant zero gives the claimed logarithmic upper bound.

## The proposed number

A centered triangular wave $f$ of period one with slopes $\pm1$ has mean absolute value $1/8$. Its nonzero Fourier coefficients have magnitudes $1/(\pi^2 k^2)$ for odd $k$. The continuum version of the increment sum is

$$\int_0^\infty\int_0^1\frac{(f(x+t)-f(x))^2}{t^2}\,dx\,dt
=2\pi^2\sum_k |k|\,|\widehat f(k)|^2=\frac{7\zeta(3)}{2\pi^2}.$$

Here $\int_0^\infty(1-\cos u)u^{-2}\,du=\pi/2$. Dividing the mean absolute value by that energy suggests $0.2932356\ldots$ as the coefficient. This leaves two issues. Could a different profile do better? Can nearly triangular profiles at different scales meet **all** the count moments?

## What happens without the cap

Here is a separate argument for the exact unrestricted minimum. Put $b=\lfloor m^2/4\rfloor$, $Q_0=m(m^2-1)/12$ and $Q=\sum_i(H_i-\overline H)^2$. Averaging the increment formula over $d$ and using the pair formula for variance gives $\mathbb E Q=(m-1)Q_0$. We claim the following deterministic inequality.

$$Q-Q_0\le\frac{mQ_0}{b}(T-b).$$

Sort the $H_i$ into increasing order and call the successive gaps $g_i$ for $1\le i<m$. They are at least one because $H_i\equiv i\pmod m$. No gap exceeds $m-1$, since the cyclic walk must cross it downwards and can drop at most $m-1$ in one step. Write $w_i=\min(i,m-i)$ and $K_{ij}=\min(i,j)(m-\max(i,j))$. Expanding pair differences gives

$$T=\sum_i w_i g_i,\qquad Q=\frac1m\sum_{i,j} K_{ij}g_i g_j.$$

At all gaps one these are $b,Q_0$. The difference of the two sides of the claim is strictly convex in each gap separately, so its maximum on the box occurs at a vertex, with equality impossible for any non-endpoint gap once the claimed bound is shown.

Let $S$ be the indices where $g_i=m-1$, all others being one. The right side minus the left side of the claim, divided by $m-2$, is

$$\sum_{i\in S,\ j\notin S}\left(\frac{m-2}{m}K_{ij}+\frac{m}{2b}w_iw_j(w_i-w_j)\right).$$

For the expansion, use $\sum_jK_{ij}=mi(m-i)/2$, $\sum_iw_i=b$ and $\sum_iw_i^2=mb-2Q_0$. Each summand is nonnegative since $K_{ij}\ge w_iw_j$ and

$$\frac{m}{2b}(\lfloor m/2\rfloor-1)\le\frac{m-2}{m}.$$

For odd $m$ this last inequality is strict. For even $m$ a vanishing cross term requires $w_i=1$ and $w_j=m/2$. If both sets are nonempty this is possible for every cross term only at $m=4$, where the gaps $3,1,3$ would repeat a residue. Hence all gaps are equal at equality. Their residues force the cyclic walk either to climb by ones with a single fall, or to fall by $m-1$ with a single jump.

So equality means either one token everywhere except one vacancy, or all tokens at one site. Choose the latter with probability $1/m$, the former otherwise, rotating and labelling uniformly. Two labels coincide with probability $1/m$ and all distinct pairs of sites are equally likely conditional on separation. This attains the lower bound obtained by averaging the claim,

$$\min\mathbb E W=\frac{2(m-1)b}{m^3}.$$

At five sites this is $48/125$, below the capped minimum. The experiment checks the deterministic inequality and equality cases through fourteen sites. Lean also verifies that the cross terms above are nonnegative after clearing denominators. The remaining general arguments are informal.

## Further reading

[Transportation Distances on the Circle and Applications](https://arxiv.org/abs/0906.5499) develops circular transport and the reduction to a suitable cut.

[Fractional Laplacian on the torus](https://arxiv.org/abs/1209.6104) gives background on the periodic fractional energy motivating the constant.

[Lean statements and supporting proofs](../Leveling/Minimum.lean) · [Reproduce the experiments](../experiments/leveling.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
