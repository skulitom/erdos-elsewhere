# How often can the odds turn?

**EE-050 · Oscillation of polynomials**

> **Fix a yes-or-no rule based only on the number of heads in n independent tosses of a coin of bias x. At increasing biases x₀,…,xₖ in [0,1], suppose the acceptance probability is at most 1/4 at even indices and at least 3/4 at odd indices. For every sufficiently large n must k ≤ (7/5)√n, uniformly over rules and sample points?**

## A derivative bound

Let $X$ be binomial with parameters $n,x$ and let $Y$ be the indicator of acceptance. Differentiation of the finite sum gives

$$ P'(x)=\frac{\operatorname{Cov}(X,Y)}{x(1-x)},\qquad
|P'(x)|\le\frac{\sqrt n}{2\sqrt{x(1-x)}}. $$

The inequality uses $\operatorname{Var}(Y)\le1/4$. The integral of the bound is $\pi\sqrt n/2$. Each full swing consumes at least $1/2$ of total variation, which proves $k\le\pi\sqrt n$.

## A guaranteed construction

Use centers $2j/\sqrt n$ for $0\le j\le\lfloor\sqrt n/2\rfloor$. At count $i$, find the closest center to $i/n$ and accept when that center has odd index. Break ties toward the left. When the true bias is a center, misclassification requires $|X/n-x|\ge1/\sqrt n$. Chebyshev bounds this probability by $1/4$.

## Why try seven fifths?

The angle $2\arcsin\sqrt x$ ranges from zero to $\pi$. Away from the endpoints the transformed sample fraction has approximate standard deviation $1/\sqrt n$. In a normal approximation an interval of about 2.30 standard deviations centered at the mean contains 75 percent of the mass. Alternating bands of this width in the angle coordinate suggest about $\pi\sqrt n/2.30$ swings. Mass returning from more distant bands and freedom to choose irregular bands make this a heuristic.

The experiment enumerates every rule through 15 tosses up to complementation and uses exact probabilities at 49 biases. These grid counts are **lower** bounds on the continuous maxima. Lean certifies two swings for three tosses and a separation inequality for the two levels.

## Further reading

[Approximation with one-bit polynomials in Bernstein form](https://arxiv.org/abs/2112.09183) studies how the binomial weights smooth a string of signs. This question measures large oscillations that remain after smoothing.

[Lean statements and supporting proofs](../Curves/Waves.lean) · [Reproduce the experiments](../experiments/curves.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
