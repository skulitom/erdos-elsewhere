# Making every midpoint equally risky

**EE-528 · Optimal mesh design**

> **A natural cubic spline is a twice continuously differentiable piecewise cubic interpolant with zero second derivative at both endpoints. For each gap take the largest absolute midpoint value over knot readings in [−1,1], optimizing the readings separately at each midpoint. Among positive meshes of n ≥ 2 gaps with first gap one, is there a unique minimizer of the largest of these n values, and are all n values equal there?**

## A four-gap improvement

On a uniform mesh with four gaps, the outer and inner worst values are $299/224$ and $311/224$. Using lengths $14,13,13,14$ gives $24371/17784$ outside and $32761/23940$ inside. Both are below the former maximum. Dividing every gap by 14 leaves the midpoint weights unchanged, giving the chosen normalization.

A numerical search suggests that the inner lengths should be about $0.93093445$ when the outer lengths are one. All four worst midpoint values are then close to $1.36911463$.

## A reproducible experiment

For the current mesh compute each absolute row sum $L_i$ as in [EE-525](spline-gap.md). Update the gaps by

$$h_i\leftarrow h_i(L_0/L_i)^{0.45}.$$

This keeps the first length one and reduces the relative widths of gaps with high risk. The exponent was chosen for a stable iteration. The script starts from equal spacings and tries both individual and simultaneous perturbations of the result. The tests give possible minimizers. They do not establish convergence or exclude other meshes with the same risk.

A useful first step would be to show that the worst midpoint values have to coincide at a minimum. Reflection and rescaling would then give a further test of uniqueness.

## Further reading

[Cubic splines, Fundamentals of Numerical Computation](https://fncbook.com/matlab/splines/) gives background on interpolation at prescribed knots. Here the knot positions are the design variables.

[Lean statements and supporting proofs](../Splines/Level.lean) · [Reproduce the experiments](../experiments/splines.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
