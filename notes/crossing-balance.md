# A vote across every chord

**EE-039 · Discrepancy theory**

> **Draw n straight chords with 2n distinct endpoints on a circle and forbid three chords crossing pairwise. Can one color the chords red and blue so that, for every chord, the number of red chords crossing it and the number of blue chords crossing it differ by at most two?**

## Why two is necessary

Write `A E B A C B D C E D` around a circle and join equal letters. The crossing graph is a five-cycle. Error at most one would force the two neighbors of every vertex to have opposite colors. Walking in steps of two around a five-cycle now forces an odd alternation.

## Why eight suffices

For a single noncrossing family, the regions of the disk form a tree when regions sharing a chord are made adjacent. Start with one region. Each new chord splits one region into two joined by an edge, preserving the tree property.

Root this tree and color each chord by the parity of the depth of the child region. Any straight segment crossing the family follows a simple path in the tree, because it cannot cross the same chord twice. Split its path at its point closest to the root. On each part the colors alternate. Hence the whole path has discrepancy at most two.

The five-color theorem for triangle-free circle graphs partitions the chords into at most five noncrossing families. Apply the construction to each family independently. A chord gets no votes from its own family, and at most two units of imbalance from each of the other four.

## What remains

Coordinating the choices of signs across different trees is the difficulty. Even reversing every sign in a given tree leaves the path bound intact, but may improve some votes at the expense of others.

Lean checks the five-cycle and rules out every coloring with error one on it. The experiment enumerates the diagrams through seven chords and tests signs up to global reversal.

## Further reading

[Every circle graph of girth at least 5 is 3-colourable](https://www.sciencedirect.com/science/article/pii/S0012365X98001927) recalls Kostochka’s five-color bound for triangle-free circle graphs. The three-color conclusion of the title needs an extra hypothesis.

[A triangle-free circle graph with chromatic number 5](https://www.sciencedirect.com/science/article/pii/0012365X95003492) shows why an argument based only on a proper coloring can require five classes.

[Lean statements and supporting proofs](../Chords/Balance.lean) · [Reproduce the experiments](../experiments/chords.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
