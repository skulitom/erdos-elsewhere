# Do the visibility corrections cluster?

**EE-536 · Asymptotic geometric probability**

> **At q+1 equally spaced sites take a uniform permutation of 1,…,q+1. Let Pq be the probability that every interior point lies strictly below the segment joining the endpoints. Write Zq = q(∑_{d=1}^q d!/dᵈ − q(q+1)Pq/2). For every ε > 0 is there a δ > 0 such that for all sufficiently large m, every interval of length δ contains at most εm of Z₂,…,Zₘ₊₁, counted with multiplicity?**

## The highest site has to be an endpoint

Reflect so the maximum $q+1$ is last and let the first height be $q+1-d$. The count in [EE-534](skyline-levels.md) gives

$$\frac{q(q+1)}2 P_q=\sum_{d=1}^q W(q,d),\qquad
W(q,d)=\prod_{a=1}^{d-1}\frac{\lceil aq/d\rceil-a}{q-a}.$$

Indeed the completion probability is the product of $1-\lfloor dj/q\rfloor/j$ over $1\le j<q$. Split each factor into the telescoping ratios $(j-a)/(j-a+1)$ for $1\le a\le\lfloor dj/q\rfloor$ and regroup by $a$.

## The small oscillations

For fixed $d$ the product tends to $(d-1)!/d^{d-1}=d!/d^d$. At $d=2$ it is exactly $1/2$ for odd $q$ and $(q-2)/(2q-2)$ for even $q$. After magnification by $q$ this one term alone produces a visible split. Higher terms respond to other residue classes.

Each factor lies between zero and $a/d$. For the upper bound the ceiling adds at most $(d-1)/d\le a(d-a)/d$. Successive terms $d!/d^d$ decrease by a factor at most one half. The script keeps terms through $d=36$, bounds the entire remaining error by $2q\,37!/37^{37}$ and slides an enlarged interval along the sorted partial values.

## Further reading

[From time series to complex networks: the visibility graph](https://arxiv.org/abs/0810.0920) gives the basic geometric rule. The full-permutation model is the tightest sampling regime of EE-534.

[Lean statements and supporting proofs](../Skyline/Clusters.lean) · [Reproduce the experiments](../experiments/skyline.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
