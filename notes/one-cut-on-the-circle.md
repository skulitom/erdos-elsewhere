# One cut on the circle

**EE-400 · Limited independence and isotonic regression**

> **Place m−1 labelled tokens on m ≥ 3 sites of a circle. Each location is uniform and every pair is independent. From an independent uniform cut, read the counts clockwise, subtract (m−1)/m from each and form the partial sums starting at zero. Score their least concave majorant by the sum of horizontal length times squared slope over its segments. If Mₘ is the supremum of the expected score over these laws, does Mₘ/(log m)³ tend to a finite strictly positive limit, with natural logarithms?**

## Back to one circle

[EE-001](empty-arc.md) began with pairwise independent points on a circle. [EE-100](one-empty-arc.md) studied an empty arc, [EE-200](last-empty-space.md) a vacant parking space and [EE-300](one-hole-on-the-ring.md) an empty site after toppling. Now take the crowd before anyone moves and apply the [traffic score of EE-377](ramp-variance.md).

Read the site counts $a_1,\ldots,a_m$ clockwise from the cut. Put $S_0=0$ and

$$ S_j=\sum_{i=1}^j(a_i-(m-1)/m). $$

Stretch a string over the points $(j,S_j)$, keeping both ends fixed and the string above the walk. A straight segment of rise $h$ and run $\ell$ contributes $h^2/\ell$. Sum these contributions and average over the $m$ possible cuts to obtain $F(a)$. The choice of direction matters.

## Five sites, exactly

Take one row of the table with the specified probability. Rotate it uniformly, then assign all tokens uniformly to their labels. Write $C_d=\sum_i a_i a_{i+d}$ with cyclic indices.

| Counts | Probability | $C_1$ | $C_2$ | $F$ |
| --- | ---: | ---: | ---: | ---: |
| 30010 | $1/10$ | 0 | 3 | $107/50$ |
| 20110 | $3/20$ | 1 | 4 | $101/150$ |
| 20011 | $3/4$ | 3 | 2 | $191/150$ |

The last row read backwards is a rotation of 21100 from EE-200 and EE-300. Its reflection has the same pair counts but scores only $227/300$. Keeping one representative per rotation is safe. Identifying reflections would lose information.

For any valid law and $1\le d<m$, the expected $C_d$ is $(m-1)(m-2)/m$ by counting ordered pairs of distinct labels. Conversely, these moments suffice for a lottery on count vectors after the two uniform randomizations. The remaining number of distinct-label pairs at offset zero follows by subtraction. Conditional on an offset, rotation makes the first location uniform.

Both moments in the table average to $12/5$. The score averages to $127/100$. The matching upper bound follows from

$$ 600F(a)+350C_1+530C_2\le2874 $$

on every five-site count vector of mass four. Lean checks all 70 vectors, averages the inequality and proves the exact optimum for the count-law formulation. The factor $600$ is $5\cdot 5!$. In general the formalization computes the upper hull of uncentered counts, then subtracts the energy of the chord. Every possible run divides $m!$, so integer arithmetic suffices.

| Sites | Exact maximum | Approximation |
| ---: | ---: | ---: |
| 3 | $5/9$ | 0.55556 |
| 4 | $29/32$ | 0.90625 |
| 5 | $127/100$ | 1.27000 |
| 6 | $5639/3600$ | 1.56639 |
| 7 | $16367/8820$ | 1.85567 |
| 8 | $345871/161280$ | 2.14454 |
| 9 | $5212661/2143260$ | 2.43212 |
| 10 | $12568279/4725000$ | 2.65995 |
| 11 | $126359099/43908480$ | 2.87778 |
| 12 | $472365539/153280512$ | 3.08171 |
| 13 | $19481722301/5944858920$ | 3.27707 |

The experiment verifies a matching lottery and linear inequality at each size using fractions. The arguments below are informal mathematical proofs. They explain the normalization in the question and a consequence for EE-200.

## Why at most three logarithms?

Fix the cut. Let $y_i$ be the slopes of the string on unit intervals and $d_j=y_j-y_{j+1}\ge0$ for $1\le j<m$. Since the slopes sum to zero,

$$ y_i=\sum_j d_j(\mathbf1_{i\le j}-j/m). $$

The string touches the walk wherever $d_j>0$. Summing by parts against the heights of the string, then squaring the expression for the slopes, gives two identities for the score $E$ of this cut.

$$ E=\sum_i y_i^2=\sum_j d_jS_j
  =\sum_{j,k}d_jd_k(\min(j,k)-jk/m). $$

Group indices by the nearer endpoint, assigning ties to the left, and then by distances in $[t,2t)$ for powers of two $t$. Within any one group the kernel in parentheses is at least $t/2$. Between groups it is nonnegative. If $D$ is the sum of the drops in a group and $H$ the maximum absolute walk height there, use twice the linear expression for $E$ minus the quadratic expression. The contribution is bounded above by

$$ 2DH-tD^2/2\le 2H^2/t. $$

Any interval of length $s$ has a centered count of variance $(m-1)(s/m)(1-s/m)\le s$. For each group use the $2t$ steps from its endpoint, reversing for the right endpoint. Any prefix splits into at most one aligned dyadic interval at each scale. By Cauchy–Schwarz, the squared maximum of the prefix sums is at most the number of scales times the sum of squared block deviations over all scales. At each scale that sum has expectation at most $2t$. Thus $\mathbb E H^2=O(t(1+\log t)^2)$. Summing over groups gives $O((\log m)^3)$, uniformly in the cut.

## A crowd with a sharp peak

