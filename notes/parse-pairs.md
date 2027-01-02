# Two trees tell the same story

**EE-547 · Enumerative combinatorics**

> **Let C(n) count ordered pairs of ordered full binary trees with n leaves each, allowing the same tree twice. Require corresponding leaves, read from left to right, to have the same depth parity in both trees. Is C(n+1)² strictly smaller than C(n)C(n+2) for every n ≥ 1?**

## Count by the shared word

If $P(w)$ counts trees with parity word $w$, then $C(n)=\sum_{|w|=n}P(w)^2$. Summing $P(w)$ instead recovers the Catalan number for $n$ leaves. The experiment checks that identity as it builds the table.

The pair counts begin $1,1,2,5,22,98,484,2595$. In particular $5\cdot98-22^2=6$. The jump from 5 to 22 leaves little room for a further increase in the ratio, yet it happens.

## An obstruction to a familiar proof

If $C(n)$ were the $(n-1)$st moment of a positive measure on $[0,\infty)$, then the integral of $x$ times the square of any quadratic would be nonnegative. Its quadratic form would have matrix

$$\begin{pmatrix}1&2&5\\2&5&22\\5&22&98\end{pmatrix}.$$

The determinant is $-71$. This rules out that representation. A direct injection comparing **two pairs** of trees could still prove the neighboring inequalities.

## Further reading

[The Nonassociativity of the Double Minus Operation](https://cs.uwaterloo.ca/journals/JIS/VOL20/Huang/huang3.pdf) counts distinct outputs. Here a class contributes the square of its size.

[Toward a language theoretic proof of the four color theorem](https://arxiv.org/abs/1006.1324) studies pairs of trees parsing common words under a different grammar.

[Lean statements and supporting proofs](../Parses/Moments.lean) · [Reproduce the experiments](../experiments/parses.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
