# The mass at exactly zero

**EE-427 · Local limit theory**

> **Choose uniformly an ordered pair of chains of Young diagrams, both starting empty, adding one square at each step and ending at the same shape of size n. Each diagram has left-justified nonincreasing row lengths. Its content is the sum of column minus row over its squares. If Pₙ is the probability the final content is zero, does nPₙ tend to 1/√π?**

## A narrow target

If $f_\lambda$ chains lead to shape $\lambda$, the sampling weight is $f_\lambda^2$. These are Plancherel weights before normalization. One can compute them by adding path counts from all diagrams obtained by removing an outer corner.

The total content under this law has variance $\binom n2$. A Gaussian density with this variance has value $1/\sqrt{\pi n(n-1)}$ at zero. A lattice point has width one, which suggests the prediction.

## One exceptional shape can matter

At size three, the shape $(2,1)$ has two histories. It alone carries four of the six ordered pairs and has sum zero. At much larger sizes the scaled atom still jumps sharply from one size to the next. A central limit theorem on the scale of the standard deviation cannot resolve these jumps.

## Further reading

[Stein's Method and Plancherel Measure of the Symmetric Group](https://arxiv.org/abs/math/0305423) studies normal approximation for character ratios under Plancherel measure.

[Martingales and character ratios](https://dornsife.usc.edu/jason-fulman/wp-content/uploads/sites/224/2023/06/SymMart18.pdf) develops the connection between growth and character ratios.

[Lean statements and supporting proofs](../Contents/Center.lean) · [Reproduce the experiments](../experiments/contents.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
