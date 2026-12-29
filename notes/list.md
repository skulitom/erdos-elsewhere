# A list for any size

**EE-013 · Approval voting**

Candidates stand in a line. Each voter approves exactly two neighboring candidates. A voter is represented if at least one of those two wins a seat.

You have all the ballots, but the committee size has yet to be announced. Submit one list of all candidates in any order. If there are $k$ seats, the first $k$ names win. Write $M_k$ for the largest number of voters you could represent if you knew $k$ in advance.

> **Can one list always represent at least $\rho M_k$ voters at every size $k$ simultaneously, where $\rho=(1+\sqrt5)/4\approx0.809017$?**

The proposed factor cannot be increased. A simple greedy rule guarantees $3/4$. The question is whether the gap between those two numbers is real.

## Five candidates set the ceiling

Each number below counts the voters approving the candidates on either side of it.

~~~text
A ── 5 ── B ── 8 ── C ── 8 ── D ── 5 ── E
~~~

For one seat, $C$ represents 16 voters. For two seats, $B,D$ represent all 26. Start with $C$ and you can reach only 21 with two seats. Start with $B,D$ and your first name represents 13. The better guarantee comes from $B,D$, since $13/16>21/26$.

Now use the counts $b,a,a,b$ with $0<b\le a$. The best simultaneous fraction is exactly

$$
\max\left\{\frac{a+b}{2a},\ \frac{2a+b}{2(a+b)}\right\}.
$$

Starting away from $C$ forces the first bound at one seat, which the list beginning $B,D$ attains. Starting at $C$ forces the second bound at two seats, attained by beginning $C,B,D$. Each list represents everyone from the third seat onward.

The first fraction increases with $b/a$ and the second decreases. They coincide at $b/a=(\sqrt5-1)/2$, where both equal $\rho$. Integer ballot counts can approach this point as closely as desired. The [Lean file](../Ballots/Seats.lean) proves the universal upper bound by rounding $a(\sqrt5-1)/2$ up to the next integer.

## A three-quarter guarantee

Think of the voter counts as a row of numbers. A **block** is one entry or two consecutive entries. Its weight is their sum.

Choose the next candidate who represents the most additional voters. Each new name claims a block consisting of the gaps it reaches for the first time. Count even gaps with zero voters, and ignore empty claims. By the end these greedy blocks partition the row. Their weights are nonincreasing because each candidate's remaining gain can only decrease.

Fix $k$ and take an optimal committee of that size. In any order, let its members claim their own newly reached gaps. This gives at most $k$ disjoint challenger blocks worth $M_k$ altogether. We will pay for them using at most $k$ greedy blocks. The first $k$ names in the greedy list are at least as good as any such selection.

Join each challenger block to every greedy block it meets. Every block has at most two neighbors. Components containing challengers are paths. Indeed, whenever a block meets two others, one touches its left entry and the other its right entry. Continuing through successive blocks therefore moves along the row and cannot return to the start.

If a component has at most as many greedy blocks as challenger blocks, take all its greedy blocks. They cover the component's entire challenge. Otherwise the path has $r$ challenger blocks and $r+1$ greedy blocks, with greedy blocks at both ends. Each challenger spans two entries in distinct greedy blocks.

- **One challenger.** When the first of its two greedy neighbors was chosen, both entries were still available. The candidate between them could have taken both. So the greedy choice was worth at least the whole challenge.
- **Two challengers.** Write the path as $G_1,X,G_2,Y,G_3$. If $G_1$ came first among the three greedy blocks, it was worth at least $X$. The earlier of $G_2,G_3$ was worth at least $Y$. The other end works the same way. If $G_2$ came first, it was worth at least the larger of $X,Y$, hence at least half their total. Add the heavier of $G_1,G_3$ to get at least half of any remainder. Together they reach at least three quarters.
- **Three or more challengers.** Take all but the lightest greedy block. This keeps at least $r/(r+1)\ge3/4$ of the greedy weight in the component.

Summing over components gives the claimed guarantee at every size. Lean checks the middle-block and lightest-block arithmetic. The path argument above is a written proof.

With counts $1,1,1,1$, a greedy tie can favor $C$ first and reach only three of the four voters with two seats. Even a unique first choice can approach this loss by taking $a=b+1$ with large $b$.

## Where to look for a better list

Try a different partition of the row into blocks. Sort its blocks by decreasing weight. For each block list the candidate just to the right of its first gap, then append all unused candidates. The chosen names are distinct, and each represents the whole block assigned to it. Earlier names may already have reached some later gaps.

If the path comparison above is to certify $\rho$, only components with one through four challengers need attention. For $r\ge5$, dropping the lightest block already keeps at least $5/6$. Can we choose a partition that passes all the shorter tests?

[The experiment](../ballots_checks.py) checks every nonempty profile on two through seven candidates with at most three voters on each gap. All 5,454 profiles meet the proposed factor. For each subset of candidates the program asks whether some possible last name can be removed to give an already successful shorter list. It tests the irrational threshold by squaring integers after checking the sign. It also verifies the exact five-candidate formula for twelve pairs of consecutive Fibonacci numbers starting with $b=1,a=2$.

## Related work

Bienkowski and coauthors study a common order for all sizes in [Incremental Submodular Maximization](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ESA.2026.134). Their general class includes approval coverage. Here the restriction to neighboring pairs gives the short path comparison.

The block formulation also connects to [Robust randomized matchings](https://arxiv.org/abs/1705.06631) by Matuschke, Skutella and Soto. A two-entry block can be encoded by joining neighboring entries and a singleton by joining an entry to its own extra leaf. Disjoint blocks form a matching. Here the weights come from the entries and we seek a single deterministic list.

This AI-assisted proposal and its arguments have not undergone independent mathematical review. Novelty and open status remain unverified.

[Back to the collection](../README.md)
