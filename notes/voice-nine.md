# Nine sites agree

**EE-402 · Nonlinear dynamics**

> **Start with one or two people at each integer opinion 0,…,n−1. Each round, everyone simultaneously takes the mean of all opinions within distance one of their own, counting people separately and including themselves. For any n and any number of rounds, must each single opinion be held by people from at most nine distinct starting sites?**

## A missing size

At each length, count how many starting sites can be represented in one final camp. The numbers from exact search need not increase with length.

| Length | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Most origins | 5 | 6 | 7 | 6 | 9 | 8 | 8 | 8 | 8 | 8 |

At nine sites, one person at each of the two sites nearest each end and two at each interior site suffice. The pattern is symmetric about four, so if it reaches agreement the meeting point must be four. It does so after thirteen rounds.

## Why intermediate meetings count

Once two people coincide, all their future averaging lists are identical. Therefore the number of distinct origins within their camp can only increase. Compare the question about [how many camps](voice-camps.md) remain. One statistic measures the size of a group and the other counts groups.

## Further reading

[A rigorous formulation of and partial results on Lorenz’s “consensus strikes back” phenomenon](https://arxiv.org/abs/2107.12906) investigates how changes to the initial population can restore consensus.

[Lean statements and supporting proofs](../Voices/Span.lean) · [Reproduce the experiments](../experiments/voices.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
