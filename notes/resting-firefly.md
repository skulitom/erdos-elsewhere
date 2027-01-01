# A chance to rest

**EE-173 · Invisible pursuit**

> **A firefly walks on n ≥ 4 perches in a line, moving to a neighbor after each nightly flash except for at most r rests. Among plans lighting one perch a night for at most (r+2)(n−2) nights, are the winning plans exactly r+2 sweeps of the interior, with directions forced to alternate only for even n?**

## The two parities

Number the perches $0,\ldots,n-1$ in a line. The firefly chooses its starting perch. Each night we light one perch, then the firefly moves to a neighbor. A rest lets it stay instead. We announce the entire sequence first. Success means every legal walk is lit at least once.

Write a sweep as $1,2,\ldots,n-2$ or its reverse. During a forward sweep, if the firefly moves every night and starts on a perch of the same parity as 1, its signed distance from the illuminated perch begins nonnegative, changes by zero or minus two, and ends nonpositive by parity. It must be lit. The reverse argument uses the parity of $n-2$.

For five perches with one rest, try 123 123 123. On six perches try 1234 4321 1234. The odd sweep length in the first example changes the initial parity being tested even when the direction stays fixed. With even length, reversing the sweep does that work.

## Counting plans

In each search state store the possible current positions for each allowance of rests used so far. Delete the lit position, then take all neighboring positions. A survivor can also stay if one more rest is available. Two prefixes that reach the same state for the first time at the same depth contribute their full counts to that state. Later arrivals cannot lie on a shortest plan.

## Further reading

[How to Hunt an Invisible Rabbit on a Graph](https://arxiv.org/abs/1502.05614) studies a moving target that must travel along an edge after each unsuccessful round.

[Lean statements and supporting proofs](../Fireflies/Rests.lean) · [Reproduce the experiments](../experiments/fireflies.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
