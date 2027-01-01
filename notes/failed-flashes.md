# A rest and a failed flash

**EE-174 · Fault-tolerant search**

> **On n ≥ 3 perches in a line, one perch is lit each night. The invisible firefly must move to a neighbor after each flash except for at most r rests. If up to s flashes can fail, is the shortest guaranteed search exactly (r+2s+2)(n−2) nights?**

## Two ways to lose sight of the traveler

Number the perches $0,\ldots,n-1$ in a line. The firefly chooses its starting perch. Each night we light one perch, then the firefly moves to a neighbor. A rest lets it stay instead. We announce the entire sequence first. Success means every legal walk is lit at least once.

Now a failed flash never detects the firefly. An adversary need only spend failures on nights when the planned light would have caught it. Thus a fixed schedule must hit every admissible walk at least $s+1$ times, counting the whole walk even after its first hit.

For five perches and one rest, 123 repeated three times is a winning schedule without failures. Duplicating this schedule handles one failure. But 123 repeated just **five** times works too. The experiment certifies the minimum by tracking two budgets at once.

## Why one coefficient is two

On three perches a plan that always lights the middle sees a visit at least every other night when there are no rests. Erasing a visit can buy two nights. A rest can add one night at an endpoint. This explains the proposed coefficients on the smallest path, but a longer path also allows the traveler to use a failure and a rest during the same sweep.

## Further reading

[How to Hunt an Invisible Rabbit on a Graph](https://arxiv.org/abs/1502.05614) studies a moving target that must travel along an edge after each unsuccessful round.

[Lean statements and supporting proofs](../Fireflies/Misses.lean) · [Reproduce the experiments](../experiments/fireflies.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