Here is a lower construction for every sufficiently large $m$. Let $b$ be the largest odd integer with $b^4\le m-1$. We first place $N=b^4$ tokens into $b$ bins, with mean count $L=b^3$ per bin. Bin indices are taken modulo $b$. Define

$$ u_0=0,\qquad u_j=-b\cot(\pi j/b)\quad(1\le j<b), $$

and round each entry towards zero to obtain $v$. The vector is antisymmetric and sums to zero. A run of bins just before zero has a large excess. For $1\le j\le b/4$,

$$ v_{-j}\ge b^2/(2\pi j)-1, $$

by bounding cosine below by $1/2$ and sine above by its argument. Our main event, of probability $1/4$, gives the bins counts $L+v$ up to a uniform cyclic shift.

### Making the pair probabilities exact

We want the random vector of deviations to have mean zero and covariance

$$ T_{ij}=N(\mathbf1_{i=j}/b-1/b^2). $$

Let $A$ be the covariance conditional on the main event. Each off-diagonal entry is at least $-3b^2$. To see this, put $c_j=\cot(\pi j/b)$ for nonzero residues. For $d\ne0$ and $j\ne0,-d$,

$$ c_jc_{j+d}=c_d(c_j-c_{j+d})-1. $$

Summing gives $2c_d^2-(b-2)$, since opposite cotangents cancel. Thus the unrounded average $b^{-1}\sum_j u_j u_{j+d}$ is at least $-b^2$. Both $|u_j|$ and $|v_j|$ are at most $b^2$, so rounding changes each product by at most $2b^2$.

The residual $R=T-A/4$ has zero row sums and nonpositive off-diagonal entries. For each unordered pair $i,j$ use the deviation vector $\pm L(e_i-e_j)$ with total probability $-R_{ij}/L^2$, splitting equally between signs. These events supply exactly $R$. Their total probability is

$$ \frac{\operatorname{tr}R}{2L^2}\le\frac{N}{2L^2}=\frac1{2b^2}. $$

Use zero deviations for the remaining probability. All counts are nonnegative integers. Assign labels uniformly. If $X_i$ denotes the count in bin $i$, we now have

$$ \mathbb E[X_i X_j-\mathbf1_{i=j} X_i]=N(N-1)/b^2. $$

Hence every pair of labels has independent uniform bins. Draw each position independently and uniformly inside its bin on a unit circle. Assign the remaining $m-1-N$ labels independent uniform positions. Rounding all positions down to the $m$ equal sites preserves pairwise uniformity. No divisibility condition on $m$ is needed.

### The score seen from many cuts

Condition on the main event and the shift, calling the peak boundary zero again. For each integer $\lceil\sqrt b\rceil\le s\le\lfloor b/8\rfloor$, take the cuts in bin $-s-1$. From such a cut read up to the site boundary just before the peak. The prefix length is at most $(s+2)m/b$. Its conditional expected centered count is at least

$$ \sum_{j=1}^s v_{-j}-2b^2\ \ge\ c b^2\log b $$

for an absolute $c>0$ and large $b$. Indeed a full bin contributes its deviation to the conditional expectation, the additional uniform labels cancel upon centering, and partly covered bins cost at most $b^2$ each.

A prefix of length $\ell$ ending at height $H$ forces score at least $\max(H,0)^2/\ell$, by Cauchy–Schwarz on the string over that prefix. Jensen's inequality allows the same bound with the conditional mean height for expected score. Each group of cuts has probability at least $1/(2b)$. Including the main event and summing over $s$ gives a lower bound of order

$$ \frac{b^4}{m}(\log b)^2\sum_{s=\lceil\sqrt b\rceil}^{\lfloor b/8\rfloor}\frac1{s+2}
 \ \asymp\ (\log m)^3. $$

The question is whether the ratio has a limit. These estimates alone do not determine its leading constant.

## A consequence for the earlier parking question

Reverse the signs of $v$ so the excess comes **after** the boundary. The covariance and its repair do not change. In the parking rule of [EE-200](last-empty-space.md), the number of drivers crossing a given edge is at least the excess of requests over spaces on any arc ending at that edge. Each driver starting on that arc who cannot fit there has to leave through the edge.

Condition again on the main event and the shift. Start an arc at the beginning of bin 1, rounded to a site boundary, and end in any bin from $\lceil b/8\rceil$ through $\lfloor b/4\rfloor$. By the same harmonic sum the expected excess is at least a constant times $b^2\log b$. Replacing the uniform mean by one space per site costs at most one on the whole arc. There are order $m$ such ending edges. Summing and including the event probability gives expected total driving distance $\Omega(m^{3/2}\log m)$.

Together with the dyadic upper bound in EE-200 this gives order $m^{3/2}\log m$ for the largest expected cost. In particular the proposed uniform $O(m^{3/2})$ bound there fails. This consequence is an argument on paper. The Lean proof here covers the five-site hull optimum.

The experiment also checks integer profiles for sample bin counts, reconstructing the pair moments exactly after choosing the rounded vector. With $m=b^4+b$ there are $b^3+1$ sites per bin, so lower bounds can be calculated using whole bins without listing the sites.

## Further reading

[Distribution-free properties of isotonic regression](https://arxiv.org/abs/1812.04249) relates fitted slopes to partial sums with exchangeable increments.

[3-wise Independent Random Walks can be Slightly Unbounded](https://arxiv.org/abs/1807.04910) studies large excursions under limited independence for a different random walk model.

[Lean statements and supporting proofs](../Confluence/Circle.lean) · [Reproduce the experiments](../experiments/confluence.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
