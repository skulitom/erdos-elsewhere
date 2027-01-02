# Any one more clue

**EE-583 · Permutation completion**

> **The learner knows the target is a permutation of 1,…,n avoiding one specified pattern. For 321 this forbids entries a,b,c in increasing positions with c < b < a, and for 231 it forbids c < a < b. Some positions of the target have been revealed. At least two permitted permutations agree with them, but revealing the true value at any one additional position would identify the target. For either pattern, must there be exactly two permitted completions?**

## A condition about one particular target

The teacher is holding 14523. Values four and two at positions two and four leave exactly one other 321-avoider, namely 34125. The two words differ everywhere else. The next true value resolves the ambiguity regardless of where it is revealed.

The premise says that every rival must differ from the **target** at every hidden position. Two rivals could still agree with each other somewhere. The question asks whether they can coexist at all.

## The distance can be large

At eight letters, showing 6 and 8 in positions one and three leaves 61823457 and 67812345 in the 321-avoiding class. They differ at all six other positions. The [next question](clues-hidden.md) asks how this changes for 231.

The experiment stores the set of ambiguous targets for each set of visible positions. Remove the targets still ambiguous after **some** single extra reveal, then count the completions of each surviving target directly.

## Further reading

[On the Complexity of Teaching](https://www.sciencedirect.com/science/article/pii/S0022000085710033) studies the smallest set of examples that distinguishes a target from other members of a known class.

[Lean statements and supporting proofs](../Clues/Last.lean) · [Reproduce the experiments](../experiments/clues.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
