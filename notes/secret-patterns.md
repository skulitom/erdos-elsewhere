# A hidden choice of patterns

**EE-298 · Game theory and coin races**

> **For m ≥ 2 pair each binary word of m zeros and m ones with its bitwise complement. Two players secretly choose pairs, then independently draw one word uniformly from their chosen pair. On one fair coin stream, the first word to occur wins, with a tie for identical words. Must every distribution on pairs guaranteeing at least as many wins as losses against each fixed opposing pair use at least a third of all pairs?**

## Two stages of randomness

Bring the overlap scores of [EE-285](rightward-reply.md) to the strategy question in [EE-295](choosing-the-same-move.md). Represent each pair by the word starting with zero. The payoff is the probability of winning minus the probability of losing. Complementing both targets leaves the game unchanged. Thus one can keep the first representative fixed and average over the second pair.

At four bits, choose the pair represented by $0011$. The two other representatives $0101$ and $0110$ get expected payoffs $-17/144$ and $-1/12$ respectively against this choice. At six bits a single pair no longer works. The five active representatives are

```text
011100   010110   010011   001101   001011
```

## How to certify necessity

The experiment provides proposed supports, then solves the tight equations with rational arithmetic. It checks strict positivity on the proposed support and strictly negative opposing payoffs outside it. Any secure alternative must be confined to this support since its payoff against the exhibited distribution is zero by skew symmetry and mutual security. All the supported rows must then tie against the alternative, by the same averaging argument. The nonsingular normalized system forces the weights.

## Further reading

[Penney’s Game Odds From No-Arbitrage](https://arxiv.org/abs/1904.09888) derives odds from overlapping prefixes and suffixes.

[The Distribution of Optimal Strategies in Symmetric Zero-sum Games](https://arxiv.org/abs/1611.06845) studies the distribution of the set of actions used in optimal play.

[Lean statements and supporting proofs](../Crossroads/Secret.lean) · [Reproduce the experiments](../experiments/crossroads.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
