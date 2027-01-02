# How far apart can twins be?

**EE-491 · Combinatorics on words**

> **Two binary words agree at depth zero. At depth r+1 every position in either must have a same-letter match in the other with the two strict prefixes agreeing at depth r and likewise the two strict suffixes. For r ≥ 2 and n ≥ 2^(r+1)−2 is the largest Hamming distance between agreeing length-n words exactly n−2^(r+1)+4?**

## Exchange the entire middle

Use $k=2^r-2$ common zeros at the start. Fill the middle $h=n-2k$ positions by alternating bits, starting at zero in one word and one in the other. Finish with $k$ identical bits in both words, choosing zero for even $h$ and one for odd $h$.

At depth two and $h=4$ the pair is

```text
00 0101 00
00 1010 00
```

The construction gives distance $h$. Testing it only addresses attainability. To beat the proposed maximum a pair would have to agree on fewer than $2k$ sites in the entire word.

## Two notions of position

The observer compares ordered positions selected during the game. Hamming distance compares positions with equal numerical indices. A successful response may shift the chosen index, which is why a long alternating middle can behave very differently under the two tests.

## Further reading

[On Optimal Representatives of Finite Coloured Linear Orders](https://link.springer.com/article/10.1007/s11083-018-9458-3) studies equivalence classes for bounded-round games on coloured orders. Here comparisons are between words with explicit extra restrictions.

[Lean statements and supporting proofs](../Rounds/Runs.lean) · [Reproduce the experiments](../experiments/rounds.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
