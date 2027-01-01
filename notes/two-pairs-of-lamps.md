# Four lamps, one failure

**EE-205 · Robust polarization**

> **Place four lamps at unit vectors p in the plane, allowing repeats. At a unit vector z a lamp contributes 3/(5−4p·z). Can one always choose a point z and switch off one lamp so that the remaining sum is at most (9+6√2)/10?**

## Put two on each pole

A lamp is at $p/2$ and the observer moves on the unit circle. The reading is the Poisson kernel $(1-1/4)/|z-p/2|^2$. A single lamp averages one, for instance by expanding the kernel into its geometric Fourier series. For the square, switch off the lamp facing the observer. Viewed at that point its two neighbors and the opposite lamp give $3/5+3/5+1/3=23/15$.

Place two at each of east and west instead. If one east lamp fails, write $x$ for the horizontal coordinate of the observer, $A=5-4x$ and $B=5+4x$. The sum is $3/A+6/B$. A west failure simply replaces $x$ by $-x$. Since $A+B=10$,

$$10AB\left(\frac3A+\frac6B-\frac{9+6\sqrt2}{10}\right)=3(B-\sqrt2 A)^2.$$

Equality is possible at $x=5(3-2\sqrt2)/4$. This gives a guarantee of about 1.7485, even though the two lamp locations leave two semicircles vacant.

## What needs proving

For an arbitrary four-lamp layout, find one point and one failure achieving the stated upper bound. Choosing the point first and discarding a brightest lamp gives the same game. The experiment samples the continuous observer angle for a finite grid of layouts. Its results are numerical.

## Further reading

[Polarization optimality of equally spaced points on the circle for discrete potentials](https://arxiv.org/abs/1208.5261) treats a different class of kernels with every source working.

[Lean statements and supporting proofs](../Lanterns/Dark.lean) · [Reproduce the experiments](../experiments/lanterns.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
