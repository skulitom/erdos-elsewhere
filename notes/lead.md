# The changing favorite

**EE-020 · Order statistics**

Split the labels $1,\ldots,2n$ between two dice, A and B, with $n$ equally likely faces each. Roll each die $k$ times independently. Compare the two highest scores, one per die.

Call a die a favorite if its chance to win is at least $3/4$. Count a change when the other die becomes a favorite. We may skip any number of intervening roll counts. Thus $r$ changes require positive integers $k_0<\cdots<k_r$ with alternating favorites.

Let $N_r$ be the least $n$ that permits $r$ changes, choosing the labeling anew for each $r$.

> **Are there constants $C>0$ and $q>1$ with $N_r/(Cq^r)\to1$?**

The threshold matters. It prevents counting a string of tiny fluctuations around even odds. The argument below gets within constant factors of the answer and puts $q$ between 12.09 and 12.10. The remaining question is whether the factor in front settles down.

## Try 43 faces

Give A the largest label. Give B the next 11, A the next 42 and B the last 32. For B to win, A must miss its top face and B must hit its upper group. The chance is

$$
(42/43)^k\left(1-(32/43)^k\right).
$$

| Rolls each | Favorite | Chance of winning |
| --- | --- | --- |
| 1 | A | 75.01% |
| 9 | B | 75.25% |
| 64 | A | 77.82% |

[The Lean proof](../Dice/Lead.lean) establishes **$N_2=43$**, including the impossibility of two changes on fewer faces. [The Python check](../dice_checks.py) also verifies three changes with 543 faces. The runs from largest to smallest are A, 13 B, 138 A, 530 B and 404 A. Try 1, 9, 108 and 1,086 rolls.

## Why 42 falls short

Read the labels downward. If $i,j$ faces remain on the two dice, put $x=ij/n^2$. Removing the next face drops $x$ to some $y$. Color the interval $(y,x]$ by the owner of that face. The probability that the highest of all $2k$ rolls is this label equals $x^k-y^k$. Thus the probability of a color is the integral of $kx^{k-1}$ over its intervals.

If a pair changes twice, one change must go **to the die without the largest label**. Call that die B. Its intervals lie below $1-1/n$, hence below $u=41/42$ if $n\le42$. At the two relevant roll counts $s<t$ its chance goes from at most $1/4$ to at least $3/4$.

We need $t<12$, since $u^{12}<3/4$. Put $c=61/84$. For every integer $1\le k<12$,

$$
1/4\le u^k-c^k<3/4.
$$

So $(c,u]$ has at least as much mass at $s$ as B. It also has at least as much at $t$, since the ratio of the two densities $(t/s)x^{t-s}$ increases with $x$. All the excess of B outside that interval is to its left. This rules out the switch. Lean proves the comparison by summing increments of $s x^t-tc^{t-s}x^s$, which decreases up to $c$ and increases after it.

## What happens after many changes?

Here is a longer preliminary argument for constants $c_1,c_2>0$ with

$$
c_1 q^r\le N_r\le c_2 q^r.
$$

It uses ordinary analysis beyond the Lean result. Change coordinates to $t=-\log x$. The probability for a set of one color now has density $ke^{-kt}$ on $t>0$. A larger $k$ moves the weight toward zero.

### A reference coloring

Color the intervals $[q^j,q^{j+1})$ alternately for all integers $j$. The even color has probability

$$
G_q(s)=\sum_{i\in\mathbb Z}
\left(e^{-s q^{2i}}-e^{-s q^{2i+1}}\right)
$$

at a real roll count $s>0$. Multiplying $s$ by $q$ interchanges the colors, so $G_q(qs)=1-G_q(s)$. The maximum over $s$ is continuous in $q$ on $[12.09,12.10]$. We can use the same compact interval $[1/16,11]$ throughout, as it covers a full multiplicative period $q^2$. The tails converge uniformly there.

The [interval check](../dice_checks.py) verifies that the maximum is below $3/4$ at 12.09 and above it at 12.10. In this range a value of $3/4$ on the specified interval requires $0.20\le s\le0.27$. The check sums $-4\le i\le1$ and bounds the two discarded tails by $s/q^9$ and $e^{-sq^4}$. Fix a $q$ where the maximum is exactly $3/4$ and a maximizing $s$ in that short interval.

### Why fewer than a constant times $q^r$ cannot suffice

For two colorings, the difference in probabilities cannot change sign more often than the difference of the two color indicators. Here we count strict sign changes and ignore zeros. To see this, divide by $k$ and consider the Laplace transform of the difference $f$. With no sign change the claim is immediate. At a change point $b$, replace $f(t)$ by $(b-t)f(t)$, removing one change. Its transform equals the derivative of the old transform multiplied first by $e^{bk}$ and then, after differentiation, by $e^{-bk}$. Rolle’s theorem gives the claim by induction. All integrals converge for $k>0$ even after multiplication by polynomials.

