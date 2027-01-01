# Delete a book and replay

**EE-136 · Reconstruction**

> **Repeat a list containing each of n books twice, returning every requested book to the front. Delete both copies of one book and record the resulting cyclic list of steady-state access positions. Given these n records as an unordered multiset, must the full cyclic position record be determined for all sufficiently large n? Rotations are identified and direction is retained.**

## Two reading lists

Compare `ABCDEFAGBHECDGFH` and `ABCDEFAGBHDECGFH`. The two full access records, with one choice of start, are

$$ 8877876878688686,\qquad 8868876878778686. $$

They are not rotations of each other. Delete letters from the first list in alphabetical order. In the second list use the deletion order A, F, D, E, C, B, H, G. Corresponding cards agree up to rotation. For example deleting A in either gives the same least rotation `57767676676767`. Two of the other cards coincide within each deck.

## Why access positions are enough for enumeration

Start a shelf with arbitrary distinct symbolic names. Following a rank record determines the book taken at every step and its move to the front. A real initial shelf differs only by a relabeling. Thus one representative per cyclic record suffices when computing decks.

The script generates lists up to renaming, canonicalizes by rotation, and compares the sorted decks. The extended run includes eight books. In Lean, the rank computed from the next gap of the reversed list gives the correct rank at the original request. Lean verifies both lists, their unequal full records, the deletion permutation and equality up to rotation on all eight cards.

## Further reading

[List Update with Delays or Time Windows](https://arxiv.org/abs/2304.06565) gives background on the list update problem and the cost of accessing an item by position.

[Lean statements and supporting proofs](../Shelves/Placement.lean) · [Reproduce the experiments](../experiments/shelves.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
