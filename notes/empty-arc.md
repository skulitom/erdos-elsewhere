# The longest empty arc

**EE-001 · Probability**

Place $n$ random points on a circle of circumference one. Each point is uniform, and every pair is independent. How long can the longest gap be on average?

Write $G$ for the length of the longest open arc containing no point. Let $M_n$ be the supremum of $\mathbb E G$ over all joint distributions satisfying these conditions.

> **Question.** Does $\sqrt n\,M_n$ converge as $n$ tends to infinity? If so, what is its limit?

This is an AI-assisted candidate question. Its novelty and open status have not been verified.

## A gap you can count on

With full independence, the expected longest gap is $H_n/n$, where $H_n=1+1/2+\cdots+1/n$. For $100$ points this is about $0.052$. With pairwise independence, we can guarantee a gap of at least $1/11$, about $0.091$, on every draw.

In fact, for every $n\ge 2$,

$$
\frac{1}{\lceil\sqrt n\rceil+1}\le M_n\le \frac{2}{\sqrt n+1}.
$$

### Lower bound

Start with $k^2$ labeled points, where $k\ge 2$. Divide the circle into $k+1$ equal arcs. Choose one arc uniformly to leave empty. Shuffle the labels uniformly into the remaining arcs, exactly $k$ per arc. Finally, place each point independently and uniformly inside its assigned arc.

For any two labels, the chance that they share an arc is

$$
\frac{k-1}{k^2-1}=\frac{1}{k+1}.
$$

By symmetry, every matching pair of arc labels is equally likely, and every ordered pair of distinct arc labels is equally likely. The displayed probability therefore gives each ordered pair, matching or distinct, probability $1/(k+1)^2$. The two arc choices are independent and uniform. The independent placements inside the arcs give the same property for the two points.

The empty arc has length $1/(k+1)$. For general $n$, take $k=\lceil\sqrt n\rceil$ and keep the first $n$ labels. Deleting points can only enlarge the longest gap.

### Upper bound

For a fixed arc of length $t$ with $0<t<1$, let $X$ count the points inside it. The indicator variables for membership are pairwise independent, so

$$
\mathbb E X=nt,\qquad \operatorname{Var}(X)=nt(1-t).
$$

Cauchy–Schwarz applied to $X$ and the indicator of $X>0$ gives $(\mathbb E X)^2\le \mathbb E[X^2]\,\mathbb P(X>0)$. Thus

$$
\mathbb P(X=0)\le \frac{1-t}{1+(n-1)t}.
$$

Now slide the arc once around the circle. For a given configuration, the starting positions that fit it inside the longest gap have total length at least $(G-t)_+$, where $u_+=\max(u,0)$. Averaging the fixed-arc estimate over all starting positions gives

$$
\mathbb E G\le t+\mathbb E[(G-t)_+]
\le t+\frac{1-t}{1+(n-1)t}.
$$

Taking $t=1/(\sqrt n+1)$ proves the upper bound.

## Optional refinement with two window lengths

An empty gap also influences point counts in windows that straddle its endpoints. Using both a window and its two halves gives, for $n\ge 6$,

$$
M_n\le \frac{4\sqrt 6}{5\sqrt n}.
$$

This improves the asymptotic upper constant from $2$ to about $1.960$. For small $n$ the previous bound is sharper.

Let $N_r(x)$ count the points in the clockwise arc $[x,x+r)$, with positions taken modulo one. Set

$$
F_r(x)=\frac{N_r(x)}{nr}-1.
$$

An empty window has $F_r(x)=-1$. The variance calculation above gives

$$
\mathbb E\int_0^1 F_r(x)^2\,dx=\frac{1}{nr}-\frac1n.
$$

Choose $t=\sqrt{3/(2n)}$ and $s=t/2$, so $s\le 1/4$. We will use the following inequality for each configuration, with $h=\min(G,1-s)$,

$$
\int_0^1\left(F_t(x)^2+\frac14 F_s(x)^2\right)dx
\ge \frac54 h-2s.
$$

To see this, rotate an empty arc of length $h$ to $(0,h)$. Endpoints of intervals of starting positions have measure zero and can be ignored. Windows wholly inside this arc contribute

$$
(h-2s)_+ + \frac14(h-s)_+.
$$

If $h\le s$, the desired lower bound is already immediate. Otherwise write $L=\min(s,h-s)$. Pair an empty half-window with its neighbor across each endpoint as follows.

| Endpoint | Start of empty half | Start of neighboring half | Start of full window |
| --- | --- | --- | --- |
| Left | $x\in[0,L]$ | $x-s$ | $x-s$ |
| Right | $x\in[h-s-L,h-s]$ | $x+s$ | $x$ |

If $z$ is the value of $F_s$ on the neighboring half, the full window has value $(z-1)/2$. The two contributions we count are

$$
\left(\frac{z-1}{2}\right)^2+\frac{z^2}{4}\ge\frac18.
$$

Each is new. The neighboring halves start in $[-s,-s+L]$ and $[h-L,h]$, outside the interior starts $[0,h-s]$. These ranges stay disjoint around the circle because $h\le 1-s$. The full windows start in $[-s,-s+L]$ and $[h-s-L,h-s]$. The first range ends at or before zero, and the second starts at or after both zero and $h-2s$. This also keeps them separate from the wholly interior full windows. The empty halves in the table are used only to compute the full-window values.

The two endpoints therefore contribute at least $2L/8$ in addition to the interior terms. The claimed inequality follows from

$$
(h-2s)_+ + \frac14(h-s)_+ + \frac L4 \ge \frac54h-2s,
$$

which is an equality for $h\ge 2s$ and follows from $h\le 2s$ in the remaining case $s<h<2s$.

Taking expectations and using $t=2s$ gives

$$
\mathbb E h\le \frac45\left(t+\frac{3}{2nt}\right)-\frac1n.
$$

Finally, the sliding-window estimate with length $1/2$ gives $\mathbb E[(G-1/2)_+]\le 1/(n+1)$. Hence

$$
\mathbb E(G-h)\le s\,\mathbb P(G>1-s)
\le \frac{s}{(1/2-s)(n+1)}\le \frac1n.
$$

Adding these estimates and substituting the chosen value of $t$ proves the refinement.

## Related reading

- [Eckhard Schlemm, *Limiting distribution of the maximal distance between random points on a circle*](https://arxiv.org/abs/1405.6114) gives the fully independent spacing formula in the introduction.
- [Arjun Ramachandra and Karthik Natarajan, *Tight Probability Bounds with Pairwise Independence*](https://arxiv.org/abs/2006.00516) studies sums of pairwise independent indicators, such as the count in a fixed arc.

[Back to One Lap](../README.md)
