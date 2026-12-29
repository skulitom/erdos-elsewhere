# One of each height

**EE-010 · Discrete dynamics**

Divide $n$ cards into unlabeled piles. For each distinct height, take one card from **one** pile of that height. Stack the cards you took into a new pile and discard empty piles. Make all choices before moving any cards. Piles of equal height are interchangeable, so the next partition is determined.

For instance, $(1,2,2,5)$ becomes $(1,2,3,4)$ in one move. The next move leaves it unchanged. Count only the moves up to the first fixed position, so this example takes one move.

From a single pile of six cards it takes three moves. Add just one card and it takes six.

$$
\begin{aligned}
(6)&\to(1,5)\to(2,4)\to(1,2,3),\\
(7)&\to(1,6)\to(2,5)\to(1,2,4)\\
&\to(1,3,3)\to(2,2,3)\to(1,2,2,2).
\end{aligned}
$$

Write $T_k=k(k+1)/2$, with $T_0=0$.

> **Is the single pile the unique slowest start for every $n\ge 1$? Is the longest settling time the largest triangular number strictly below $n$?**

For $T_k<n\le T_{k+1}$ the single pile does take exactly $T_k$ moves. The challenge is to show that every other start takes fewer.

## Gaps run downhill

Call a positive height $j$ a gap if it is absent but some taller pile is present. If there are no gaps, the heights present are exactly $1,\ldots,d$ for some $d$. The selected piles of these heights become $1,\ldots,d-1$ and the new pile restores height $d$. All extra copies stay put.

Suppose $j$ is a gap **after** a move. Then $j+1$ had to be absent before the move, since a pile of that height would have produced one of height $j$. There must also have been a pile taller than $j+1$. Otherwise every old height was at most $j$, and even the new pile would have height at most $j$.

Thus a gap at height $j$ after $t$ moves forces a gap at height $j+t$ at the start. Two consequences follow.

* Every start with tallest pile $H$ settles within $H-1$ moves.
* The fixed positions are exactly those with no gaps. A gap in a fixed position would force arbitrarily high gaps in that same position.

[The Lean file](../Dynamics/Piles.lean) proves both facts and conservation of the number of cards. It encodes a pile of height $h$ by $h-1$.

## The single pile sets the pace

Assume $T_k<n\le T_{k+1}$. The case $k=0$ is immediate. Write $n=T_k+b$ with $1\le b\le k+1$ and let $[m]$ mean $\{1,\ldots,m\}$.

At time $T_r$ for $0\le r\le k-1$ the position has one pile of each height in $[r]$ and one tall pile of height $n-T_r$. To see this, start at $r=0$. During the next $r+1$ moves, provided $r<k-1$, the tall pile remains above $r+1$ because even at the end its height is $n-T_{r+1}\ge k+1$. After $s$ of these moves the other heights are

$$
[r+1]\setminus\{r+1-s\},\qquad 0\le s\le r+1.
$$

Indeed, each move adds a pile of height $r+1$ and shifts the missing height down one place. At $s=r+1$ the missing height is zero, outside the set, completing the induction.

At time $T_{k-1}$ there are heights $[k-1]$ and one pile of height $k+b$. For the first $b-1$ moves of this last stage, the same argument applies. After $s$ moves the smaller heights are $[k]\setminus\{k-s\}$ and the tall pile has height $k+b-s$. In particular, at $s=b-1$ the occupied heights are

$$
[k+1]\setminus\{k-b+1\}.
$$

If $b=k+1$, the last gap has just disappeared. Otherwise the two groups are about to meet, and repetitions may appear.

Here is what survives the meeting. Suppose the occupied heights are $[m]\setminus\{g\}$ with $1\le g<m$, and every height below $g$ occurs exactly once. The selected piles and the new pile together give $[m-1]\setminus\{g-1\}$. All unselected copies lie above $g$, so none can fill $g-1$ or create a repetition below it. They may keep height $m$ present. Thus the same description holds with $m$ or $m-1$ at the top and with the gap one step lower, until the gap reaches zero.

The final stage therefore takes exactly $(b-1)+(k-b+1)=k$ moves. The total is $T_{k-1}+k=T_k$.

## How much remains to check?

Any rival taking at least $T_k$ moves needs a starting pile of height at least $T_k+1$ by the gap bound. Removing it leaves at most

$$
T_{k+1}-(T_k+1)=k
$$

cards. So a search for rivals need only partition up to $k$ spare cards. The question is whether adding even one of those cards to the smaller piles always gives them a head start.

[An exhaustive check](../dynamics_checks.py) of all 215,307 partitions for $1\le n\le40$ gives the following maxima, each attained uniquely by the single pile.

| Cards | 1 | 2–3 | 4–6 | 7–10 | 11–15 | 16–21 | 22–28 | 29–36 | 37–40 |
|---|---|---|---|---|---|---|---|---|---|
| Moves | 0 | 1 | 3 | 6 | 10 | 15 | 21 | 28 | 36 |

## Related rules

In classical Bulgarian solitaire the player takes a card from **every** pile. Griggs and Ho study cycles and the time to reach them in [The Cycling of Partitions and Compositions under Repeated Shifts](https://people.math.sc.edu/griggs/cycling.pdf). Eriksson, Jonsson and Sjöstrand let the number removed from a pile depend on its height in [Limit Shapes of Stable and Recurrent Configurations of a Generalized Bulgarian Solitaire](https://combinatorialpress.com/article/ojac/vol15/192.pdf). Here piles of the same height contribute one card between them.

This AI-assisted proposal and its arguments have not undergone independent mathematical review. Novelty and open status remain unverified.

[Back to the collection](../README.md)
