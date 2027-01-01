# One empty arc, revisited

**EE-100 · Limited independence and discrete moments**

> **Divide a circle into m equal half-open arcs. For every ε > 0 and all sufficiently large m, can we place at least √(2m³) − (5/4 + ε)m labeled random points so that any four are independent and uniform, yet exactly one of the m arcs is empty with probability one?**

[EE-001](empty-arc.md) asked how long a gap pairwise independence can hide. [EE-056](dice-distance.md) asked for a coupling that makes a guarantee on every outcome. Here the guarantee concerns a fixed partition of the circle. The identity of the missing arc can change.

Assign each point an arc label. Given those labels, draw positions independently and uniformly inside the specified arcs. Thus it suffices to make every four distinct points have independent uniform labels. The converse follows by reading labels from positions. Lean uses a finite mixture of label assignments. Every law on this finite space has such a representation.

## The second term

Write $N(m)$ for the greatest feasible number of points, using zero if there are no feasible sizes $n\ge4$. Put $b=\sqrt{2m}$. The target is equivalent, given the obstruction below, to

$$ \limsup_{m\to\infty}\left(b-\frac{N(m)}{m}\right)=\frac54. $$

Here is why the integer nature of the counts matters.

### A first upper bound

Randomly permute the arc labels. The count $X$ in a fixed arc now has $\Pr(X=0)=1/m$ and the first four moments of a $\mathrm{Binomial}(n,1/m)$ variable. Write $I_i$ for its membership indicators and put

$$ Z_i=\frac{1-m I_i}{m-1},\qquad Q=1+\sum_i Z_i+\sum_{i<j}Z_i Z_j. $$

Each $Z_i$ is centered with second moment $1/(m-1)$. Distinct monomials in this display are orthogonal by four-wise independence. Consequently

$$ \mathbb E Q^2=D=1+\frac{n}{m-1}+\frac{n(n-1)}{2(m-1)^2}. $$

On an empty arc $Q=D$. Hence $D^2/m\le D$, which gives $D\le m$. Solving the quadratic yields $n/m\le b-1+O(1/b)$.

### Two pairs of consecutive roots

Take an even integer $q$ tending to infinity and set $s=q^2$ and $m=s(2s+1)/4$. Then $b=s+1/4+O(1/s)$. Suppose a feasible $n$ had $n/m\ge b-5/4+\delta$ for some fixed $\delta>0$. Writing $\mu=n/m=s-1+h$, we would have $\delta/2\le h\le 1/3$ for large $q$.

Consider the monic polynomial $P$ with roots $s-q,s-q+1,s+q,s+q+1$. Each consecutive pair contributes a nonnegative product on the integers. Therefore $\mathbb E P(X)-P(0)/m\ge0$. But for bounded $h$ we get

$$ \mathbb E P(X)-\frac{P(0)}m=4s h(h-1)+O(1), $$

which is negative in the stated range. Here is the expansion in falling factorials $(x)_j=x(x-1)\cdots(x-j+1)$.

$$
P(x)=s^4-s-4s^2(s-1)x+2(s-1)(3s-1)(x)_2-4(s-1)(x)_3+(x)_4.
$$

Substitute $\mathbb E(X)_j=\prod_{i=0}^{j-1}(\mu-i/m)$ and $1/m=4/(s(2s+1))$. After the linear term in $s$, polynomial division gives the constant $h^4-4h^2+4h-19/2$ and a remainder $O(1/s)$. Thus no smaller uniform loss coefficient than $5/4$ is possible.

## Building all arcs together

Choose a random occupancy profile $(C_1,\ldots,C_m)$ with one zero and total $n$. Randomly permute the arcs, then shuffle the distinct point names uniformly into the specified counts. To test the result put

$$ F_j=\sum_i(C_i)_j,\qquad H=\sum_{i\ne k}(C_i)_2(C_k)_2. $$

The four required averages are

$$
\mathbb E F_j=\frac{(n)_j}{m^{j-1}}\quad(j=2,3,4),\qquad
\mathbb E H=\frac{(n)_4(m-1)}{m^3}.
$$

These suffice. Dividing by the appropriate falling factorial of $n$ gives the probability of a specified pair, triple or quadruple sharing a label, and of two specified pairs landing in distinct labels. Subtraction gives the probabilities of exact equality patterns. For instance, from a specified pair subtract the two exact triples containing it, the quadruple and the two-pair pattern containing it. All distinct is the remainder. Arc symmetry distributes each pattern uniformly among its possible labels.

### Seven arcs

A single count for $n=15$ passes the four moment tests with probabilities $(49,20,200,15,25,34)/343$ at $0,1,2,3,4,5$. There is no compatible arrangement of all seven counts. Each of the 26 partitions of 15 into six positive parts with one extra zero satisfies

$$ -210 F_2 + 44 F_3 - 5 F_4 + H \le -3780, $$

