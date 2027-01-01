# First or first on average?

**EE-062 · Rank probabilities**

> **Choose uniformly from the linear extensions of an n-element partial order, with n ≥ 1. Let x be any item of smallest expected rank, counting from one. Is its probability of appearing first at least (1/2 + 1/(4√n)) times the largest first-place probability of any item?**

## The easy half

Both $x$ and a most likely first item $y$ must be minimal. Let $p_z$ be the chance that $z$ is first and $R_z$ its rank.

Delete $x$ from a random ranking and condition on the remaining order. All $L$ allowed insertion slots are equally likely, and they are the first $L$ slots. Hence $p_x=\mathbb E(1/L)$ and $\mathbb E R_x=(1+\mathbb E L)/2$. Convexity gives $p_x\ge 1/(2\mathbb E R_x-1)$.

By Stanley's rank log-concavity theorem, the masses of $R_y$ are log-concave with consecutive support. Thus the conditional chance of stopping at position $j$ given survival to $j$ is nondecreasing. Indeed its reciprocal is a sum of products of successive mass ratios, each nonincreasing with $j$. Survival for $j$ steps has probability at most $(1-p_y)^j$, giving $\mathbb E R_y\le 1/p_y$. Combining these facts gives $p_x/p_y\ge 1/(2-p_y)$.

## A family nearly attaining half

Take two unrelated components. The first has $a$ elements with $r$ incomparable minimal elements, each below all $a-r$ remaining elements, which are mutually incomparable. The second is a chain of $b$ elements. In a uniform shuffle of the two components, let $x$ be one of those $r$ minima and $y$ the first element of the second chain. The expected ranks are

$$ \frac{(a+b+1)(r+1)}{2(a+1)},\qquad \frac{a+b+1}{b+1}. $$

This follows by symmetry of the gaps between successive positions of either component. The first-place probabilities are $a/[r(a+b)]$ and $b/(a+b)$. At $(a,b,r)=(5,2,3)$ the means agree and the ratio is $5/6$. The 252 rankings have first-place counts 60 for each of the three minima and 72 for the other candidate.

For odd $t\ge3$ put $r=b=t$ and $a=(t+1)^2/2-1$. The means agree again and the ratio is $1/2+1/t-1/(2t^2)$. This rules out an improvement of larger order than $1/\sqrt n$ for all $n$.

## Verification

The Lean statement counts first places and sums ranks. It enforces a nonnegative difference before squaring to remove the square root. The script checks the bound on every compatible labeling through seven items and verifies the displayed tie.

## Further reading

[Log-concave poset inequalities](https://arxiv.org/abs/2110.10740) discusses the log-concavity results for ranks that enter the basic bound.

[Lean statements and supporting proofs](../Orders/First.lean) · [Reproduce the experiments](../experiments/orders.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
