# Three cuts in a ribbon

**EE-006 · Fair division**

A ribbon has $2n$ swatches of equal length. Each swatch has a nonnegative real weight, and neighboring weights differ by at most one. Cut at most three seams and divide the pieces between two people. Each must get exactly $n$ swatches. How close can we always get their total weights?

Let $D_n$ be the supremum over ribbons of the smallest possible absolute weight difference. Adding the same number to every weight changes no difference, so examples can use negative numbers and then shift them up.

> **What is the exact value of $\limsup_{m\to\infty}D_{2m}/(2m)$? Is it $4/45$?**
>
> **Can the normalized discrepancy become arbitrarily small along some sequence of sizes, that is, is $\liminf_{n\to\infty}D_n/n=0$?**

The questions concern the worst ribbon at each size. The arguments below give

$$
D_n\le\lceil n/2\rceil,\qquad D_{2m+1}=m+1,\qquad
\frac{4}{45}\le\limsup_{m\to\infty}\frac{D_{2m}}{2m}\le\frac12.
$$

The lower endpoint $4/45$ comes from a construction. We have no matching upper bound here.

## Why three cuts?

With two cuts one person must take a single block of length $n$. Slide this block from one end to the other. The signed difference starts and ends at opposite values and changes by at most $2n$ per step, so the absolute difference can be made at most $n$. For weights $0,1,\ldots,2n-1$ and odd $n$ the best block has discrepancy exactly $n$.

With **four cuts** the guarantee drops to one. While shifting a block one place to the right, swap the extra swatch on its right successively leftward through the block. At every intermediate stage the selected swatches form at most two blocks. Each adjacent swap changes the signed difference by at most two. The same sign-crossing argument now applies. One swatch of weight one among zeros shows this bound is sharp.

## A square of possible divisions

Write $w_0,\ldots,w_{2n-1}$ for the weights and $F(k)$ for the sum of the first $k$. Up to exchanging the people, every allowed three-cut division gives one person the swatches in

$$
[0,a)\ \cup\ [a+b,n+b),\qquad 0\le a,b\le n
$$

for integers $a,b$. Indeed, merge consecutive pieces going to the same person. The alternating run lengths are $a,b,n-a,n-b$, allowing zero lengths. The first person's total minus the second's is

$$
E(a,b)=2\bigl(F(a)+F(n+b)-F(a+b)\bigr)-F(2n).
$$

Increasing $a$ by one changes $E$ by $2(w_a-w_{a+b})$, of magnitude at most $2b$. Increasing $b$ by one changes it by $2(w_{n+b}-w_{a+b})$, of magnitude at most $2(n-a)$.

Set $m=\lfloor n/2\rfloor$. The row $b=m$ and column $a=m$ have endpoint values

$$
E(n,m)=E(m,0),\qquad E(0,m)=-E(m,n).
$$

At least one therefore has opposite endpoint signs or a zero endpoint. Along it, steps have magnitude at most $2\lceil n/2\rceil$. One end of a crossing step must be within $\lceil n/2\rceil$ of zero. This proves the universal bound, also checked in [Lean](../Cuts/Ribbon.lean).

## Odd sizes hit the bound

Let $n=2m+1$. Make a nondecreasing list of weights, antisymmetric about its center. Use

$$
\begin{aligned}
w_i&=i-m-(m+1)/2 && (0\le i\le m),\\
w_{m+1+i}&=\lfloor i/2\rfloor-(m-1)/2 && (0\le i<2m),\\
w_{2n-1-i}&=-w_i && (0\le i\le m).
\end{aligned}
$$

Neighboring changes are zero or one. For example, when $n=5$, adding a constant gives $0,1,2,3,3,4,4,5,6,7$.

Antisymmetry gives $F(2n-k)=F(k)$ and $E(0,m)=2w_m=-(m+1)$. For $0\le a\le m$ the vertical step from $(a,a+m)$ to $(a,a+m+1)$ adds $2(m+1)$, and the horizontal step to $(a+1,a+m+1)$ subtracts the same amount. To check these, the formulas above give

$$
w_{n+a+m}-w_{2a+m}=m+1,\qquad w_{2a+m+1}-w_a=m+1.
$$

Thus the two adjacent diagonals have values $-(m+1)$ and $m+1$. Since $E$ decreases weakly with $a$ and increases weakly with $b$, every lattice point has absolute discrepancy at least $m+1$. For $a>m$ use $E(a,b)\le E(m+1,n)=-(m+1)$.

## A different slope for even sizes

