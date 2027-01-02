# No long runs to count

**EE-490 · Logic on words**

> **Two binary words agree at depth zero. At depth r+1 every position in either must have a same-letter match in the other with the two strict prefixes agreeing at depth r and likewise the two strict suffixes. Restrict to words with no three consecutive equal letters. For every r ≥ 3, is the first length admitting two distinct such words agreeing at depth r exactly 2^(r+2)−14?**

## Move a break in alternation

Take an alternating block $P$ of length $2^{r+1}-8$ starting with zero. Compare $P\,01\,P^{\rm rev}$ with $P\,10\,P^{\rm rev}$. At depth three this gives

```text
010101010110101010
010101011010101010
```

Neither word contains a run of length three. Changing the order of just two letters shifts the place where the alternation breaks. The algorithm in [EE-489](round-twins.md) lets us test this family well beyond the lengths where enumerating the whole language is comfortable.

## A lower-bound obstacle

The restriction forces both letters to occur in each interval of length three. An arbitrary matching strategy that waits for a long constant interval is therefore unavailable. The issue is whether switching among several short motifs can disguise a discrepancy earlier than the alternating construction.

## Further reading

[On Optimal Representatives of Finite Coloured Linear Orders](https://link.springer.com/article/10.1007/s11083-018-9458-3) studies equivalence classes for bounded-round games on coloured orders. Here comparisons are between words with explicit extra restrictions.

[Lean statements and supporting proofs](../Rounds/Short.lean) · [Reproduce the experiments](../experiments/rounds.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
