# Five steps or six between jumps?

**EE-576 · Asymptotics of orthogonal polynomials**

> **In the degree 6d basis binom(6d,i)xⁱ(1−x)⁶ᵈ⁻ⁱ, let j(d) be the least index with minimum coefficient in (1−2x)²ᵈ. For every d ≥ 34, do we have j(d) ≤ j(d+1) and j(d+5) ≤ j(d)+1 ≤ j(d+6)?**

## Watch the index instead of the value

The leftmost worst site starts at three. It jumps at $d=4,7,11,15,20,24,29,34,38,43,48,\ldots$. The jump into 38 comes only four steps after the one into 34. Can that happen again?

## Where the number five comes from

Let $v_i$ be the integer row in [the degree elevation problem](bernstein-flat.md). With $k=2d$ and $n=6d$,

$$(n-i)v_{i+1}=(n-2k)v_i-i v_{i-1}.$$

Freeze $i$ and look for a geometric solution to the local recurrence. The discriminant changes sign where $(n-2k)^2=4i(n-i)$. Its left solution is $i=(3-2\sqrt2)d$. The predicted slope lies strictly between $1/6$ and $1/5$.

The actual minimum is displaced from this location. At $d=100$ it is 24, compared with a leading estimate near 17. A first-order asymptotic for the site would not itself control differences over just five or six steps.

## Further reading

[Asymptotic analysis of the Krawtchouk polynomials by the WKB method](https://arxiv.org/abs/math/0501042) studies large parameters with the index and degree both varying. The question asks for a finite spacing rule.

[Lean statements and supporting proofs](../Bernstein/Steps.lean) · [Reproduce the experiments](../experiments/bernstein.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