Even when $n$ is even, the worst discrepancy can grow linearly. It helps to imagine a smooth scale underneath the discrete swatches. Take a continuous nondecreasing 1-Lipschitz function $f$ on $[0,2n]$, set $F(t)=\int_0^t f(x)\,dx$, and use $w_i=F(i+1)-F(i)$. Neighboring averages differ by at most one. The same formula for $E$ now makes sense for real $a,b$. It decreases weakly with $a$ and increases weakly with $b$, with

$$
\partial_b E(a,b)=2\bigl(f(n+b)-f(a+b)\bigr).
$$

This derivative is 4-Lipschitz in $b$. At vertical distance $u$ from a zero, replacing $E$ by its tangent costs at most $2u^2$.

First take $f(0)=0$ and successive slopes $1,1/6,1/8$ with changes at $n/3$ and $4n/3$. Direct substitution gives

$$
E(a,2a+n/3)=0,\qquad
\partial_b E(a,2a+n/3)=n/3-a/2\ge n/6
$$

for $0\le a\le n/3$. One can check these identities using $F(t)=t^2/2-5(t-n/3)_+^2/12-(t-4n/3)_+^2/48$, with $x_+=\max(x,0)$.

If $3$ does not divide $n$, every integer pair in that range misses the line vertically by at least $1/3$. Integrating over the first $1/3$ and using monotonicity gives $|E|\ge n/18-2/9$. For $a>n/3$, use $E(a,b)\le E(a,n)=-E(0,a)$. This proves the same lower bound for $D_n$ whenever $3$ does not divide $n$.

## Getting to 4/45

Take $n=10j+8$ for $j\ge0$, and $c=2n/5$. Start with a function $f_0$ through the origin with successive slopes $1,4/15,8/27$, changing at $c$ and $n+c$. Use $E_0$ for the resulting discrepancy. The antiderivative is

$$
F_0(t)=t^2/2-11(t-c)_+^2/30+2(t-n-c)_+^2/135.
$$

For $0\le a\le c$, substituting $b_*=c+3a/2$ gives

$$
E_0(a,b_*)=0,\qquad \partial_b E_0(a,b_*)=4h,\qquad
h=2n/15-a/9.
$$

At integer $a$, the fractional part of $b_*$ is either $1/5$ or $7/10$. Thus every integer below the line lies at least $1/5$ below it and every integer above lies at least $3/10$ above it.

A small adjustment balances the errors above and below the line. Use

$$
f(t)=f_0(t)+\frac{2}{45}\min(1,(t-c)_+).
$$

The changed slope on $[c,c+1]$ remains below one. Replacing this ramp by an immediate step of height $2/45$ would change the discrepancy by at most $1/45$, its integrated difference, since the two shares use signs $+1,-1$. The immediate step contributes exactly $s=(2/45)(c-2a)$ to $E(a,b_*)$, by counting lengths after $c$ in each share.

At either test position $b=b_*-1/5$ or $b=b_*+3/10$, whenever it belongs to $[0,n]$, the resulting $E(a,b)$ differs from $4h(b-b_*)+s$ by less than one. Indeed the Taylor error is at most $2(3/10)^2$, moving the step contribution costs at most $2(2/45)(3/10)$, and the ramp costs at most $1/45$.

The particular constants ensure

$$
\frac45 h-s=\frac{4n}{45},\qquad
\frac65 h+s\ge\frac{4n}{45}\quad(0\le a\le c).
$$

Monotonicity now gives discrepancy at least $4n/45-1$ at every integer pair in this range. The identity $E(a,n)=-E(0,a)$ again covers $a>c$. Taking the upper limit over even $n$ proves the claimed lower bound.

## Where to look next

The two examples arrange a straight line of exact continuous divisions between grid points. For sizes divisible by many small denominators, this becomes harder. One possible route to the companion question is to rescale to the unit square and study limits of the zero curves. A large discrepancy at every grid point would constrain the slopes of those curves. A proof would have to control behavior near the boundary and rule out more complicated arrangements of multiple curves.

Florian Frick's [The Geometry of Fair Division](https://www.math.cmu.edu/~ffrick/geometry-fair-division.pdf) explains the square of cuts for an equal-length necklace division. Alon, Grabarz, Grytczuk and Więcławska study fair allocations with bead values in [Fair splitting of necklaces with valued beads](https://arxiv.org/abs/2612.09956). The objective here is a numerical weight discrepancy under a local restriction on neighboring values.

This AI-assisted proposal and its arguments have not undergone independent mathematical review. Novelty and open status remain unverified.

[Back to the collection](../README.md)
