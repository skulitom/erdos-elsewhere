# The shortest indistinguishable pair

**EE-489 · Finite model theory**

> **Two binary words agree at depth zero. At depth r+1 every position in either must have a same-letter match in the other with the two strict prefixes agreeing at depth r and likewise the two strict suffixes. For every r ≥ 3, is the shortest common length of two distinct depth-r agreeing words 2^(r+1)−2, with the only shortest pair up to swapping and exchanging letters obtained by moving a lone 1 between the two middle sites?**

## A game of pointing

In each round the challenger points at a position in either word. The responder chooses a matching position in the other. All matched letters, equalities and relative orders must agree. After the first move the two remaining intervals can be played separately. This gives the recursion in the question, the usual bounded-round game on a coloured linear order.

## A single moving letter

```text
00000001000000
00000010000000
```

These words give the first collision at depth three. Complement both to get the other unordered pair. At depth two there are also examples with many changes of letter, such as `010101` and `011001`.

The experiment recursively records the **set** of triples consisting of left type, letter and right type. Repeated occurrences do not count twice. This makes an exhaustive comparison possible without playing every pair of words against each other.

## Further reading

[On Optimal Representatives of Finite Coloured Linear Orders](https://link.springer.com/article/10.1007/s11083-018-9458-3) studies equivalence classes for bounded-round games on coloured orders. Here comparisons are between words with explicit extra restrictions.

[Lean statements and supporting proofs](../Rounds/Twins.lean) · [Reproduce the experiments](../experiments/rounds.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
