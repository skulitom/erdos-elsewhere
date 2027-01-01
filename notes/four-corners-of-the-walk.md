# Four corners and a correction

**EE-226 · Partition identities**

> **Take all words with n copies each of E, W, N, S. Let cₙ(a) count those of signed area a, adding x on upward steps and subtracting x on downward steps. Let P(j) count ordered quadruples of partitions of total size j. For k ≥ 0 and n ≥ k+3, is cₙ(n²−n−k) = 4n [P(n+k)+8(n P(k)−∑_{j=0}^k P(j))]?**

## Start at a rectangle

The [area rule](area-on-a-grid.md) gives the word $E^nN^nW^nS^n$ area $n^2$. Rotating the starting point gives $4n$ words. Shuffling two runs at a corner loses one unit for each inverted step pair there. The inversion diagram is an integer partition inside a square.

The tempting count for loss $d$ is therefore $4nP(d)$, with four corners contributing the four partitions. For extensive shuffles, two neighboring corners can interact. This argument only suggests a model. It does not supply a decomposition of an arbitrary walk.

## The first correction

Write $B_n(k)=c_n(n^2-n-k)/(4n)-P(n+k)$. The first values of $P$ are $1,4,14,40,105,252,574$. In the proposed range the first three columns of $B$ look like this.

| n | k = 0 | k = 1 | k = 2 |
| ---: | ---: | ---: | ---: |
| 5 | 32 | 120 | 408 |
| 6 | 40 | 152 | 520 |
| 7 | 48 | 184 | 632 |
| 8 | 56 | 216 | 744 |

The slope in each column is eight times the corresponding partition number. The intercept appears to be minus eight times their running sum. At $n=4,k=2$ the formula predicts 296, while the exact value is 304. This is why the diagonal cutoff matters.

## Further reading

[Statistics of two-dimensional random walks, the cyclic sieving phenomenon and the Hofstadter model](https://arxiv.org/abs/1504.05989) studies the distribution at prescribed step counts.

[Lean statements and supporting proofs](../Footprints/Corners.lean) · [Reproduce the experiments](../experiments/footprints.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
