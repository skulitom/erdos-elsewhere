# Where does the next sheet go?

**EE-411 · Variational problems**

> **Put m ≥ 2 internal sheets at 0 ≤ x₁ ≤ ⋯ ≤ xₘ ≤ 1 in quarter turns. Exactly two survive, chosen uniformly. For survivors x ≤ y the light is C(x)C(y−x)C(1−y) with C(t) = cos²(πt/2). Do any maximizing lists x for m sheets and y for m+1 sheets strictly interlace, yᵢ < xᵢ < yᵢ₊₁ for every i?**

## A moving set of preferred angles

For two sheets, equalizing the three turns gives the familiar optimum $1/3,2/3$. Adding a sheet at $1/2$ without moving the first two is tempting. The pair energy tells a different story. The outer sheets now participate both in the old pair and in a pair with the center. They move outward.

Here are numerical stationary candidates in quarter turns.

| Sheets | Angles | Mean light |
| --- | --- | --- |
| 3 | .30585, .50000, .69415 | .377008 |
| 4 | .29639, .42123, .57877, .70361 | .360926 |
| 5 | .29125, .38176, .50000, .61824, .70875 | .352450 |

## A possible obstruction

The energy is a sum over *index* pairs, so repeated angles still pay their diagonal interaction. Concentrating a positive fraction of the sheets at one angle would be a natural competitor. The proposed strict inequalities would force all optimal angles to be distinct. Neither symmetry nor uniqueness is assumed.

## Further reading

[Classical and Quantum Analysis of Light Transmission Through Polarizing Filters](https://arxiv.org/abs/2409.16520) discusses transmission through sequences of polarizers.

[Lean statements and supporting proofs](../Polarizers/Pair.lean) · [Reproduce the experiments](../experiments/polarizers.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
