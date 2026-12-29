# Nobody got a place right

**EE-015 · Rank aggregation**

Three judges rank eight contestants. Read each row from best to worst.

~~~text
judge 1     B A D C F E H G
judge 2     C D A B G H E F
judge 3     E F G H A B C D
majority    A B C D E F G H
~~~

Every pairwise majority agrees with the last row. Yet no judge put even one contestant in the position given by that row.

Fix a reference order on an even number $n\ge4$ of contestants. Let $F_b(n)$ be the largest number of judges such that

- each judge submits a complete strict ranking with **no** contestant in the reference position, and
- for each pair, at most $b$ judges rank the two in the opposite order.

Different judges may submit identical rankings. With more than $2b$ judges, every pairwise majority gives the reference order automatically.

Allow one dissenter per pair and the number of judges grows logarithmically. Allow two and it jumps to $n$. What happens with three?

> **Is $F_3(n)-n$ at most a constant times $\log_2 n$? More sharply, is $F_3(n)=n+\lfloor\log_2 n\rfloor$ for all even $n\ge4$?**

Combining the two smaller panels and using a short chain of comparisons gives

$$
n+\lfloor\log_2 n\rfloor\le F_3(n)\le 3n/2.
$$

## One dissenter and eight patterns

Number the contestants $0,\ldots,n-1$ in the reference order. Write $p(i)$ for the position of contestant $i$ on a judge's ballot, starting at position zero.

Here is a somewhat stronger result. With $r$ judges and at most one dissenter on each pair, suppose $|p(i)-i|\ge d$ for every rank on every ballot, with $d\ge1$. Then

$$
n\ge d\,2^r.
$$

For each pair $i<j$ reversed by some judge, draw an edge of that judge's color. All other pairs remain blank. Orient the edges of each color either all forward or all backward in the reference order, making an independent choice for each judge.

**No choice makes a directed cycle.** On a shortest such cycle take the largest index $j$ and its two neighbors $i,k$, with $i\to j\to k$. The two edges have different colors because they point in opposite directions relative to the reference order.

- If $i<k$, the judge reversing $i,j$ must also reverse $i,k$ or $k,j$. Another judge already owns $k,j$, so the first judge reverses $i,k$, giving $i\to k$.
- If $k<i$, the judge reversing $k,j$ must also reverse $k,i$ or $i,j$. Again only the first option is available, giving $i\to k$.

This shortcut contradicts minimality, including in a triangle where it would oppose the existing edge.

List the vertices with every arrow pointing to a later vertex. The last $d$ vertices each have fewer than $d$ outgoing edges. For a forward color these edges count later contestants placed ahead of the vertex. If the judge had moved it down by at least $d$ places, there would be at least $d$ such edges. So the judge moved it up. For a backward color the same argument forces a move down.

Thus each of the $2^r$ choices of directions forces its own pattern of up and down moves on at least $d$ contestants. The patterns are disjoint. For three judges even a one-place miss everywhere needs eight contestants.

To achieve equality, split the reference order into $2^r$ consecutive blocks of size $d$. On ballot $j$, exchange the two halves of every group of $2^j$ blocks, for $j=1,\ldots,r$. Two different blocks exchange relative order only at the first level where they share a group. Everyone moves by at least a block. Extra contestants can be added to the last block, keeping its internal order on every ballot. In particular $F_1(n)=\lfloor\log_2 n\rfloor$.

## Two dissenters and a short chain

For each $k=0,\ldots,n-2$, put $k+1$ first and $k$ last, leaving the other names in their original relative order. Everyone moves. For $i<j$, this judge reverses the pair exactly when $k=i$ or $k=j-1$. Nonadjacent pairs are therefore reversed twice and adjacent ones just once.

Add a last judge who swaps the adjacent pairs $(0,1),(2,3),\ldots,(n-2,n-1)$. We have $n$ judges with at most two reversals per pair.

For an upper bound at any allowance $b$, inspect just the consecutive comparisons in

$$
0,\ 1,\ 3,\ 5,\ \ldots,\ n-1.
$$

Each judge must reverse at least one. Otherwise contestant 0, who cannot be first, has position at least 1. At each successive index $i$, the position must be at least $i+1$. Indeed the index rises by at most two, the position rises by at least one, and equality with $i$ is forbidden. This is impossible at the last index.

The chain has $n/2$ comparisons, each reversed by at most $b$ judges. Hence $F_b(n)\le bn/2$. This proves $F_2(n)=n$. Stacking the panels for one and two dissenters gives the proposed value for three as a lower bound.

## How the small cases were checked

| Contestants | 4 | 6 | 8 |
| --- | --- | --- | --- |
| Maximum judges with three dissenters allowed | 6 | 8 | 11 |

At six and eight contestants the chain bound is just one above the construction. For equality **every** chain from 0 to $n-1$ with one step of length one and all other steps of length two must be saturated. Every ballot must reverse exactly one comparison per chain, and every comparison used by a chain must have exactly three dissenters.

[The finite search](../ballots_checks.py) discards ballots that fail the first test. It can also discard any surviving ballot whose reversed pairs strictly contain those of another survivor. Replacing it by the latter preserves the one reversal on each chain and cannot increase the load on any pair. The search fills the required comparisons one by one, allowing repeated ballots. Neither six nor eight contestants permit saturation.

[Lean](../Ballots/Ranks.lean) checks the chain bound, the full two-dissenter construction, combining panels and the power-of-two lower bound with three dissenters. The colored-edge argument for one dissenter is written above.

## Related work

Dewji and coauthors study [decompositions of inversion sets](https://arxiv.org/abs/1110.5880). Here the rankings must all be derangements, meaning permutations without fixed points, and each pair can be used up to three times. The question is whether that third use can buy substantially more than a separate one-dissenter panel.

This AI-assisted proposal and its arguments have not undergone independent mathematical review. Novelty and open status remain unverified.

[Back to the collection](../README.md)
