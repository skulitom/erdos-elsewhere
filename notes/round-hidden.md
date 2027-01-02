# One frame for every word

**EE-492 · Finite semigroups and logic**

> **Two binary words agree at depth zero. At depth r+1 every position in either must have a same-letter match in the other with the two strict prefixes agreeing at depth r and likewise the two strict suffixes. Is there a binary word G of length at most 100,000,000 such that G U reverse(G) agrees at depth four with G reverse(G) for every finite binary word U?**

## A frame at depth three

Use this word $g$ of length 31.

```text
0101011100010011011111010100000
```

Write $H=g\,g^{\rm rev}$. Call a word rich if it splits into three consecutive parts each containing both letters. For a rich word its depth-two type is determined by the first two and last two letters. Indeed the positions having both letters on each side realize both middle letters. Before the first change only the initial letter can recur, and the first change itself has just one letter to its left as a set. These possibilities are determined by the first two letters, with the same description at the other end.

The first six letters of $g$ are three copies of 01. In $g\,U\,g^{\rm rev}$, positions beyond the first six and before the last six have rich sides. Their depth-three records therefore depend only on the five-letter window centered there, with fixed outer ends. The part of $g$ after its first four letters contains every five-letter word up to reversal, as the script checks. Thus all these records occur already on the two sides, independently of $U$. The six positions at each end also have unchanged records, since the long opposite side is rich. This proves the frame property, in particular $H\,U\,H\sim_3 H$.

## The next level

Agreement is preserved by concatenating matching words, by playing in the two parts separately. It is also preserved under reversal. Starting at the depth-three type of $H$, append either letter repeatedly. The script records **4,320** reachable types. It updates a record by appending to each right subword type and adding one new record for the last position. Retaining sets rather than sequences is essential.

For any putative depth-four frame $G$, positions inside the insert $H\,u\,b\,v^{\rm rev}H$ can realize every triple of a left state, a bit $b$ and a reversed right state. Distinct states stay distinct after the fixed extra prefix $G$. Indeed if $G H u\sim_3 G H u'$, prepending $H$ and using $H G H\sim_3 H$ gives $H u\sim_3 H u'$. The right-hand argument is its reflection.

All those triples must occur in $G\,G^{\rm rev}$. Positions come in mirror pairs. Up to reflection the requirements are two bits times unordered pairs of states with repetition, so $|G|\ge 4320\cdot4321$.

## A construction with room to improve

For each state $s$ the script finds a word $w_s$ sending **all** 4,320 states to $s$. It tests short words on every state and extends successful ones by breadth-first search. Their lengths sum to 80,328. Make a frame starting and ending in $H$, with a block $w_s\,b\,w_t^{\rm rev}$ inside for each $s\le t$ and each bit.

In the framed word every position outside the two extreme copies of $H$ has its left and reversed right types in the reachable set. All possible triples already occur at block centers or their reflections, whatever the insert. Positions in the extreme copies are unaffected because the insert lies between two additional copies of $H$. The frame length is

$$124+4320\cdot4321+2\cdot4321\cdot80328=712861420.$$

The question asks whether overlapping the requirements can save most of that length. No giant word needs to be stored for these bounds.

## Further reading

[On Optimal Representatives of Finite Coloured Linear Orders](https://link.springer.com/article/10.1007/s11083-018-9458-3) studies equivalence classes for bounded-round games on coloured orders. Here comparisons are between words with explicit extra restrictions.

[Lean statements and supporting proofs](../Rounds/Hidden.lean) · [Reproduce the experiments](../experiments/rounds.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
