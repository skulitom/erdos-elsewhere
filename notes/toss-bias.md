# Does a more even coin always help?

**EE-523 · Bernstein polynomials**

> **For 2 ≤ m ≤ C(n,⌊n/2⌋), set R(x) = ∑ⱼ₌₀ⁿ (C(n,j) mod m)xʲ. Does (1+x)R′(x) − nR(x), expanded in powers of x−1, have all coefficients nonnegative and a strictly positive linear coefficient?**

## A rule independent of the bias

Toss a coin $n$ times. A deterministic rule must output each of $m$ faces with the same probability, or retry, for *every* head probability $p$. Within the class with $j$ heads there are $\binom nj$ equiprobable words. Give as many as possible to the faces in equal numbers. This leaves $\binom nj\bmod m$ words.

Why can't different classes compensate? Divide the difference of two faces' probabilities by $(1-p)^n$. It becomes a polynomial in $x=p/(1-p)$ that vanishes for every positive $x$. Every coefficient vanishes separately.

## A change of variable

The minimum retry probability is $R(x)/(1+x)^n$. Its derivative in $x$ has the numerator in the question. The constant term in powers of $x-1$ vanishes by symmetry. The proposed signs would make the derivative strictly positive for $x>1$. By symmetry it would be strictly negative for $0<x<1$.

With $n=4$ and $m=5$ only the middle class can pay out. Failure has probability $1-5p^2(1-p)^2$, which bends both ways. Yet the derivative numerator in the odds variable, written with $z=x-1$, is just $10z+10z^2$.

If $A_k=\sum_j(\binom nj\bmod m)\binom jk$, the sign test at degree $k$ becomes $2(k+1)A_{k+1}\ge(n-k)A_k$. This is what the Lean statement asks.

## Further reading

[From the Bernoulli Factory to a Dice Enterprise via Perfect Sampling of Markov Chains](https://arxiv.org/abs/1912.09229) treats simulation with an unknown coin bias. Here we require equal probabilities of all faces at a fixed deadline.

[Lean statements and supporting proofs](../Tosses/Bias.lean) · [Reproduce the experiments](../experiments/tosses.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
