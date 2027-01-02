# A corner at every rational?

**EE-414 · Real analysis**

> **For a number with independent fair ternary digits 0 or 2 after the point, let Aₙ be n times the mean squared error of using the mean in each of n consecutive equal-mass bins. For 1 < t < 2 let n be the largest odd integer at most 2ᵏt. Does 3ᵏ(Aₙ−4/119) converge as k grows to a continuous function of t differentiable exactly at irrational t?**

## Where does 4/119 come from?

The [integral formula](dust-odd.md) computes the full cost. A different picture uses the jumps of the quantile. In mass coordinates these have height $3^{-j}$ at odd multiples of $2^{-j}$. A jump of height $h$ at fraction $u$ across a bin contributes $h^2u(1-u)$ by itself. At a fixed level the fractions are permuted when $n$ is odd. Summing the diagonal terms gives

$$ \sum_{j\ge 1}9^{-j}(2^j/12+2^{-j}/6)=4/119. $$

## The other jump in the bin

Suppose the second jump lies $z$ bin widths to the right. The cross term divided by twice the product of the heights is $u\max(0,1-u-z)$. This function has a corner where the second jump leaves the bin.

Take a coarse jump at level $j$ and a finer one at level $k+s$. Distances of $m/2^{k+s}$ in mass coordinates become approximately $mt/2^s$ in bin widths. A possible corner is now at $2^s(1-u)/m$. Odd numerators and denominators, multiplied by arbitrary powers of two, can reach every rational in the interval. Controlling the full tail of interacting jumps is essential for the converse.

## Further reading

[Best finite constrained approximations of one-dimensional probabilities](https://www.sciencedirect.com/science/article/pii/S0021904519300280) treats one-dimensional approximation with constraints on weights or locations.

[Least upper bound of the exact formula for optimal quantization of some uniform Cantor distributions](https://arxiv.org/abs/1606.04134) gives background on Cantor quantization with free cell masses.

[Lean statements and supporting proofs](../Dust/Corners.lean) · [Reproduce the experiments](../experiments/dust.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
