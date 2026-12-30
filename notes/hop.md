# One broken tile

**EE-024 · Subsequences with gaps**

Lay down a row of A and B tiles. Someone breaks one tile of their choice. Its space stays in the row. Now they hand you any message of $k$ letters. Start on any intact tile and spell the message by jumping **two or three positions forward** each time. You may jump over the hole.

> **Must a row that always works have at least $4k$ tiles? For $k\ge3$, must every working row of length $4k$ alternate within each half?**

An example for $k=3$ is `ABABABABABAB`. With positions numbered from zero, the message BAB can use $1,4,7$. Break tile 4 and it can use $3,6,9$ instead.

Write $R(k)$ for the shortest positive length that works. We have $3k\le R(k)\le4k$ for every $k\ge1$.

## Why four copies of the length suffice

Use the alternating row starting with A. Given a message, start at position 0 or 1 according to the first letter. Jump 2 for a repeated letter and 3 for a change. Call the positions $p_0,\ldots,p_{k-1}$. The path fits since $p_i\le1+3i$. Every even shift still spells the message.

Suppose a broken tile $z$ spoils every shift that fits. At shift $2d$ write $p_{t_d}+2d=z$. Each new hit has a strictly smaller index, so $t_d+d\le t_0$. This gives

$$
z\le 1+3t_0-d,\qquad
p_{k-1}\le z+3(k-1-t_0).
$$

As long as $d<k$ the next shift fits, since $p_{k-1}+2(d+1)\le3k+d<4k$. We would therefore reach $d=k$, impossible because $t_0<k$.

## Why three copies are necessary

Break the last tile. For message letter $i$ choose the opposite of the tile at $3i$, extending the row arbitrarily beyond its end to make the rule well defined. A path spelling this message starts at position at least 1. If its $i$th position is at least $3i+1$, the next one is at least $3(i+1)$ and cannot equal it. The last position is at least $3k-2$. We need one more position for the broken tile.

Without a break these two arguments give the exact answer $3k-1$. The extra space needed to withstand one failure is the issue.

## How rigid is a shortest row?

The [finite search](../words_checks.py) considers every row of length $4k$ up to swapping the letters. For each break and each message prefix it stores the set of possible endpoints. Shift that set by 2 and by 3, take the union, then keep only intact tiles with the desired letter.

| $k$ | 1 | 2 | 3 | 4 | 5 | 6 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| $R(k)$ | 4 | 8 | 12 | 16 | 20 | 24 |
| Working rows starting with A | 3 | 3 | 2 | 2 | 2 | 2 |

For $3\le k\le6$ the two rows are $(AB)^{2k}$ and $(AB)^k(BA)^k$. At every tested $k$ the rows starting with A have distinct prefixes of length $4k-1$. A shorter working row could be extended arbitrarily, giving two that agree except at the last tile. Indeed if a new tile breaks, the original row can still be read by pretending one of its own tiles broke.

The same extension argument shows why an affirmative answer to the second question would imply the lower bound $4k$ for $k\ge3$. Testing that second construction alone, the script finds it works for every message and every break through $k=18$. It would be interesting to prove separately that it always works.

## What is checked

[Lean](../Words/Hop.lean) proves both bounds for all positive $k$, including the argument about blocked shifts. The two targets are `sharp` and `onlyTwo`. The latter is a necessary condition.

Day, Kosche, Manea and Schmid study [subsequences with gap constraints](https://arxiv.org/abs/2206.13896). In their terminology the allowed gaps here have length one or two. The extra choice in this problem is a forbidden landing position that leaves the distances unchanged.

This AI-assisted proposal and its arguments have not undergone independent mathematical review. Novelty and open status remain unverified.

[Back to the collection](../README.md)
