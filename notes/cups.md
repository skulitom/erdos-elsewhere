# Five cups

**EE-009 · Pairwise averaging**

One cup holds a liter of water. Four more are empty. In one move, choose any two cups and split their combined water equally between them. How evenly can you distribute the liter in exactly $t$ moves?

Exact equality is impossible. Every amount is a multiple of $2^{-t}$ liters, and $1/5$ never lies on that grid. Try aiming for the closest mark on the grid in **just one cup**.

> **For every even $t\ge 0$, can one cup finish exactly $1/(5\cdot 2^t)$ liters away from $1/5$?**
>
> **For every $t\ge 0$, can the difference between the fullest and emptiest cups be at most $4/2^t$ liters?**

The schedule can depend on $t$. A yes to the first question gives a yes to the second. The factor four in the second question is sharp at every $t\ge 7$ if attainable, by the argument below.

## Four extra moves

Write amounts as integer numerators over $2^t$. At each move the selected numerators both become their sum and the other three double. For even $t$, the remainder of $2^t$ modulo five is $1$ or $4$. Thus a numerator $p$ hits the closest mark exactly when

$$
|5p-2^t|=1.
$$

For odd $t$ the smallest possible absolute error in this formula is two. Just leave the successful cup from time $t-1$ untouched for one move.

For a concrete hit, number the cups from 0 to 4 and start with cup 0 full. Mix it in turn with cups **1, 2, 1, 3, 4, 1, 4, 1**. You get

$$
\frac{1}{256}(51,51,64,48,42).
$$

Leave cup 0 alone and mix the pairs $(1,2),(3,4),(1,3),(2,4)$. The result is

$$
\frac{1}{4096}(816,820,820,820,820).
$$

Those four moves always put the average of the other four amounts into each of those cups. Starting from a hit $p$, the new numerators are $16p$ and four copies of $4(2^t-p)$. Their spread is $4|5p-2^t|=4$. One more move involving cup 0 halves the spread in liters, keeping it at four grid units. This covers all times from four onward if the first question has a positive answer. At times zero through three, use the successive prefixes of $(0,1),(0,2),(1,3)$.

[Lean](../Dynamics/Cups.lean) checks this implication, including the moves, conservation and the initial cases. It allows the initially full cup to be chosen freely and asks for a hit in cup 0. Relabeling the cups gives the stated question.

## Three choices per move

Call the least $d$ for which every amount is a multiple of $2^{-d}$ the **depth**. Each move raises the depth by at most one. A hit at a positive even time $t$ has odd numerator, so every move up to that hit must raise the depth.

A rise takes one odd and one even numerator, measured at the current depth. Only the newly mixed pair has odd numerators afterward. The next rise therefore selects one member of that pair and one of the other three cups. Since the pair has equal contents, we can always use cup 0 as its representative. We can also fix the first partner to be cup 1.

Starting at $(1,1,0,0,0)$ after the first move, each further move has the form

$$
(p,p,a,b,c)\longmapsto(p+a,p+a,2p,2b,2c),
$$

where any of the last three entries may be chosen for $a$. This gives a short search for hits. The table counts partner sequences, distinguishing cups with equal contents. Each digit in the last column names the partner for cup 0.

| Moves | Successful sequences | One example |
| --- | --- | --- |
| 2 | 3 | $12$ |
| 4 | 12 | $1213$ |
| 6 | 24 | $123142$ |
| 8 | 108 | $12134141$ |
| 10 | 384 | $1213141423$ |
| 12 | 1080 | $123413414242$ |
| 14 | 3672 | $12341314214141$ |

[The Python check](../dynamics_checks.py) counts the sequences, replays the examples and checks the four-move and five-move continuations at every finish time from 6 through 19. A separate search over all moves up to relabeling gives minimum spreads in grid units of $1,1,2,2,2,2,2,4,4,4,4$ at times zero through ten.

## Why fewer than four grid units fail

Here is a preliminary argument for the lower bound. Work throughout in numerators at the **current depth**, which can differ from the number of moves.