We need the reference probability strictly between $1/4$ and $3/4$ at integer roll counts, with a little room to alter its far tail. There are constants $B>1$ and $\lambda>0$ such that

$$
1/4+e^{-Bk}<G_q(\lambda k)<3/4-e^{-Bk}
\qquad(k=1,2,\ldots).
$$

Indeed, as a function of log scale, the probability is nonconstant, periodic and real analytic. The displayed series for $G_q$ converges locally uniformly in the complex right half-plane by geometric decay on the small-argument side and exponential decay on the other. Over one period there are finitely many extrema at the two threshold values. Each has finite order of contact. For uniform $\log\lambda$ over a period the chance of coming within $\eta$ of either threshold is therefore at most $A\eta^\alpha$ for some $A,\alpha>0$, independently of $k$. Sum this estimate with $\eta=e^{-Bk}$ and choose $B$ so the sum is below one.

Scale the reference boundaries by $\lambda$ and make everything beyond $B$ one color. The change costs at most $e^{-Bk}$, so the strict inequalities survive. Below $1/n$ the actual dice coloring is constant, since the top face gets at least that much length in the $t$ coordinate. Beyond $B$ the reference is constant. In between, every constant band of the reference permits just one sign of the difference. There are at most $\log_q n+O(1)$ such bands. Thus $r$ changes of favorite require $r\le\log_q n+O(1)$.

### Why a constant times $q^r$ suffices

The next construction leaves room for rounding at both ends. For all integer $i$ set

$$
d_i=\frac{2^{-|i|}+2^{-|i-r|}}{200},\qquad
K_0=K,\qquad K_{i+1}=q e^{d_i}K_i,\qquad T_i=s/K_i.
$$

Use alternate colors on $[T_i,T_{i-1})$. At $K_i$ rolls the desired color is the color of that interval. With all $d_j=0$ its chance would be exactly $3/4$. We claim the new chance exceeds $3/4+0.04d_{i-1}$.

In units of $K_i t$, the central left endpoint stays at $s$. The right endpoint moves from $sq$ to $sq e^{d_{i-1}}$, gaining at least $0.10d_{i-1}$ because $y e^{-y}>0.10$ throughout that move. Bound the losses from every other endpoint, even those that help. Adjacent $d$ values differ by at most a factor two.

- The boundary originally at $s q^{-j}$ for $j\ge1$ moves left by at most $s q^{-j}\,2(2^j-1)d_{i-1}$. The total cost is below $0.059d_{i-1}$ by a geometric sum, using $s\le0.27$ and $q>12$.
- The boundary originally at $y=s q^j$ for $j\ge2$ moves right by at most $2^j d_{i-1}$ on the log scale. Its cost is at most $2^j d_{i-1}y e^{-y}$. Since $y\ge0.2\cdot12^j$, the total is below $0.001d_{i-1}$.

For $0\le i\le r$, the slack just obtained is at least $10^{-4}(2^{-i}+2^{i-r})$. There are three approximations to make.

1. Keep the boundaries $T_j$ for $-L\le j\le r+L$ and extend the two end colors. The cost at $K_i$ is at most $e^{-s q^{i+L}}+s q^{i-r-L}$.
2. Round $K_i$ to the nearest integer $k_i$. The change is at most $2/K_i$ for $K\ge2$, by integrating the absolute derivative of $k e^{-kt}$ with respect to $k$.
3. Return to $x=e^{-t}$. Starting at $x=1$, view each boundary as the product of two remaining fractions. On each band decrease only the factor of its color. Round each fraction down to a multiple of $1/n$. These nested counts give a word of die labels, putting any leftover faces below the point where the product reaches zero. A boundary moves left in $x$ by at most $2/n$, at a cost of at most $(2k_i/n)e^{-(k_i-1)T_j}$. For $j\ge i$ there are at most $r-i+L+1$ boundaries. For $j<i$ the exponential factors sum to a constant since $(k_i-1)T_j\ge s q^{i-j}/2$ for $K\ge3$.

Choose fixed $L$ large, then fixed $K$ large, and finally $n=\lceil H q^r\rceil$ with fixed $H$ large. Each error can be made less than one third of the slack, uniformly in $r,i$. For the last one use $\sum_j d_j\le0.03$, so $k_i\le 2Kq^i$, and $(r-i+L+1)q^{i-r}=O_L(2^{i-r})$. This proves the claimed order of growth. It still leaves the question of convergence of $N_r/q^r$.

## Related work

[Bhaskar and Song, Theorem 4](https://people.eecs.berkeley.edu/~yss/Pub/BS-AoS14.pdf) give a general version of the sign-change bound for Laplace transforms. Here the issue is how efficiently finite dice can follow the alternation of the reference coloring.

This AI-assisted proposal and its arguments have not undergone independent mathematical review. Novelty and open status remain unverified.

[Back to the collection](../README.md)
