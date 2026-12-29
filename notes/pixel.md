# The restless pixel

**EE-008 · Discrete dynamics**

Color every square of the infinite square grid black or white. At each tick a square takes a vote among itself and its four edge neighbors. All squares adopt the majority color simultaneously.

On a checkerboard every pixel changes forever. So watch just the origin and look only at times $0,2,4,\ldots$. Count a change each time its color differs from what you saw two ticks earlier.

> **Can the origin change color seven times on this schedule, with pauses allowed? What is the largest possible number $M$ of changes?**

Here is a pattern giving six. A weighted count of disagreements gives $6\le M\le37$.

## Six in a row

Repeat this tile every eleven squares in both directions. The origin is the middle square of the middle row. A `#` is black and a `.` is white.

```text
###...#....
#.#####...#
...#...#..#
#.#.#.#.#.#
.#..#.###.#
..###..#..#
.#...##.#.#
..##.#.#..#
...#.##.###
##..#..#.#.
.##.#.###.#
```

With black written as $1$, the first thirteen observations at **every** tick are

$$
0\,0\,1\,0\,0\,1\,1\,1\,0\,1\,1\,0\,0.
$$

Read every other digit from the left to get $0,1,0,1,0,1,0$. This example came from a Boolean satisfiability search. [Lean](../Dynamics/Pixel.lean) checks all twelve transitions on the tile, proves that these checks apply on the infinite grid and verifies the count. [The Python check](../dynamics_checks.py) reads the tile directly from this note and replays it.

## A weight for each vote

Write $X_t(v)$ for the color at site $v$ at tick $t$. Let $N[v]$ include $v$ and its four neighbors. Think of the grid as four quadrants sharing the axes. For a site with absolute coordinates $(i,j)$ give it weight

$$
a_{i,0}=2^{-i},\qquad a_{0,j}=2^{-j},\qquad
a_{i,j}=\frac{a_{i-1,j}+a_{i,j-1}}3\quad(i,j\ge1).
$$

Weights strictly decrease as either coordinate increases. For the step from column zero to column one, use induction on $j$. The inequality $a_{1,j-1}<a_{0,j-1}=2a_{0,j}$ gives $a_{1,j}<a_{0,j}$. For later columns, compare the two recurrence formulas and induct on $i+j$. The other direction follows by symmetry.

Give a pair of neighbors the weight of the endpoint nearer the origin in grid distance. A vote from a site for itself has that site's weight. Denote these symmetric weights by $w_{uv}$.

At an off-axis site the two inward votes together have weight $3a_{i,j}$. The remaining three each weigh $a_{i,j}$. On an axis away from the origin, one vote weighs $2a_{i,j}$ and four weigh $a_{i,j}$. In both cases any three votes weigh at least as much as the other two together. So the usual majority minimizes the weight of disagreement. At the origin all five votes weigh one, and choosing the other color costs at least one extra unit.

## Spending a disagreement

Define

$$
E_t=\sum_v\sum_{u\in N[v]} w_{uv}
  \mathbf{1}\{X_{t+1}(v)\ne X_t(u)\}.
$$

The majority disagrees with at most two votes. Their total weight is at most $2$ at the origin and at most $3a_{i,j}$ everywhere else. Each of the four open axis rays has total site weight $1$. Each open quadrant has total site weight $2$. Indeed, summing the recurrence on $1\le i,j\le n$ gives $3S_n\le 2S_n+2$ for the sum $S_n$ there. This proves convergence. Summing on the full quadrant then gives $3S=2S+2$. Thus

$$
E_t\le2+3(4+4\cdot2)=38.
$$

In fact $E_t<38$. For an off-axis site to attain its bound both inward votes must disagree with the majority, so its own vote and both outward votes must agree. Equality at $(1,1)$ would force $X_t(1,1)=X_t(2,1)$, while equality at $(2,1)$ would force the opposite.

Now swap $u$ and $v$ in $E_t$. This compares $X_t(v)$ with the five votes around $v$ at tick $t+1$. The next energy $E_{t+1}$ compares $X_{t+2}(v)$ with those very same votes. The latter color wins the vote, so no site's contribution increases. Whenever $X_t(0)\ne X_{t+2}(0)$ the origin saves at least one unit. As the energy stays nonnegative, there are at most $37$ changes, even counting the odd and even schedules together.

## Where to look next

Any seventh change would occur at some finite tick $T$. Only sites within grid distance $T$ of the origin could affect those observations, so a successful example could always be repeated periodically with a large enough tile. The difficulty with ruling one out by a finite search is that the energy bound counts changes and says nothing about how long the pauses can be.

The weighted argument adapts the method behind Theorem 1.5 of Omer Tamuz and Ran J. Tessler's [Majority Dynamics and the Retention of Information](https://www.tamuz.caltech.edu/papers/retention.pdf). The grid weights here allow ties away from the origin. Lean checks the local cost inequality after scaling the five weights to integers. The infinite sum argument is given above in prose.

This AI-assisted proposal and its arguments have not undergone independent mathematical review. Novelty and open status remain unverified.

[Back to the collection](../README.md)
