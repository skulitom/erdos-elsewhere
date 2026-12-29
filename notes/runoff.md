# The last ballot

**EE-014 · Social choice**

Everyone ranks all $n$ candidates from favorite to least favorite. Count each ballot for its highest remaining name and remove the candidate with the fewest votes. Repeat until only one name remains. A tie for fewest votes invalidates the run. Ties higher up are fine.

Fix everyone's rankings except one. How many different winners can that last voter produce, counting only valid runs?

With $n\ge5$ candidates the answer is $n-2$, if we allow enough voters. The surprise is how much work the single ballot can do after its first choice loses.

Let $N(n)$ be the **smallest total number of voters**, including the last voter, for which at least $n-2$ winners are possible on the same fixed ballots.

> **Is there a constant $K$ such that $N(n)\le K n^2$ for every $n\ge5$? More sharply, does $4N(n)/n^2\to1$?**

## One ballot, three winners

Here are fourteen fixed ballots. Each row gives a number of copies and a list from first to last.

| Copies | Ranking |
| --- | --- |
| 1 | ABDCE |
| 1 | ADEBC |
| 1 | BACDE |
| 1 | BCEAD |
| 1 | CDEAB |
| 2 | CEDAB |
| 1 | DCEAB |
| 2 | DECAB |
| 4 | EABCD |

Add BDAEC as the last ballot. The successive counts are

| A | B | C | D | E | Out |
| --- | --- | --- | --- | --- | --- |
| 2 | 3 | 3 | 3 | 4 | A |
| – | 4 | 3 | 4 | 4 | C |
| – | 4 | – | 5 | 6 | B |
| – | – | – | 8 | 7 | E |

The winner is D. Changing that ballot to BEACD elects E. Choosing ACEBD instead elects C.

[The Python check](../ballots_checks.py) tries every possible last ballot on four fixed profiles. The larger examples came from integer optimization with prescribed elimination orders. The check uses just the ballots and the voting rule.

| Candidates | Total voters | Possible winners |
| --- | --- | --- |
| 5 | 15 | C, D, E |
| 6 | 19 | C, D, E, F |
| 7 | 25 | C, D, E, F, G |
| 8 | 29 | C, D, E, F, G, H |

These electorate sizes are upper bounds. The examples leave open whether smaller profiles would work.

## Why two names must miss out

Consider any remaining set. If two last ballots produce different eliminations A and B, then the fixed ballots give A and B equal scores at the bottom. The extra vote must save B in the first run and A in the second. A third name tied for last would make a unique loser impossible.

Once the extra ballot saves A, it stays with A until A loses or wins. All valid runs on this branch therefore agree until A leaves. If A can win, it is the **only** possible winner on that branch. The same holds for B.

First, with at least three names, it is impossible for every name to win. Either the first elimination is fixed, or the two branches would have to elect A and B respectively, leaving no way to elect a third name.

Now suppose $n\ge5$. A fixed first elimination leaves at most $n-2$ winners by the preceding observation on the remaining $n-1$ names. Otherwise there are two branches. If neither A nor B can win we are done. If A can win, the branch that saves A yields only A. To get $n-1$ winners we would need **every** name outside A and B to win in the other branch. That requires B to leave immediately after A, since the sequence through B's departure is fixed on this branch. We would then need all $n-2\ge3$ remaining names to be possible winners, which is impossible.

## Why the bound can be attained

We first describe a plan for the fixed ballots. At each remaining set we may prescribe either a single loser with a lead of at least two votes over it for every other candidate, or two names tied at the bottom. The last ballot can steer a tie by voting for the name it wants to save.

1. Start by tying A and B. If A leaves first, remove D and then B. If B leaves first, remove C and then A. This leaves one of C and D, called the **flag**, along with the same ordered list of $n-4$ other names. The last ballot is now free to choose again.
2. While the list contains at least three names, take its first two, X and Y. With flag C, designate X as the potential winner of this pair. With flag D, designate Y. Tie the pair for last. If the ballot saves the designated name, remove the rest of the list in order and finally the flag, electing the designated name. If it saves the other name, remove that name next. The last ballot is free again. Continue with the pair deleted.
3. If two names remain on the list, remove the second with flag C or the first with flag D. In all cases there is now a single name left on the list. Tie it with the flag. The ballot can elect either.

Every name outside A and B can win. A single ranking suffices for each desired path. Put the successive names to be saved in chronological order at the top, then append the unused names. The prescriptions for remaining sets are consistent. The flag distinguishes the two branches. After committing to a winner from a pair, that name stays while its partner is gone, so these sets cannot occur in a continuation that deleted both.

**Realizing the plan.** Begin with equally many copies of every ranking. The fixed counts are then tied on every remaining set. For a given set $S$ and two names in it, place all outsiders first in some order, followed by those two names, followed by the rest of $S$. Swapping the two names on one such ballot moves a vote between them on $S$. Any other affected set must be a proper subset of $S$, since an outsider would take priority and both swapped names must be present.

Process the prescribed sets in decreasing order of size. On a set of size $s$, relative to the original common score, give a single intended loser deviation $-2(s-1)$ and every other name $+2$. For a tied pair give each deviation $-2(s-2)$ and the others $+4$. These vectors sum to zero. Correct the current deviations by transferring one vote at a time as above. This never disturbs a set already processed.

We may compute these finitely many swaps as signed changes to ranking counts before choosing how many copies of each ranking to start with. Choosing enough copies then makes every count nonnegative. This proves finiteness of $N(n)$, but the uniform starting profile alone uses at least $n!$ voters.

## Why quadratic growth is the first target

The minimum vote count rises by at least one after each elimination. Every survivor already had strictly more than the eliminated candidate, and no surviving name can lose a vote. When $k$ names remain, all have at least $n-k$ votes and all but at most one have at least $n-k+1$. Thus even a single valid run requires

$$
N(n)\ge k(n-k+1)-1.
$$

Taking $k$ nearest to $(n+1)/2$ gives $N(n)\ge\lfloor(n+1)^2/4\rfloor-1$. Can we arrange the many different runs needed for $n-2$ winners at nearly this cost?

[Lean](../Ballots/Runoff.lean) checks that each ballot stays with a surviving choice, votes are conserved, the minimum increases, the electorate bound holds for every $k$, and a change of loser forces the tied pair and the two saving votes. The count of possible winners and the general construction above are written arguments. The second Lean question asks for an eventual upper bound of $(1+1/d)n^2/4$ for every positive integer $d$, which is equivalent to the proposed limit in view of the lower bound.

## Related work

Bartholdi and Orlin study the difficulty of finding a ballot to elect a specified candidate in [Single transferable vote resists strategic voting](https://www2.isye.gatech.edu/~jjb/papers/stv.pdf). Tomlinson, Ugander and Kleinberg study how many winners can occur and how many voters are needed when the length of all ballots varies in [Ballot Length in Instant Runoff Voting](https://arxiv.org/abs/2207.08958). Here the length stays fixed, and only one ranking varies.

This AI-assisted proposal and its arguments have not undergone independent mathematical review. Novelty and open status remain unverified.

[Back to the collection](../README.md)
