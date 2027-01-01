# The value of seeing the line

**EE-128 · Online algorithms**

> **Tickets cost one. Each customer pays with a single bill worth 1 to 5. The cashier sees only the current and earlier payments and returns exact change immediately. Is there a constant C such that, knowing the horizon N, the cashier can always serve every line of at most N customers that could be served from empty with foresight, given ⌈3N/44⌉ + C starting ones?**

## The fork

Use $5k$ ones, then $k$ threes, then $2k$ twos. From an empty start this leaves $k$ singles, $2k$ twos and $k$ threes. Now accept $k$ fives. There are two possible endings.

* **Another $k$ twos.** Give two twos for each five, keeping all the singles.
* **Another $2k$ threes.** Give a three and a single for each five, keeping all the twos.

Thus both complete words are feasible from an empty till, and the longer has $11k$ customers.

## What one decision must satisfy

Start instead with $r$ extra singles. Let $z$ count the unused threes after all the fives. Each three given as change for a five had to be accompanied by a single. At most $r+z$ singles remain. Finishing with twos requires $r+z\ge k$.

The fives cannot help in the second ending. Of the $4k+r$ in smaller bills left at the fork, the $3z$ in threes cannot be used either. The last $2k$ threes need $4k$ in change, so $3z\le r$. Together these inequalities force $4r\ge 3k$.

The experiment enumerates possible change choices at the fork. Lean phrases the upper question as a finite game. After seeing the next payment, one choice of change must work for all feasible continuations.

## Further reading

[Always Able to Give Change](https://beyondstep.keithmcnulty.org/ch09/ballot.html) presents a two-denomination version of the queue problem.

[Lean statements and supporting proofs](../Tickets/Advice.lean) · [Reproduce the experiments](../experiments/tickets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
