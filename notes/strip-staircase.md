# One more copy for every staircase

**EE-389 · Littlewood–Richardson coefficients**

> **For 0 ≤ a ≤ b ≤ n/2, write c(n,a,b,ν) for the coefficient of sν in the Schur product s(n−a,a) s(n−b,b). Pad partitions ν of 2n to four rows. For every integer d ≥ 0, is c > d equivalent to being able to subtract (2d,d) from both factors and (3d,2d,d,0) from ν, leaving partitions whose new coefficient is positive?**

## A small product

In $s_{(2,1)}^2$ the shape $(3,2,1,0)$ is the only one that occurs twice. Subtracting the proposed staircases gives the product of two empty diagrams, whose sole coefficient is one. In $s_{(4,2)}^2$ seven shapes occur at least twice. Subtracting $(3,2,1,0)$ from those seven outputs gives exactly the seven shapes in the first product.

## A counting rule for the whole volume

Write $\nu=(x,y,z,t)$, $\lambda=(n-a,a)$ and let $N(s)$ count triples $(p,q,r)$ of sum $s$ in the following integer intervals.

| Coordinate | Lower end | Upper end |
| --- | --- | --- |
| $p$ | $\max(n-a,y)$ | $x$ |
| $q$ | $\max(a,z)$ | $\min(n-a,y)$ |
| $r$ | $t$ | $\min(a,z)$ |

These bounds say that the intermediate shape $(p,q,r)$ can be reached from $\lambda$ by a horizontal strip and can reach $\nu$ by another. A horizontal strip adds at most one box in each column. By the two-row Jacobi–Trudi identity the second factor is $h_{n-b}h_b-h_{n-b+1}h_{b-1}$, with $h_{-1}=0$. Adding the strips in reverse size order by the Pieri rule gives

$$ c=N(n+b)-N(n+b-1). $$

This also explains why no output needs a fifth row. To evaluate the difference, let $i,j,k$ be the three interval lengths counting endpoints. Let $h$ be $n+b+1$ minus the sum of the lower endpoints. Take the coefficient of $u^{h-1}$ in

$$ \frac{(1-u^i)(1-u^j)(1-u^k)}{(1-u)^2}. $$

Use zero below degree zero and for an empty interval. The Lean files implement the resulting eight terms, grouping the positive ones before subtraction. The experiment also counts the intermediate shapes directly at small sizes.

## Testing the shift

For $(n,a,b)=(6,2,2)$ and $\nu=(6,4,2,0)$ the three intervals have length three. After translating to start at zero there are six triples of sum two and three of sum one. The coefficient is three. The question predicts that every copy after the first can be detected by testing a smaller product for mere occurrence.

## Further reading

[Schur polynomials](https://www.symmetricfunctions.com/schur.htm) gives the Jacobi–Trudi determinant and background on Schur functions.

[Lean statements and supporting proofs](../Strips/Steps.lean) · [Reproduce the experiments](../experiments/strips.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
