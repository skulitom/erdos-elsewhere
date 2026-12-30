# Two readers

**EE-025 · Twins in words**

Two readers share a line of A’s and B’s. Moving from left to right, give each letter to one reader or throw it away. Their copies must be identical at the end. At every point the longer copy may be at most $d$ letters ahead.

For instance, in `ABAB` one reader can take the first AB and the other the second AB if $d=2$. With $d=1$ they can keep only two letters.

Let $\delta_d$ be the limiting worst fraction thrown away. For each length take the word requiring the most deletions under optimal play. Divide by the length, then let the length grow.

> **Is $\delta_d=O(1/d)$? More sharply, does $d\,\delta_d$ tend to 1?**

## Why a limit exists

One can handle two successive blocks separately and concatenate the copies. The worst number of deletions is therefore subadditive in the length. Its ratio to length converges to its infimum.

Every three letters contain a pair. This gives $\delta_d\le1/3$ for $d\ge1$. Also $\delta_d\to0$. Without a lead constraint, Axenovich, Person and Puzynina proved that [two disjoint identical subsequences can cover all but a vanishing fraction of a binary word](https://arxiv.org/abs/1204.2180). Use that result separately in blocks of length $2d$. Neither copy in one block can have more than $d$ letters.

## A cost that persists for every lead

For $d\ge2$ we get $\delta_d\ge1/(d+1)$. Repeat a pair of runs, one A run and one B run. Give both length $d+1$ if $d$ is even. Use lengths $d,d+2$ if $d$ is odd. Thus every run has odd length.

Join corresponding letters in the two copies by arcs. At most $d$ arcs cross any boundary, since their number there equals the lead. No arc strictly encloses another. The earlier endpoints of successive pairs occur in increasing order, as do the later endpoints.

Call a run **closed** if it contains both ends of some arc, and **open** otherwise. No arc can span a closed run. Take a maximal block of $L$ open runs.

* Every retained letter in this block connects to another run of the same color. It must cross the boundary to an opposite-colored neighbor and span that neighbor, so the neighbor is open.
* Charge that endpoint to the boundary just crossed. An arc crosses at least two boundaries if it joins distinct runs, so its two endpoints never charge the same boundary. The $L-1$ internal boundaries can account for at most $d(L-1)$ endpoints.
* The block therefore loses at least $L+2$ letters. For even $d$ it contains $L(d+1)$ letters. For odd $d$ it contains at least $L(d+1)-1$, and $d\ge3$.

A closed run kept in full has an odd number of letters. At least one must connect outside, forcing an open neighbor. Each open block has enough extra losses to pay for both adjacent closed runs. This gives at least one deletion per run overall, as claimed.

## A 46-letter obstruction

[An exact finite calculation](../words_checks.py) gives the following limiting values. A period in the last column can be repeated arbitrarily often.

| Lead $d$ | States | Fraction kept $1-\delta_d$ | Repeating text |
| ---: | ---: | ---: | --- |
| 1 | 4 | $2/3$ | `AAB` |
| 2 | 12 | $2/3$ | `BBBAAA` |
| 3 | 92 | $3/4$ | `ABBBBBAA` |
| 4 | 1,194 | $18/23$ | `BBBAAAAABBBBBAAABBBBBAAAAABBBBBAAAAABBBAAAAABB` |
| 5 | 50,792 | $9/11$ | `AAAAABBBBBAAAAAAAAABBB` |

At lead four the run bound suggests throwing away one fifth. The fourth text forces ten deletions in every 46 letters on average. That is strictly worse. Increasing the lead by one changes the extremal pattern again.

## Reproducing the calculation

The leading reader has a **queue** of letters waiting to be copied. A new letter can be skipped, appended to the queue if there is room, or used to remove its first letter if it matches. A removal completes one pair.

1. For each queue $q$ keep the best number $t_q$ of completed pairs. Subtract the empty queue’s score from all entries after every letter. Record the increase $g$ in that empty score on the transition.
2. Discard $q$ if a proper subsequence $r$ of it has $t_r+|r|\ge t_q+|q|$. To simulate a completion from $q$, skip the future partners of the missing letters. The queue is never longer and the lost pairs are already paid for. Simultaneous discards work by transitivity.
3. Scores are nonpositive after normalization, since one can discard unmatched starts. The empty queue eliminates every nonempty $q$ with $t_q\le-|q|$. Thus only finitely many normalized states survive. Explore both letters at every reachable state.
4. For a proposed **pair** rate $a/b$, find an integer potential $h$ on these states satisfying $h(j)-h(i)\le b g-a$ on every transition from $i$ to $j$. The script verifies all inequalities. Summing them guarantees at least $an/b-O(1)$ pairs on every word of length $n$.
5. For equality, start with the empty queue and read the indicated period repeatedly. After at most two periods the normalized state repeats at each period boundary. The gain gives exactly the stated fraction when doubled.

## What is checked

[Lean](../Words/Queue.lean) proves that the queue accepts exactly the equal bounded-lead subsequences (`two_readers`). It also checks concatenation, monotonicity in the lead, the guarantee from triples and an arithmetic step of the run bound. The Python program checks the finite-state calculation. It also compares its scores with a direct search over reader assignments on every binary word of length at most seven for leads one through five. The research targets are `reciprocal` and `leading`.

This AI-assisted proposal and its arguments have not undergone independent mathematical review. Novelty and open status remain unverified.

[Back to the collection](../README.md)