whereas the required expectation is $-183900/49>-3780$. At $n=16$ the polynomial $(x-2)(x-3)(x-5)(x-6)$ already gives $\mathbb E P(X)-P(0)/7=-1400/7^4$. Larger sizes violate $D\le7$. The experiment supplies an exact positive mixture at $n=14$. It also checks the maxima for $m=8,9,10,11,12$, respectively $18,23,28,33,39$.

Here is the complete mixture for 14 points. Read a row as a multiset, permute it uniformly over the seven arcs and deal the fourteen names uniformly among the indicated places.

| Profile | Occupancies | Weight out of 5,439 |
| --- | --- | ---: |
| I | 0, 1, 1, 1, 1, 5, 5 | 911 |
| II | 0, 1, 1, 2, 2, 2, 6 | 70 |
| III | 0, 1, 1, 3, 3, 3, 3 | 713 |
| IV | 0, 1, 2, 2, 2, 2, 5 | 492 |
| V | 0, 2, 2, 2, 2, 2, 4 | 3,253 |

For instance the values of $F_2$ are $40,36,24,28,22$. Their weighted average is $26=14\cdot13/7$. The other three tests use the same five weights. As an independent check, the script counts the slots available to four named points in succession. Each of the $7^4=2401$ ordered arc quadruples has probability exactly $1/2401$.

## Getting the leading term

Here is an explicit family for all sufficiently large $m$. Let

$$ t=\lfloor(2m)^{1/4}\rfloor-1,\qquad n=mt^2,\qquad p=1-1/m. $$

We get $n=\sqrt{2m^3}-O(m^{5/4})$. To describe the mixture, put $K_j=\sum_i(C_i-t^2)^j$. Equivalently to the previous four tests, we need

$$
\begin{aligned}
\mathbb E K_2 &= np, &\operatorname{Var}(K_2)&=2n(n-1)p/m,\\
\mathbb E K_3 &= np(1-2/m),&
\mathbb E K_4 &= m\big(3t^4p^2+t^2p(1-6p/m)\big).
\end{aligned}
$$

The means are the central binomial moments summed over arcs. For the variance, $K_2$ is twice the number of unordered pairs sharing a label, plus a constant. Under independent sampling the pair indicators are pairwise independent, even for overlapping pairs. Conversely $F_2^2=H+F_4+4F_3+2F_2$, so these four tests recover the previous ones.

Besides one empty arc, use only the five counts $t^2,t^2\pm t,t^2\pm2t$. Use $A$ arcs at distance $t$ and $B$ at distance $2t$ from $t^2$. Let $J$ be the number on the positive side minus the number on the negative side at distance $2t$. Set the corresponding difference at distance $t$ to $t-2J$. This pays back the $t^2$ points missing from the empty arc. With $L=A+4B$ the identities become

$$
K_2=t^4+t^2L,\quad K_3=-t^6+t^4+6t^3J,\quad
K_4=t^8+t^4(L+12B).
$$

Use the following choices, each with exact rational weights.

1. Choose $L$ with mean $\ell=m-1-t^2$, variance $v=2(m-1)(1-1/n)$ and parity $t$ modulo two. Take symmetric pairs $\ell\pm r$ and $\ell\pm(r+2)$ where $r$ is the greatest integer at most $\sqrt v$ with $\ell+r\equiv t\bmod 2$. Mix so the squared distances average to $v$.
2. Choose $B$ on the two consecutive integers bracketing $(\mathbb E K_4/t^4-t^4-\ell)/12$, with this mean.
3. Conditional on $B$, choose $J$ on the two bracketing integers of parity $B$ with mean $(\mathbb E K_3+t^6-t^4)/(6t^3)$. Finally put $A=L-4B$.

Why are these legal counts? We have $L=m-1-t^2+O(t^2)$, $J=t^3/4+O(t^2)$ and

$$ B=(2m-t^4)/12+O(t^2)\ge (2/3)t^3-O(t^2), $$

since $(t+1)^4\le2m<(t+2)^4$. Hence $B\ge |J|$, $A\sim m$ dominates $|t-2J|$ and $m-1-A-B=3B+O(t^2)>0$ eventually. The chosen parities make the split counts integral. Thus at most sixteen profiles suffice for the leading term. Reaching the proposed second term requires finer control near the two pairs of roots.

The script verifies these mixtures using rational arithmetic, including a case with $10^{12}$ arcs represented by histograms. Lean states the placement guarantee and checks selected moment identities and the integer polynomial test. The asymptotic arguments here are informal.

## Further reading

[The Maximal Probability that k-wise Independent Bits are All 1](https://arxiv.org/abs/0801.0059) studies the probability of a single prescribed event under limited independence.

[Exact expressions for the maximal probability that all k-wise independent bits are 1](https://arxiv.org/abs/2407.18688) gives further results for that one-event problem. The geometric requirement here couples the empty events for all arcs.

[Lean statements and supporting proofs](../Reunion/Arc.lean) · [Reproduce the experiments](../experiments/reunion.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
