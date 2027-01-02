# One last lap to level the circle

**EE-600 · Pairwise independence and discrete transport**

> **Place m−1 labelled tokens on a cycle of m ≥ 3 sites. Each location is uniform and every pair is independent. Split their unit masses and transport them in either direction until each site holds (m−1)/m. Work is mass times edges travelled. Let Mₘ be the largest possible expected optimal work divided by m. Does √(m/12) − Mₘ tend to a finite, strictly positive constant?**

## A different trip around the circle

The first question asked how much of a [circle](empty-arc.md) can stay empty when every pair of points is independent. We came back for [an empty arc](one-empty-arc.md), [parking](last-empty-space.md), [toppling](one-hole-on-the-ring.md), [cutting the circle](one-cut-on-the-circle.md) and [a long walk](longest-wait.md). This time every token can move. The shipment sees the whole placement before choosing its routes.

Four units on five sites leave $4/5$ at each site after balancing. For the row `21001`, the successive surpluses in fifths are $6,1,-4,-4,1$. The cumulative heights on the incoming edges are $0,6,7,3,-1$. Subtract three and the flow becomes $-3,3,4,0,-4$ in fifths. Its total work is $14/5$, or $14/25$ per edge. Try closing another edge in the reader.

In general let $h_0=0$ and $h_{i+1}-h_i=a_i-(m-1)/m$ for site counts $a_i$. Conservation allows exactly one free circulation. A median minimizes absolute deviations, so the work per edge is

$$W(a)=\min_c\frac1m\sum_i|h_i-c|,\qquad T(a)=m^2W(a)=\min_k\sum_i|mh_i-mh_k|.$$

## The five-site optimum

Choose the following rows with the indicated probabilities, rotate uniformly and label the tokens uniformly. Define $C_d(a)=\sum_i a_i a_{i+d}$ cyclically.

| Counts | Probability | $C_1$ | $C_2$ | $T$ |
| --- | ---: | ---: | ---: | ---: |
| 21001 | 12/25 | 4 | 1 | 14 |
| 20200 | 9/25 | 0 | 4 | 12 |
| 11110 | 4/25 | 3 | 3 | 6 |

Every nonzero displacement has expected count $(m-1)(m-2)/m$, here $12/5$. The remaining ordered pairs have displacement zero. These constraints give exactly the required labelled pair law after random rotation and labelling. Conversely, symmetrizing preserves the score, which justifies the count formulation in Lean.

For every one of the 70 five-site count rows,

$$T+4C_1+6C_2\le36.$$

Taking expectations gives $\mathbb E T\le12$, attained by the table. Lean proves both sides of this optimum. Selecting the single most costly row would violate the moment constraints.

## A positive loss

Let $i$ be an independent uniform edge, and let $y_i=h_i-\overline h$ be the height relative to its row mean. A length $d$ increment is a centered token count, so pairwise independence gives

$$\mathbb E(y_{i+d}-y_i)^2=(m-1)(d/m)(1-d/m).$$

Average over all $d$ and divide by two. For a maximizing law,

$$M_m\le\mathbb E|y_i|\le A,\qquad A^2=\mathbb E y_i^2=\frac{(m-1)(m^2-1)}{12m^2}.$$

Here $A=\sqrt{m/12}+o(1)$. Along any subsequence of bounded loss, $D=\mathbb E(|y_i|-A)^2=2A(A-\mathbb E|y_i|)=O(A)$. Thus $y_i/A$ approaches its sign in mean square, choosing a fixed sign for zero.

Fix $0<\alpha<1$ and put $l=\lfloor\alpha m\rfloor$. At lag $l$ the normalized squared increment tends in expectation to $12\alpha(1-\alpha)$. The probability of opposite signs tends to $3\alpha(1-\alpha)$. The two directions are equally frequent because shifting preserves the sign distribution.

Consider arcs from above $(1-\varepsilon)A$ to below $-(1-\varepsilon)A$ for fixed $0<\varepsilon<1$. Their probability still tends to $3\alpha(1-\alpha)/2$. The walk can jump upwards, but each step down is at most one. The sum of $(|y|-A)^2$ along each such arc is at least

$$\int_{-(1-\varepsilon)A}^{(1-\varepsilon)A}(A-|x|)^2\,dx-O(A^2)=\frac{2A^3}{3}(1-\varepsilon^3)-O(A^2).$$

Indeed successive record lows cross the interval with mesh at most one. On averaging, the sum over $l$ steps has expectation $lD$. Sending $m$ to infinity and then $\alpha,\varepsilon$ to zero gives $\liminf D/A\ge1/12$. Thus the loss has lower limit at least $1/24$.

## Building two levels at many scales

