# Does a square remember the cube?

**EE-230 · Powers of ideals**

> **In a two-variable monomial ideal, write the minimal generators as exponent pairs, starting on the y-axis and ending on the x-axis. Each step increases x by 1 or 2 and decreases y by 1 or 2. For any two such ideals I and J, even with different numbers of generators, does I² = J² imply I³ = J³?**

## Forgetting a corner

Use the digits $0,1,2,3$ for the four possible (rise in $x$, drop in $y$) pairs $(1,1),(1,2),(2,1),(2,2)$ in that order. To multiply, add exponent pairs and discard repetitions and every point dominated coordinatewise by a smaller one.

Both $0030$ and $0300$ describe generators in total degree five, omitting respectively the horizontal coordinates three and two. Each square fills the entire line of degree ten. In a second example, $32013$ has six generators and $3333$ has five. Both squares have exactly the even horizontal coordinates on the line of degree sixteen. The cubes also agree.

## The next odd power

Write $K$ for the common square. The test becomes $IK=JK$. Although both contain $K^2$, the thin layer between $K$ and $K^2$ could in principle record different missing products. A positive answer would give equality of all powers from the second onward by repeatedly multiplying by $K$. For the experiment, keep just one representative for each distinct square and compare its cube with that of every subsequent member of the same class.

## Further reading

[Minimal generating sets of large powers of bivariate monomial ideals](https://arxiv.org/abs/2503.21466) studies the eventual structure of these powers.

[Lean statements and supporting proofs](../Stairs/Cubes.lean) · [Reproduce the experiments](../experiments/stairs.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
