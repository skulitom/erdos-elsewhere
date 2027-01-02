# Why skip every second bin count?

**EE-413 · Fractal approximation**

> **Let X have independent fair ternary digits 0 or 2 after the point. Divide its distribution into n consecutive equal masses and replace each by its own mean. Write Aₙ for n times the mean squared error. Is Aₙ₊₂ < Aₙ for every odd n ≥ 1?**

## Computing a cost without drawing the dust

Let $Q$ turn the binary digits of $t$ into ternary digits by doubling each one. The two choices at a dyadic rational do not affect integrals. With $F_i=n\int_0^{i/n}Q(t)\,dt$, the center of bin $i$ is $F_{i+1}-F_i$. The second moment of the distribution is $3/8$, so

$$ A_n=3n/8-\sum_{i=0}^{n-1}(F_{i+1}-F_i)^2. $$

Splitting at $1/2$ gives $F_i=F_{2i}/6$ below the split and $F_i=n/12+(2i-n)/3+F_{2i-n}/6$ above it. These are the finite equations in Lean. On a cycle the coefficient of the starting value comes back multiplied by $6^{-\ell}$, where $\ell$ is the cycle length. Hence each cycle has exactly one solution.

## The big discontinuity

With two bins the central gap vanishes from the within-bin errors. With three the middle bin straddles it. Even the **unscaled** error rises from $1/72$ to $11/600$. Among odd counts the gap always lies halfway through a bin.

An idea for the other gaps is to group them by denominator in mass coordinates. Multiplication by an odd number permutes the odd residues modulo each power of two. This preserves the single-jump costs, leaving the interactions to explain descent.

## Further reading

[Best finite constrained approximations of one-dimensional probabilities](https://www.sciencedirect.com/science/article/pii/S0021904519300280) treats one-dimensional approximation with constraints on weights or locations.

[Least upper bound of the exact formula for optimal quantization of some uniform Cantor distributions](https://arxiv.org/abs/1606.04134) gives background on Cantor quantization with free cell masses.

[Lean statements and supporting proofs](../Dust/Odd.lean) · [Reproduce the experiments](../experiments/dust.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
