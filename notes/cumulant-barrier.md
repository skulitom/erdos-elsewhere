# How much variance can positive cumulants carry?

**EE-307 · Moment inequalities**

> **Let X be symmetric with finite support in [−1,1], and define r_j by M(z) = 1 + Σ_{j≥1} r_j z^j M(z)^(2j) with M(z) = Σ_{j≥0} E[X^(2j)] z^j. If r₁,…,r_k are nonnegative for k ≥ 2, must r₁ + r₂ ≤ 1/(4 cos²(π/(k+2)))?**

## Why the cosine appears

Take the adjacency matrix of the path on $k+1$ vertices. At one endpoint its spectral measure has moments equal to the counts of walks returning there. Through length $2k$ the far boundary cannot exclude a returning walk. Thus the even moments are the Catalan numbers $C_j$ through $j=k$, since each return is a nonnegative up-down path. The sine eigenvectors give extreme eigenvalues $\pm 2\cos(\pi/(k+2))$.

Scale by the positive extreme eigenvalue. The law is symmetric by bipartiteness. Its moments are $C_jq^j$ through $k$, where $q=1/(4\cos^2(\pi/(k+2)))$. The Catalan recursion $M=1+qzM^2$ through that order gives $r_1=q$ and $r_2=\cdots=r_k=0$.

## Can the second term be paid for?

For $k=2$ we have $r_2=m_2-2q^2$ with $q=r_1$. Since $m_2\le q$, the sum is at most $2q-2q^2\le1/2$. The coefficient one on $r_2$ is best possible uniformly in $k$. In the three-point law with mass $q$ split at the two endpoints and the rest at zero, $(1/2-q)/r_2=1/(2q)$ for $0<q<1/2$.

At $k=3$ the grid winner uses the five squared radii $0.1,0.1,0.1,0.4,1$ equally. Its variance is $0.34$ and its next two cumulants are $0.0068,0.003008$.

## Further reading

[Speicher, Lecture Notes on Free Probability Theory](https://arxiv.org/abs/1908.08125) develops free cumulants and their relation to moments.

[Lean statements and supporting proofs](../Cumulants/Barrier.lean) · [Reproduce the experiments](../experiments/cumulants.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
