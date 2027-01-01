# Spacing the rests

**EE-282 · Products of nonnegative matrices**

> **Call a length-n word h with entries 0,…,4 legal if its sum is 2n and i ↦ i+hᵢ modulo n permutes the beats 0,…,n−1. For 2 ≤ k and n ≥ 4k, fix k positions where h must be zero and require positive entries elsewhere. Is the number of legal words always maximized by the positions 0,4,8,…,4(k−1)?**

## Ten beats, two rests

Hold one rest at zero. As the second moves from one to five, the counts are $24,31,46,55,47$. Moving it all the way across the circle gives up eight possible routines. The question predicts that with several rests one should keep every gap except possibly one equal to four.

## Six states

Record the two future landing offsets before a beat, in order $01,02,03,12,13,23$. For instance from $02$ a throw of one, three or four leads to $01,12,13$ respectively. From $13$ one must rest and advance to $02$. A word with average throw two has two outstanding landings at each beat, because tracking any positive throw of height $h$ contributes $h$ occupied beats per period. A legal periodic word determines its initial state by looking back four beats.

If $R$ is the rest transition and $T$ the positive transition, a gap of length $d$ contributes $RT^{d-1}$. Take the trace of the product to close the walk. A beat is distinguished throughout. Two rotations count separately whenever they are different words.

## Further reading

[Counting prime juggling patterns](https://arxiv.org/abs/1508.05296) describes juggling patterns as closed walks through states recording future landings.

[Lean statements and supporting proofs](../Juggling/Rests.lean) · [Reproduce the experiments](../experiments/juggling.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
