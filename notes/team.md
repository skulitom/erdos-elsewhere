# The red team

**EE-022 · Probability and fairness**

Four players have one die apiece. A and B play for red, C and D for blue. Each die has $n$ equally likely faces. Assign the numbers $1,\ldots,4n$ once each. Everyone in a game rolls independently once. Highest wins.

Every pair must play a fair game, with win chances $1/2$. Every group of three must also play a fair game, with win chances $1/3$.

> **Can red win at least 53% of the four-player games? What is the supremum over all $n$ and labelings?**

We get a range from $25/48$ to $5/9$, or roughly 52.08% to 55.56%.

## A surprise with four cubes

| Player | Labels | Wins out of 1,296 |
| --- | --- | ---: |
| A | 2, 7, 10, 15, 18, 23 | 324 |
| B | 4, 5, 11, 14, 17, 24 | 336 |
| C | 3, 6, 9, 16, 19, 22 | 324 |
| D | 1, 8, 12, 13, 20, 21 | 312 |

Red wins 660 times out of 1,296. Try removing any one player. Each of the remaining three now wins exactly 72 of the 216 possible rolls.

[The search](../dice_checks.py) finds 192 labelings that pass all the tests on six faces. None gives red more than 660 wins. To reproduce the search, represent a pair order AB by the counts of B faces below the six successive A faces. There are 58 nondecreasing lists between 0 and 6 summing to 18.

Take three pair orders AB, AC and BC. At each A face the proposed counts of B and C below it must describe a prefix of the BC order. This is necessary and sufficient to merge the three orders. Sum the products of the two counts at each A face, then do the same for B. If both totals are 72, C has 72 wins too. This leaves 66 triple orders. Join four such orders agreeing on each shared pair. They determine one global order because a directed cycle in a complete orientation would force a directed triangle, already excluded by the triple orders.

## A larger lead

For a compact description give a location its multiplicity in parentheses. Expand each location into consecutive distinct labels and number them in increasing order. Every row uses 120 faces.

| Player | Locations and multiplicities | Four-player wins |
| --- | --- | ---: |
| A | 8 (90), 20 (30) | 57,600,000 |
| B | 4 (40), 12 (48), 16 (32) | 50,400,000 |
| C | 1 (10), 3 (10), 5 (10), 7 (10), 9 (10), 11 (10), 13 (25), 15 (25), 17 (5), 19 (5) | 49,680,000 |
| D | 2 (20), 6 (20), 10 (20), 14 (50), 18 (10) | 49,680,000 |

This gives red $108{,}000{,}000/120^4=25/48$. A alone has reached the largest possible individual win probability.

## An individual ceiling

Condition on A’s face. Let $X,Y,Z$ be the fractions of B, C and D that it beats. These three numbers increase together as A’s label rises. Their means are all $1/2$. Each pair product has mean $1/3$.

Weight the distribution of A’s face by $1-X$. This conditions on A losing to B. The new means of $Y$ and $Z$ are both

$$
\frac{1/2-1/3}{1-1/2}=\frac13.
$$

Under any such weighting, $Y$ and $Z$ have nonnegative covariance. For two independent faces from the new distribution, the product of the differences in $Y$ and in $Z$ is nonnegative. Its expectation is twice their covariance. Therefore

$$
\mathbb E[(1-X)YZ]\ge\frac12\cdot\frac19=\frac1{18}.
$$

Subtract from $\mathbb E[YZ]=1/3$. A's winning probability $\mathbb E[XYZ]$ is at most $5/18$. Applying the same bound to B gives $5/9$ for red. The argument leaves open how close two teammates can get to their individual ceilings **at the same time**.

[Lean](../Dice/Team.lean) proves the weighted covariance inequality, the individual and team ceilings, and verifies all tests and the red win counts for both examples. The formalization permits compressed groups and zero multiplicities. Dropping empty groups and ranking the rest gives the original model.

## A finite reduction

There is a way to search without fixing the common face count. Start with any valid design. Hold three dice fixed and vary just the probabilities of the remaining die on its existing labels. The team objective is linear. The constraints need at most ten equations, one for total mass, three for pair tests and two for each of the three relevant triples. A third winner probability in any triple is automatic.

If more than ten masses are positive there is a rational direction supported on them that preserves all equations. Choose the sign that does not reduce the objective. Move until a mass vanishes. Repeating for each die leaves at most ten groups per die and never decreases the score. Rational probabilities can be expanded to equal face counts by taking a common denominator. This reduces the supremum to finitely many orders with rational weights, although the optimization over the weights remains.

## Related work

[Building Sets of Permutation-Fair Dice](https://doi.org/10.1080/00029890.2024.2345576) studies equal probabilities for entire finishing orders, including tests on subsets. Here the tests concern only winners in smaller games. Our objective measures how much bias can remain in the full game.

This AI-assisted proposal and its arguments have not undergone independent mathematical review. Novelty and open status remain unverified.

[Back to the collection](../README.md)
