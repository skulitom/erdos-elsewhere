# Is one quarter the right quadratic coefficient?

**EE-254 · Finite dynamical systems**

> **Start with n scores equal to zero. For a fixed n by n matrix A with entries 0, 1 or 2, replace each score i by max over j of A(i,j) plus the old score j, then subtract the new minimum from every score. For every n ≥ 1 and every such matrix, must some score vector at an integer time t with 4t ≤ n² + 4n recur at a strictly later time?**

## A finite state space

If the largest old score is $M$, every row produces a number between $M$ and $M+2$ before normalization. All normalized entries therefore lie in $\{0,1,2\}$. There are at most $3^n-2^n$ vectors with a zero. A repeat is guaranteed, but this bound is exponential.

## What the clock measures

Use the matrix

$$\begin{pmatrix}0&0&0\\0&0&1\\2&0&0\end{pmatrix}.$$

Starting from $000$ gives $012,010,001,011,011$. The delay is four, even though the repeated state is first **observed twice** at time five. [EE-253](two-tropical-rings.md) suggests that cycles of lengths $a$ and $a+1$ require $a(a+1)$ steps to enter periodic behavior. Could interactions among more cycles increase the leading constant?

## Further reading

[Weak CSR expansions and transience bounds in max-plus algebra](https://arxiv.org/abs/1310.2475) derives transient bounds in the broader theory of max-plus matrix powers.

[Generalizations of Bounds on the Index of Convergence to Weighted Digraphs](https://arxiv.org/abs/1307.3716) studies optimal walks at growing lengths in weighted digraphs.

[Lean statements and supporting proofs](../Tropics/Delay.lean) · [Reproduce the experiments](../experiments/tropics.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
