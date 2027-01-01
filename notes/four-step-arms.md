# Search a star

**EE-176 · Pursuit on trees**

> **Join a paths of four edges at a common endpoint, with a ≥ 2. Two perches can be lit each night and an unseen firefly must move one edge after each flash. Is the shortest guaranteed search always 2a + 2 floor((a+1)/3) nights?**

## What four steps buy

The center is 0. On arm $i$ for $0\le i<a$, number the perches $4i+1,\ldots,4i+4$ outwards. The starting point and every move are unknown. Fix all illuminated pairs before the search begins. A single sighting wins.

In each arm consider two disjoint edges, connecting the first and second perches and the third and fourth. For each edge there are two walks that go back and forth forever, one from either endpoint. At every night these $4a$ walks occupy distinct perches. A pair of lights can catch at most two of them.

Keeping one light on the center and sweeping each four-vertex arm separately with the other takes $4a$ nights. Indeed, on a single arm visit the second, third, third and second perches in that order. This leaves a sizable interval between the two bounds.

## Sharing the center

For three arms the pairs below suffice, in order.

$$
(0,2), (3,7), (0,6), (9,11), (1,3), (0,6), (7,9), (10,12).
$$

The experiment stores four bits per arm for the possible positions after a move. Sorting these arm patterns loses no information about the minimum time. A permutation of arms carries any continuation to an equally long continuation. For two through eight arms the times found are $6,8,10,14,16,18,22$.

## Further reading

[How to Hunt an Invisible Rabbit on a Graph](https://arxiv.org/abs/1502.05614) studies a moving target that must travel along an edge after each unsuccessful round.

[Lean statements and supporting proofs](../Fireflies/Fork.lean) · [Reproduce the experiments](../experiments/fireflies.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
