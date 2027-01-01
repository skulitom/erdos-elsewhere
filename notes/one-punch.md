# One punch

**EE-065 · Combinatorics of folds**

> **A strip consists of n unit panels. Fold any positive number of columns from either end over the next equally many, moving all layers together. After any number of folds, including zero, punch through all layers of one column. Let P(n) count the different subsets of panels that can be pierced. Is P(n) < (3/2)^n for all sufficiently large n?**

## Read a fold backward

Write 1 for a hole and 0 for an untouched panel, keeping the two ends labeled. Begin with a word containing exactly one 1. To undo a left fold of length $a$, prepend a reversed copy of the first $a$ letters. The right rule appends a reversed suffix. This enumerates precisely the possible patterns, since every unfolding has a legal inverse fold.

## A short list of forbidden runs

Every internal zero run has even length. Every internal one run has length one or an even length. Indeed the only new run that can become internal at the join is a reflected copy of the old end run joined to itself. Runs cut short by copying are on the exterior. This induction starts with a single 1.

Weight a word of length $k$ by $z^k$. One internal zero run and one internal one run together have generating function

$$ \frac{z^2}{1-z^2}\left(z+\frac{z^2}{1-z^2}\right). $$

At $z=1/1.55$ this is below one. Summing a geometric series over paired runs, with finite factors for a possible unmatched run and the two end runs, bounds $P(n)$ by a constant times $1.55^n$. But `010000110010` passes these run tests and cannot be punched. It has no even palindromic prefix or suffix that could be the first fold.

## A source of many different patterns

Begin with `010`. A word beginning with `010` can acquire a new initial hole at a distance of three by copying the first three letters backward. To get a gap of five, first copy the initial zero, then mirror the first four letters. In both cases the new word still begins `010`. Choose gaps $(3,5)$ or $(5,3)$ in each of $m$ rounds. Reading the consecutive gaps recovers the choices. This gives $P(8m+3)\ge2^m$.

For every $n$ from 2 through 26 the count exceeds the proposed threshold. The question is about the eventual inequality. Lean lists all inverse constructions with enough steps to reach any starting width, removes duplicate patterns and checks the two gap operations.

## Further reading

[Folding and Punching Paper](https://www.jstage.jst.go.jp/article/ipsjjip/25/0/25_590/_article) studies creating hole patterns with folds and one punch. The all-layer end folds here are restricted to unit seams.

[Lean statements and supporting proofs](../Folds/Punch.lean) · [Reproduce the experiments](../experiments/folds.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
