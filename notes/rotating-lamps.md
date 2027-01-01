# A rigid ring of lamps

**EE-175 · Pursuit on cycles**

> **On a cycle of 2m perches a firefly must move one edge after each flash. Choose k lamps, 2 ≤ k ≤ m, in a fixed pattern that can rotate by any amount each night. Does some fastest guaranteed search use lamps on consecutive perches or on every second perch in a single run?**

## One pattern for the entire search

The firefly chooses a starting point unseen. It is found if its perch lights up. After every unsuccessful flash it takes one step clockwise or counterclockwise. Choose a set $S$ of $k$ positions and a sequence of rotations $d_t$. On night $t$ illuminate $S+d_t$ modulo $2m$. The sequence is fixed before play.

The two proposed sets are $\{0,\ldots,k-1\}$ and $\{0,2,\ldots,2k-2\}$. The second can concentrate on one of the two parities. The first can make progress on both.

## Ten positions, four lamps

Independent lamps can use the groups 0246, 0279 and 3579. After the first flash and step the possible positions are $0,2,4,6,7,8,9$. After the second and the next step they lie in $3,5,7,9$. The last flash finds the firefly.

Those three groups are not all rotations of a common set. For a rigid plan use 0123, 3456, 6789 and 9012. To test optimality, the experiment searches every rotation of each candidate set and uses reflection only to identify equivalent starting designs.

## Further reading

[Further results on the Hunters and Rabbit game through monotonicity](https://arxiv.org/abs/2309.16533) examines constraints on search strategies. Here the shape of each night's illuminated set is fixed.

[Lean statements and supporting proofs](../Fireflies/Lamps.lean) · [Reproduce the experiments](../experiments/fireflies.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
