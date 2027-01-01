# One last hole on the ring

**EE-300 · Limited independence and chip firing**

> **Place m−1 labelled grains on a cycle of m ≥ 3 sites. Each starts uniformly and every pair starts independently. While a site has at least two grains, send one to each neighbor. Count each such toppling once. If Mₘ is the supremum of the expected count over these laws, does (m^(5/2)/12 − Mₘ)/m² converge to a finite real number as m grows?**

## The last site on the circle

[EE-001](empty-arc.md) starts with pairwise independent points on a circle. [EE-100](one-empty-arc.md) asks for one empty arc and [EE-200](last-empty-space.md) leaves one parking space vacant. Use the local toppling rule of [EE-273](shrinking-spills.md), now sending a grain each way on a ring. There is no sink. A stable pile of mass $m-1$ has exactly one hole.

## The same five-site lottery comes back

Choose one of the following rows. Rotate uniformly, then assign the grains uniformly to the labels. The entries are counts in clockwise order.

| Pile | Probability | Topplings | Topplings at each site |
| --- | ---: | ---: | --- |
| 21100 | 4/5 | 3 | 11100 |
| 20200 | 1/5 | 3 | 11100 |

This is the lottery from the five-space example in [EE-200](last-empty-space.md). Here both piles pay exactly three. For a pile $a$ write $C_d=\sum_i a_i a_{i+d}$ for $1\le d<m$, using cyclic subscripts. The rows give $(C_1,C_2)=(3,2)$ and $(0,4)$. Their average is $(12/5,12/5)$. The inequality $T+2C_1+3C_2\le15$ on all five-site piles bounds the expected cost by three. The experiment checks this and larger certificates by exact arithmetic.

In general uniform rotation and assignment to labels turn the pairwise conditions into $\mathbb E C_d=(m-1)(m-2)/m$ for every nonzero offset. The zero-offset count of distinct labels follows by subtraction. Conversely any feasible labelled law has these moments, and symmetrizing leaves the cost unchanged. This is the count formulation used in Lean.

## Counting topplings without simulating a queue

Let $L u_i=2u_i-u_{i-1}-u_{i+1}$. Conservation of the site sum weighted by grain counts modulo $m$ fixes the hole at

$$H=\frac{m(m-1)}2-\sum_i i a_i \pmod m.$$

Solve $Lu=a-\mathbf1+e_H$ by successive differences and shift the minimum entry to zero. The right side sums to zero. The congruence for $H$ makes the required starting difference integral, so this gives a nonnegative integer solution.

No legal sequence can first exceed that solution at any site. Its neighbors have sent at most their prescribed amounts, and at the proposed first excess the site has at most one grain. Thus play stops, and any final counts solve the same equation. Solutions differ only by a constant, so the one with minimum zero gives the actual counts. This also explains the minimum in the formal definition of cost.

## Where the leading term comes from

For a residue represented by $0\le d<m$ put

$$G(d)=\frac{m^2-1}{12}-\frac{d(m-d)}2.$$

Its mean is zero and $LG=m e_0-\mathbf1$. Hence the total number of topplings is

$$T=-\min_j\left(\sum_i G(j-i)a_i+G(j-H)\right).$$

At nonzero frequencies $k$, the Fourier coefficients of $G$ in the expansion with characters $e^{2\pi i k d/m}$ are $1/(4\sin^2(\pi k/m))$. They are positive and sum to $G(0)$. For every such character, the sum of its values on the $m-1$ grains has second absolute moment $m-1$ by pairwise independence. The triangle inequality and Cauchy–Schwarz give $\mathbb E T\le(\sqrt{m-1}+1)G(0)$.

For the other direction take $t=\lfloor\sqrt{m-1}\rfloor$ and divide a continuous circle into $t$ equal bins. Give one uniformly random bin one point, and each other bin $t+1$ points. Permute the $t^2$ labels uniformly and sample independently inside the bins. For $t\ge2$ the expected number of ordered distinct pairs in any particular bin is $t^2-1$. Dividing by $t^2(t^2-1)$, and using symmetry for different bins, proves pairwise uniformity. Add independent uniform points up to $m-1$ and round all positions down to the $m$ equal sites.

Conditionally on the sparse bin, the expected pile is uniform mass $m-1+t$ minus $t$ times the law of one rounded point from that bin. Evaluate the minimum formula at the site containing its midpoint. The deficit is within $m/t+1$ sites of this test site, so its contribution is at least $tG(0)-O(m^2)$. The hole costs at most $G(0)$. Together these estimates give $M_m=m^{5/2}/12+O(m^2)$.

## What remains

The question asks whether the bounded correction settles to a constant. Even this construction has rounding effects from the choice of $t$. The table shows exact optima and the signed correction $(m^{5/2}/12-M_m)/m^2$, rounded only in the last column.

| Sites | Maximum mean | Correction |
| ---: | ---: | ---: |
| 4 | 5/4 | 0.08854 |
| 5 | 3 | 0.06634 |
| 6 | 163/30 | 0.05320 |
| 7 | 196/23 | 0.04657 |
| 8 | 623/52 | 0.04850 |
| 9 | 346/21 | 0.04659 |
| 10 | 87/4 | 0.04602 |
| 11 | 590/21 | 0.04419 |
| 12 | 159979/4524 | 0.04310 |

The leading-term argument above is informal mathematics. The Lean file specifies the limiting question and checks finite witnesses and inequalities.

## Further reading

[Chip-firing may be much faster than you think](https://arxiv.org/abs/1411.1652) studies upper bounds on the duration of chip firing on finite graphs.

[Lean statements and supporting proofs](../Crossroads/Ring.lean) · [Reproduce the experiments](../experiments/crossroads.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
