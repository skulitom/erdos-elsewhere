# How deep is a probability?

**EE-129 · Boolean circuits**

> **For any odd m between 0 and 2^n, can the probability m/2^n be realized using exactly n independent fair switches, each used once, with binary series and parallel gates and depth at most 2⌈log₂ n⌉? A single switch has depth zero.**

## The last gate

Write $p$ for the common closing probability. A leaf passes with probability $p$. If disjoint child circuits pass with probabilities $a,b$, series gives $ab$ and parallel gives $1-(1-a)(1-b)$. Every appearance of a leaf represents a fresh independent switch.

At $p=1/2$ every network on $n$ switches gives an odd numerator over $2^n$. The assertion follows by induction since series multiplies odd numerators, and the complement of a parallel output does the same with complementary numerators. Conversely, adjoining a fair switch sends $x$ to $x/2$ or $(1+x)/2$, giving all the targets by induction.

## A table of minimum heights

For each possible split $i+(n-i)$, combine all numerator pairs from the two shorter tables. A pair $(a,b)$ offers $ab$ and $2^n-ab$ at height one plus the larger child height. The second option uses duality, swapping every gate type in a child to complement its probability without changing depth.

| Switches | 4 | 6 | 8 | 10 | 12 | 14 | 16 | 18 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Worst minimum | 3 | 4 | 5 | 6 | 6 | 7 | 7 | 8 |

Lean writes the height condition for every integer $d$ with $n\le 2^d$. It proves the leaf count bound, and the two identities for adjoining a switch.

## Further reading

[The Synthesis and Analysis of Stochastic Switching Circuits](https://arxiv.org/abs/1209.0715) studies how to realize prescribed probabilities with independent switches.

[Lean statements and supporting proofs](../Gates/Depth.lean) · [Reproduce the experiments](../experiments/gates.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
