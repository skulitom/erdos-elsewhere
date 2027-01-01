# The price of a two-entry catalyst

**EE-329 · Majorization**

> **Take positive integers a,b,c,d with d+2 ≤ b, b+2 ≤ a ≤ 2b, a+4 ≤ c, a² ≤ bc and ad ≤ b². For every such choice can one find positive integers p,q with a/b ≤ p/q ≤ min(c/a,b/d,2) and p+q ≤ 2c+1−3√(c−1)?**

## Why this interval?

Set $X=(c-2,a+2,b-1,d+1)$ and $Y=(c,a-1,b+1,d)$. Write $X\preceq Y$ when all decreasing prefix sums of $X$ are at most those of $Y$, with equal totals. Here the second prefix fails by one. Tensoring with $(p,q)$ means listing all products, including repetitions.

For a list $V$ put $H_V(t)=\sum_i(V_i-t)_+$. Comparing these functions is equivalent to comparing the sorted prefix sums. Indeed the sum of the largest $k$ entries is $\min_t(kt+H_V(t))$, and $H_V(t)$ is the maximum of those prefix sums minus $kt$, including $k=0$.

Put $D=H_Y-H_X$. On consecutive intervals $[d,b],[b,a],[a,c]$ its values are

$$\min(t-d,b-t,1),\quad-\min(t-b,a-t,1),\quad\min(t-a,c-t,2).$$

Outside, $D=0$. For $r=p/q\ge1$ the tensor test is $D(t)+rD(t/r)\ge0$. The negative intervals must have disjoint interiors and each must lie in the other's support, giving $r\ge a/b$, $rd\le b$ and $ra\le c$. The depth of the scaled dip requires $r\le2$. Conversely these inequalities make each positive piece cover the other dip, by comparing the three terms in each minimum.

## A family with no slack

For $k\ge3$ take $b=k^2+1$, $a=b+k$, $c=a+k+1$, $d=b-k$. Now $bc-a^2=1$. The fractions $a/b$ and $c/a$ are neighbors in the sense that any strictly intermediate fraction must have denominator at least $a+b$. Indeed $bp-aq$ and $cq-ap$ are positive integers and $a(bp-aq)+b(cq-ap)=q$. Hence $p+q$ is minimized at $a/b$. Its cost is exactly $2c+1-3\sqrt{c-1}$.

## Further reading

[Bounds on Entanglement Catalysts](https://arxiv.org/abs/1811.01481) studies restrictions on auxiliary vectors in catalytic majorization.

[Lean statements and supporting proofs](../Catalysts/Size.lean) · [Reproduce the experiments](../experiments/catalysts.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
