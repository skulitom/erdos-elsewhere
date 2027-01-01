# A champion changes shape

**EE-160 · Young tableaux**

> **Call an n-square Young diagram a champion if it minimizes the product of its hook lengths. For every k does some n force the removal of at least k old squares in passing from any champion at n to any champion at n+1?**

## When yesterday's best gets in the way

A standard Young tableau fills the squares with $1,\ldots,n$ in increasing order along each row and down each column. The hook length formula counts these fillings as $n!/\prod h$, where each hook consists of its square, its arm to the right and its leg below. A champion therefore permits the most fillings at its size.

Keep the upper left corner fixed. To compare $s$ with $t$, count the squares of $s$ missing from $t$, or equivalently sum $\max(s_i-t_i,0)$ over rows, padding with zeros. A champion may be chosen afresh at each step.

## The first jump

Up to transposition the unique champion at size 14 is $(6,4,2,1,1)$. One can extend rows 1, 2, 3 or 4 in one-based notation, or add a new bottom row. The best extension has product $5\,376\,000$. The 15-square staircase $(5,4,3,2,1)$ has product $4\,465\,125$ and is the unique champion there. It gives up the top right square and adds two lower down. Since the staircase is symmetric, transposing the old shape does not help.

The program keeps every minimizer, including transposes, and reports the minimum loss over the Cartesian product of two successive lists. A large jump by one chosen representative would say little about the question.

## Further reading

[Numerical experiments on asymptotic representation theory](https://arxiv.org/abs/1004.1869) studies extremal dimensions and Young diagrams.

[Lean statements and supporting proofs](../Hooks/Champions.lean) · [Reproduce the experiments](../experiments/hooks.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
