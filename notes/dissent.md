# The dissenting ballot

**EE-012 · Social choice**

Seven candidates sit in a circle. Can each beat the next three clockwise with at least two thirds of the votes? Here are three ballots, best first.

~~~text
0 1 2 3 4 5 6
3 4 5 6 0 1 2
6 2 5 1 4 0 3
~~~

All 21 comparisons come out two to one. The first two voters go around the circle one seat at a time. The third takes steps of three. At this threshold every voter must follow one of these two routes, starting anywhere. What if we let the margins slip a little?

## The question

Take $n=2d+1$ candidates with $d\ge2$ and any finite, nonempty electorate of strict rankings. For every $i$ and $1\le s\le d$ we want $i$ ahead of $i+s$ modulo $n$. Let $\varepsilon$ be two thirds minus the smallest supporting fraction for any of these comparisons.

For each ballot count the fewest adjacent swaps needed to turn it into a clockwise reading with step **one** or step **$d$**, allowing any starting seat. Equivalently, minimize the number of unordered pairs ranked differently. Let $D$ be the average of these minima over voters, and put

$$
C_n=\sup_{\varepsilon>0}\frac{D}{n^2\varepsilon},
$$

where the supremum runs over electorates with positive shortfall.

> **As $n$ grows through odd numbers, does $C_n/\lfloor\log_2 n\rfloor$ converge? If so, what is its limit?**

The surprise is the logarithm. A constant times $n^2\varepsilon$ cannot bound the mean number of swaps. The arguments below give

$$
\frac12\le\liminf\frac{C_n}{\lfloor\log_2 n\rfloor}
\le\limsup\frac{C_n}{\lfloor\log_2 n\rfloor}\le360.
$$

## Why two thirds?

The three ballots generalize. Start at $0,d,2d$ with steps $1,1,d$ respectively. The first two dissent when the path from $i$ to $i+s$ crosses their starting cut. At most one of those cuts is crossed. The last ballot gives candidate $i$ the rank $2(2d-i)$ modulo $n$, with ranks starting at zero. Along the path its rank decreases by $2s$ modulo $n$. It wraps exactly when $i$ lies among the $s$ seats just before either cut. Hence exactly one voter dissents.

Write $i\to j$ for a desired comparison. In any directed triangle each voter must dissent once or twice. Thus two thirds is best possible, and the fraction of voters who dissent twice on any given triangle is at most $3\varepsilon$. Indeed, the three dissent fractions sum to one plus that fraction, and each is at most $1/3+\varepsilon$.

## A small check controls all circle sizes

Fix a voter. Read the ballot cyclically for a moment, forgetting where the list begins. On a directed triangle a single dissent means the voter reads its three names in the prescribed cyclic order. Call a triangle with two dissents a failure.

For $n=5,7,9$, the [finite check](../ballots_checks.py) rotates the ballot to start with 0 and tries all $(n-1)!$ orders. Exactly two have no failures, the two readings described above. The numbers of directed triangles are 5, 14 and 30 respectively.

Here is how to use just those checks on a larger circle.

1. Renumber seats temporarily in step-$d$ order, so position $t$ holds the old name $td\bmod n$. An arrow points forward through an **odd** number of positions, because $d(2r+1)\equiv d-r\pmod n$.
2. Mark the **original names** $0,1,2$ and any pair of distinct names $x,y$ other than 0. In each even gap between successive marks insert one extra mark one position from its start. Now all gaps are odd. There are at most nine marks, since the total gap length is odd. If there are only three, split one gap of length at least three into three odd gaps.
3. On this smaller odd circle the arrow rule is unchanged. Both readings restrict to the corresponding readings there. Indeed step $d$ reads in temporary position order. Step one reads backward by twos, taking the odd positions in decreasing order after 0 and then the remaining even positions in decreasing order. Parity is preserved when the marked positions are numbered from 0 because all their gaps are odd.

The two readings have opposite cyclic orders on $0,1,2$. Choose the reference reading agreeing with the voter's order on this triple. This choice works for every pair $x,y$ at once. After rotating voter and reference to start at 0, disagreement on $x,y$ requires at least one triangle failure within the marked set. The union bound gives probability at most $90\varepsilon$ for such a disagreement for a uniformly chosen voter.

At zero shortfall this proves the claimed rigidity. For positive shortfall we still have to put the ballot's original beginning back.

## Finding the cut

For each voter, list the names in the chosen reference order starting with 0. Label each name by a bit, 1 if it came before 0 on the original ballot and 0 otherwise. We want the bits to read as zeros followed by ones. Moving the ones to the front would then just rotate the reference.