In a run consisting only of rises, the three entries outside the latest pair have a useful property. Their **positive** values are divisible by distinct highest powers of two. Indeed, the three start at zero. Each rise inserts twice an odd number and doubles the two other retained entries. From the second rise onward, one of the three is twice an odd number and the other two are multiples of four.

### An obstruction after a run of rises

Suppose the run reaches depth $d\ge5$ in $d$ moves. Its odd pair $q,q$ cannot coexist with an even entry $e$ satisfying

$$
|e-q|=1,\qquad 4q+e=2^d.
$$

To see why, $5e=2^d\pm4$, so $e$ is divisible by four but not eight. This entry must have survived untouched for two moves from an odd entry $p=e/4$ at depth $d-2$. Write the state then as $(p,p,a,b,c)$ and put $N=2^{d-2}$. The next two rises must use the other $p$ with one of the three remaining entries, say $a$, then one member of that new pair with another entry, say the doubled $b$. Hence

$$
2p+a+b+c=N,\qquad q=p+a+2b,\qquad q+p=N.
$$

Subtracting gives $b=c$. By the distinct powers property, both must be zero. Now $5p=N\pm1$ and $N\ge8$, giving $a=N-2p>N/2$. This is impossible since no cup can exceed half a liter after the first rise.

### The last two moves

Suppose the spread after $t\ge7$ moves is strictly less than $4/2^t$ liters. Since equality of all amounts is impossible, the final depth must be $t$ or $t-1$.

At depth $t$ all moves were rises. The two entries divisible by four must differ by at least four unless both are zero. With two zeros the largest entry is at least $2^t/3$, also too large.

At depth $d=t-1$, exactly one move kept the depth unchanged and the rest were rises. The final spread in units of $2^{-d}$ must be one. The last two moves cannot both be rises, since they would leave one entry twice an odd number and two entries divisible by four. Thus the move preserving depth came last or next to last.

**If it came last**, the preceding state had just two odd entries, equal to some $q$. Mixing those two changes nothing. Mixing one odd and one even raises depth. So the last move mixed two even entries, leaving $q,q$ and one even entry $e$ untouched.

- If the new pair is odd, both must equal $q$ because the spread is one. Then $4q+e=2^d$ and $|q-e|=1$, which the obstruction excludes.
- If the new pair is even, both must equal $e$. Write $e=2p$. Now $q+3p=2^{d-1}$, so $p$ is odd. The untouched $2p$ came from the odd pair $p,p$ at depth $d-1$. The rise that formed $q$ mixed one $p$ with an even entry $a=q-p$. Thus $4p+a=2^{d-1}$ and $|a-p|=|q-e|=1$, again excluded.

**If it came next to last**, the final rise leaves two odd entries $q,q$ and three equal even entries $2p$. Again $q+3p=2^{d-1}$ makes $p$ odd. Immediately before that rise there were at least three copies of $p$. The sum was even, so there were four odd entries. The move preserving depth must have created two of them by mixing even entries, alongside the previous odd pair. Since these are two equal pairs and three entries agree, all four equal $p$. The remaining even entry $a$ survived the move that preserved depth. The last rise gives $q=p+a$. Just before the move preserving depth we therefore had an odd pair $p,p$ and an entry $a$ with $4p+a=2^{d-1}$ and $|a-p|=1$. This is the same obstruction.

That exhausts the cases. Lean checks the parity step and the arithmetic forcing $b=c$. The full lower bound here is a written argument.

## Related work

Shi, Li, Johansson and Johansson prove in [Finite-time Convergent Gossiping](https://arxiv.org/abs/1206.0992) that symmetric pairwise averaging can reach exact consensus for arbitrary initial data in finite time precisely when the number of participants is a power of two. Here we fix a single initial distribution on five cups and ask how close a schedule tailored to its deadline can get.

This AI-assisted candidate and its arguments have not undergone independent mathematical review. Novelty and open status remain unverified.

[Back to the collection](../README.md)
