# Half of each color

**EE-097 · Fair division and folding**

> **A nonempty strip of unit panels uses at most three colors, each occurring an even number of times. A fold turns any positive number of columns at either end over the next equally many, moving all layers together. After any number of folds, can a single punch through one column pierce exactly half the panels of each color?**

[EE-006](ribbon.md) divides a ribbon at a few seams. [EE-065](one-punch.md) asks how many patterns folding can produce. Here we can choose the pattern to suit a particular ribbon.

## Two folds

For `AABBCC` fold the left two columns over the next two, then do that again. Punch the left column. In reverse, with 1 for a pierced panel, the successive patterns are

$$ 10\ \longrightarrow\ 0110\ \longrightarrow\ 100110. $$

Each reverse move adds a mirrored prefix or suffix to the same end. Starting with exactly one hole and allowing all such moves gives every possible pattern. A forward fold reduces width by at least one, so a depth bound equal to the original width suffices in the Lean definition.

## Why stop at three colors?

Try `AABCBDDC`. Write a bar over a bit to flip it. A fair pattern would have the form

$$ a\,\bar a\,b\,c\,\bar b\,d\,\bar d\,\bar c. $$

An internal run of zeros must have even length. An internal run of ones has length one or even length. To see this, start with a single hole. At a mirror join the old end run doubles if the copy extends past that run. A shorter copy merely lengthens the exterior run. The other runs are copied intact or truncated at the new outer end.

Of the sixteen choices of $a,b,c,d$, only `01110010` and `10011100` pass the zero test. Both have an internal run of three ones. Four colors are already too many.

## A case in every size divisible by four

For two colors slide a window of half the length from left to right. The red count starts and ends on opposite sides of half the total red count, allowing equality. Its step size is at most one, so some window bisects both colors.

If the window has even length $2k$, it can always be punched. For an interior window start with `10` and copy the initial 1 until there are $k$ ones. Mirror the entire word to obtain $0\,1^{2k}\,0$. Duplicate exterior zeros as needed. A window touching an end only needs the initial duplication of a one and padding at the opposite end.

In the finite test, relabel colors by increasing multiplicity, allowing zero counts. For each placement of the two smaller colors we search the attainable patterns of weight exactly half the length. Getting those two colors right forces the third. This passes for every even length through 18. At length 18 the search tests 32,962,066 placements against a list of 558 half-weight patterns, with some redundant placements when color counts tie.

## Further reading

[Folding and Punching Paper](https://www.jstage.jst.go.jp/article/ipsjjip/25/0/25_590/_article) studies the patterns produced by folds and a punch. The colors here specify how many holes a pattern must have in each class.

[Lean statements and supporting proofs](../Reunion/Ribbon.lean) · [Reproduce the experiments](../experiments/reunion.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
