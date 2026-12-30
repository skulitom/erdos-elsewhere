# The price of a palindrome

**EE-027 · Palindromic partitions**

Cut a word of A’s and B’s into nonempty consecutive pieces. You pay one coin per piece and one coin for each letter you change. Every finished piece must read the same forwards and backwards.

For `ABBAAB` a single piece costs four coins. One cut gives `A | BBAAB`, which needs just one change, for a total of three coins. We can also leave every letter alone and pay three coins for `A | B | BAAB`.

Let $F(n)$ be the largest optimal price among words of length $n$. Joining partitions shows that $F$ is subadditive, so $\alpha=\lim F(n)/n$ exists.

> **Is $\alpha=5/22$? More strongly, is $22F(n)-5n$ bounded above?**

We get $5/22\le\alpha\le1/4$. The gap is one coin per 44 letters.

## A universal discount

A piece needs exactly one change per unequal mirror pair. For a word of length $n>0$, number the letters from zero. For each $c$ from 0 to $n-1$, split after position $c$, omitting the empty piece if $c=n-1$. Both pieces together pair position $i$ with $c-i$ modulo $n$.

Every unordered pair of distinct positions is compared for exactly one choice of $c$. If the letter counts are $a,b$, the average number of mismatches is $ab/n\le n/4$. One split therefore costs at most $2+n/4$.

## A word that charges five coins per repeat

Repeat this block $m$ times, $m\ge1$.

```text
AAABAABABBBAAABABBABBB
```

Its optimal price is **exactly $5m+1$**. For the upper bound peel off the first two letters and the last three, both palindromes. In the middle piece exactly $5m-2$ mirror pairs disagree. For one repeat the split is `AA | ABAABABBBAAABABBA | BBB`.

For the lower bound number phases from 0 to 21 and assign them the following credits $v$ in order.

```text
20 16 11 6 1 18 13 8 3 20 15 10 5 0 17 12 7 2 19 14 9 4
```

Let $e(i,r)$ count unequal mirror pairs in the piece of length $r$ starting at phase $i$. Use indices modulo 22 for the credits. Every piece satisfies

$$
5r + v(i+r) + \mathbf{1}_{i=0}
\le 22(1+e(i,r))+v(i).
$$

For $r<44$ this takes 968 checks, including empty pieces for the induction. To pass from $r$ to $r+44$, peel off 22 pairs. At least ten disagree for every possible pair of starting and ending phases. The middle returns to the same starting phase, so the right side rises by at least 220, enough for 44 more letters.

Sum over all pieces. The credits cancel because the word ends at the same phase where it started. The first piece contributes a bonus of one on the left. The price is an integer strictly above $5m$.

## How to look for a better obstruction

Try a period of length $p$. Compare it with every rotation of its reversal. If one comparison differs at $h$ positions, the long-run price per letter is at most $h/(2p)$. Trim fewer than $p$ letters at the end to align the middle of a single long piece with this reflection. Every $p$ successive mirrored pairs then cost $h$ changes, with bounded extra cost for the ends.

This test rules out many periods before one considers any complicated partitions. The [search](../words_checks.py) checks through period 22 by default. The displayed block has ten mismatches on twenty axes, twenty on one and twenty-two on one. Passing this test only makes it a candidate. The credits certify that using more cuts cannot beat the predicted rate.

A previous candidate, `AAABABBBAABABB`, gave $3/14$. There is a link between the two. For $p=7$ or $11$, take the nonzero squares modulo $p$, mark the corresponding positions B in two identical length-$p$ rows, then change the zero position of the second row to B. Concatenate them. This gives the two examples up to rotation and reversal. The same recipe at $p=19$ allows a partition costing eight coins per 38 letters for one rotation, already cheaper than $5/22$.

## What is checked

[Lean](../Words/Mirror.lean) proves the exact price for every positive number of repeats, including the finite inequalities and the partition attaining equality. The averaging bound is an argument on this page. The two targets, `rate` and `bounded`, concern **all** binary words.

Ravsky’s [On the palindromic decomposition of binary words](https://arxiv.org/abs/1004.1278) studies partitions when the letters must stay as written.

This AI-assisted proposal and its arguments have not undergone independent mathematical review. Novelty and open status remain unverified.

[Back to the collection](../README.md)
