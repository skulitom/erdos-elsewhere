# High or low?

**EE-021 · Nontransitive dice**

Design three dice A, B and C with finitely many distinct labels. No two dice share a label. You may choose the face probabilities. All rolls are independent.

Before a match, a referee announces **high** or **low**. Each player rolls twice and keeps the higher result under high, the lower under low. In both cases the larger of the two kept results wins.

You want A to beat B, B to beat C and C to beat A. Your score is the least of those three win probabilities under both rules, six probabilities in all.

> **Can any design score at least 61%? More sharply, can the seven groups below match or beat every design?**

## Six faces

Try these ordinary dice with equally likely faces.

| Die | Labels |
| --- | --- |
| A | 4, 5, 6, 7, 16, 17 |
| B | 2, 3, 12, 13, 14, 15 |
| C | 1, 8, 9, 10, 11, 18 |

| Desired win | High, out of 1,296 | Low, out of 1,296 |
| --- | ---: | ---: |
| A over B | 784 | 784 |
| B over C | 804 | 780 |
| C over A | 780 | 804 |

The worst chance is $65/108$, just over 60%. These dice are optimal among three equally likely six-face dice with no shared labels.

## The proposed family

Read the labels upward. Only the order matters, so adjacent faces of a single die can be merged. Use the following seven groups.

| Owner | C | B | A | C | B | A | C |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Probability on that die | $y$ | $x$ | $1-x$ | $1-2y$ | $1-x$ | $x$ | $y$ |

Allow $0\le x\le1$ and $0\le y\le1/2$, dropping any empty groups. Six equal faces use $x=1/3,y=1/6$.

For high, A loses to B only when both A rolls land in its lower group and at least one B roll lands in its upper group. The same count with A and B interchanged and the labels reversed covers low. For B against C and C against A the probabilities switch places when the rule changes. The three distinct expressions are

$$
\begin{aligned}
f(x)&=1-(1-x)^2(1-x^2),\\
g(x,y)&=(1-y)^2-x^2(1-2y),\\
h(x,y)&=1-(1-y)^2+(1-x)^2(1-2y).
\end{aligned}
$$

The score is their minimum. This family alone comes very close to 61%. Its maximum exists by continuity on a compact rectangle and lies strictly between **0.607212975 and 0.607212977**.

To check both bounds take $u=0.334870888$, $v=0.175366218$. All three expressions at this point lie inside that interval. If $x\le u$, use $f(x)\le f(u)$. If $x\ge u$ and $y\ge v$, use $g(x,y)\le g(u,y)\le g(u,v)$. In the remaining region $h(x,y)\le h(u,y)\le h(u,v)$. [Lean](../Dice/Cycle.lean) checks these inequalities, the probability formulas and the six-face example with exact arithmetic.

## Why restrict the order?

Suppose an A face is immediately below a B face. Swapping them improves the desired A over B comparison under both rules. It leaves the other two comparisons unchanged. Similarly swap B below C, or C below A. The process stops because there are finitely many orders and the sum of the six probabilities strictly increases at each positive-mass swap.

Thus after merging consecutive faces the owners cycle through C, B, A, C, B, A, and so on up to a cyclic renaming. What prevents a long chain of groups from doing better? Even for seven groups, the proposed family imposes extra symmetry on the weights.

[The enumeration](../dice_checks.py) tries every remaining order with $n$ equally likely faces per die. It lists the possible splits into positive run sizes and scores the matchups from the cumulative face counts. With $i$ faces at or below a level, the numbers of ordered pairs keeping a score at or below that level are $i^2$ for high and $n^2-(n-i)^2$ for low.

| $n$ | Best wins with at most seven groups | Best wins overall | Outcomes |
| ---: | ---: | ---: | ---: |
| 5 | 340 | 340 | 625 |
| 6 | 780 | 780 | 1,296 |
| 7 | 1,276 | 1,356 | 2,401 |
| 8 | 2,164 | 2,352 | 4,096 |
| 9 | 3,645 | 3,735 | 6,561 |
| 10 | 5,673 | 5,744 | 10,000 |

Already at seven faces a restriction to seven groups costs something. The research question allows arbitrary probabilities, including the choice of different weights when shortening a chain.

## Related work

For either rule alone the kept scores are three independent random variables. [On cyclic and nontransitive probabilities, Lemma 2.3](https://arxiv.org/abs/2012.05198) gives the characterization of cyclic triples due to Trybuła and Suck. If the three winning chances are all at least $p$, one of the inequalities requires $p+p^2\le1$. Thus $(\sqrt5-1)/2$ is an upper bound even before imposing the other rule. [Balanced Nontransitive Dice](https://arxiv.org/abs/1602.00969) studies the ordinary one-roll setting.

This AI-assisted proposal and its arguments have not undergone independent mathematical review. Novelty and open status remain unverified.

[Back to the collection](../README.md)