An inversion in the bits, a 1 at position $i$ followed by a 0 at $j$, is a disagreement of the two rotated orders. Give it weight $1/(j-i)$ and let $W$ be the sum of weights. Scan from left to right and match each 0 to the latest unmatched earlier 1 if possible. Each matched interval has inversions of total weight at least one incident with its endpoints. Its endpoints form an inversion, and each interior bit forms an inversion with one of them. All these weights are at least $1/(j-i)$. Across the matching an inversion can be counted at most twice. Thus there are at most $2W$ matches.

We can sort the bits by deleting one endpoint per match. If every 1 was matched, delete all ones. Otherwise take the first 1 that ended unmatched. Every 1 before this point was matched to a 0 before it, since a later 0 would have taken our unmatched 1 first. Every 0 after this point was matched to a 1 after the point. Delete the earlier ones and the later zeros.

Cut the reference between the surviving zeros and ones, placing the ones first. On the surviving names, every disagreement with the original ballot already occurred in the rotated orders. Deleted names cost at most $2nW$ more pairs.

The reference depends on the voter. For each fixed unordered pair, bound its expected contribution to $W$ by $90\varepsilon$ times the **sum** of its two possible weights. Each reference order has total pair weight at most $nH_{n-1}$, where $H_m=\sum_{j=1}^m 1/j$. Thus

$$
D\le 45\varepsilon n^2+360\varepsilon n^2 H_{n-1}.
$$

Using $H_{n-1}\le 1+\log_2 n$ gives the stated upper limit.

## A family that loses a logarithm

Start with weight $2/3$ on uniformly rotated step-one ballots and $1/3$ on uniformly rotated step-$d$ ballots. A pair at clockwise separation $s$ has dissent fraction $s/n$ in the first group and $(n-2s)/n$ in the second. The mixture is exact.

For each $h=1,2,4,\ldots$ with $64h\le n$, replace weight $1/(3h)$ of the first group by the following ballot with its candidate labels shifted uniformly around the circle. Write the step-one ballot as $A\,M\,B$ where the two end blocks each have $h$ names. Use $B\,M\,A$ instead, keeping each block's internal order. The weights fit since $\sum_h 1/h<2$ and can be realized by finite numbers of voters.

At separation $s\le d$ the number of dissents among the $n$ shifts increases by

$$
b_h(s)=\min(s,\max(0,2h-s)).
$$

Indeed, the paths from $A$ to $M$ and from $M$ to $B$ each add $\min(s,h)$ dissents. Across the original end cut, $\min(s,2h)$ paths now agree, those having at least one endpoint in an end block. This gives the formula. If $h_0$ is the largest power of two at most $s$, then only $h_0$ and larger scales can contribute. The first contributes at most $2-s/h_0$ to $\sum_h b_h(s)/h$, and the larger terms contribute at most $s/h_0$. Thus $\varepsilon\le2/(3n)$.

Each swapped ballot costs at least $h(n-2h)$ pairs to repair. On a step-one reading beginning inside $M$, each middle name disagrees with an entire end block. Beginning in an end block also reverses at least one whole block against $M$. On a step-$d$ reading, take $d$ consecutive names in $M$. Their ranks decrease by two modulo $n$ and wrap at most once. Two decreasing runs on $d$ names give at least $d^2/4-d/2$ inversions, more than $h(n-2h)$ here.

Every scale therefore contributes at least $(n-2h)/3$ to $D$. There are $\lfloor\log_2 n\rfloor-O(1)$ scales and $\sum h=O(n)$. Dividing by $n^2\varepsilon$ gives the stated lower limit of one half.

## Formal statement and related work

[Lean](../Ballots/Dissent.lean) checks the three-ballot construction and the triangle count. For $m$ voters it allows an integer budget $K>0$ in units of $1/(3m)$. Taking the smallest positive budget gives the exact shortfall when it is positive. Perfect profiles contribute zero distance. The limit statement uses upper and lower approximations to the supremum. The two asymptotic bounds are written arguments.

József Mala's [Supermajority Voting Paradoxes](https://www.accessecon.com/pubs/SCW2008/GeneralPDFSCW2008/SCW2008-08-00084S.pdf) studies which directed comparisons can be realized at a given threshold. Here the comparison pattern is fixed and the question is how much choice remains in the individual rankings near the threshold.

This AI-assisted proposal and its arguments have not undergone independent mathematical review. Novelty and open status remain unverified.

[Back to the collection](../README.md)