Here is an informal construction for every large $m$. Write $n=m-1$ and let $K$ be the largest power of two at most $\sqrt m$. Partition a continuous circle into $K$ equal blocks. Start with a uniformly permuted list of block counts as equal as possible, summing to $n$. Its mean is $n/K$ in each block and covariance $\beta P_K$ with $P_K=I-\mathbf1\mathbf1^\top/K$ and $\beta=O(1)$.

Independently choose a power of two $d$ between $1$ and $K/2$ with probability

$$p_d=\frac{3}{4d^2(1-K^{-2})}.$$

Place alternating changes $+H,-H$ at $2d$ equally spaced blocks and zero elsewhere. Rotate by a uniform number of blocks. Independently randomize the integer $H$ between the floor and ceiling of the square root of the desired second moment

$$\mathbb E H^2=(n-K\beta)(1-K^{-2})/3.$$

Then $H=\sqrt{m/3}+O(1)$ and no count becomes negative.

**Why these probabilities?** The unnormalized Fourier transform of the change at frequency $k$ is a geometric sum. Its magnitude is $2dH$ when $k/d$ is an odd integer and zero otherwise. Every $1\le k<K$ selects exactly one $d$. The expected squared magnitude is $n-K\beta$ at every nonzero frequency. Lean checks the normalization $p_d\cdot 4d^2\mathbb E H^2=n-K\beta$ for these choices. Uniform rotation kills cross terms between distinct frequencies. Dividing by $K$ to use an orthonormal transform gives change covariance $(n/K-\beta)P_K$.

The final counts therefore have covariance $(n/K)P_K$. Their expected number of ordered distinct labels at any given pair of blocks, including a repeated block, is $n(n-1)/K^2$. Label uniformly, then choose locations independently and uniformly within assigned blocks. Every pair is independent and uniform on the continuous circle. Bin them into $m$ equal sites, starting at the same origin.

**Why is the work large?** Conditional on the wave, the expected mass has uniform background plus that wave spread uniformly within blocks. Cumulative excess at the $m$ site boundaries is a sample of two alternating levels separated by $H$, with $2d$ ramps of width $1/K$. The transport cost is convex in the input by averaging flows. It suffices to estimate the cost of this conditional mean.

Replace each ramp by a jump at its starting boundary. At most $2d(m/K+1)$ samples change, each by at most $H$. The ideal levels occupy equal total lengths, so their sample counts differ from $m/2$ by at most $2d$. The median cost of the original mean is consequently at least $H/2-O(dH/K+dH/m)$. Since $\mathbb E d$ is bounded and $K$ is comparable to $\sqrt m$, we obtain

$$M_m\ge\sqrt{m/12}-O(1).$$

## Exact small cases

The experiment checks attaining lotteries and matching linear bounds in rational arithmetic. At fourteen sites it visits 742,900 rows up to rotation. Compare the capped minimum $C_m$ from [EE-598](leveling-minimum.md) and capped maximum $B_m$ from [EE-599](leveling-capped.md) with the unrestricted maximum.

| Sites | $C_m$ | $B_m$ | $M_m$ | $\sqrt{m/12}-M_m$ |
| ---: | ---: | ---: | ---: | ---: |
| 3 | 8/27 | 8/27 | 8/27 | 0.20370 |
| 4 | 13/32 | 13/32 | 13/32 | 0.17110 |
| 5 | 264/625 | 12/25 | 12/25 | 0.16550 |
| 6 | 53/108 | 121/216 | 143/252 | 0.13965 |
| 7 | 178/343 | 208/343 | 1068/1715 | 0.14102 |
| 8 | 55/96 | 675/1024 | 1937/2816 | 0.12864 |
| 9 | 436/729 | 56/81 | 16459/22599 | 0.13772 |
| 10 | 5741/9000 | 1863/2500 | 2039/2575 | 0.12103 |
| 11 | 147876/224939 | 1030/1331 | 248492/302137 | 0.13498 |
| 12 | 9623/13824 | 593/720 | 173429/195912 | 0.11476 |
| 13 | 701956/990847 | 1880/2197 | 2006/2197 | 0.12777 |
| 14 | 9426/12691 | 733871/814282 | 587998/601965 | 0.10333 |

The odd and even sizes separate visibly in this range. The bounds leave room for different subsequential limits, even though the leading term is the same.

## Further reading

[Transportation Distances on the Circle and Applications](https://arxiv.org/abs/0906.5499) develops circular transport and the reduction to a suitable cut.

[Tight Probability Bounds with Pairwise Independence](https://arxiv.org/abs/2006.00516) studies other extremal problems with fixed pairwise information.

[Lean statements and supporting proofs](../Leveling/Maximum.lean) · [Reproduce the experiments](../experiments/leveling.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
