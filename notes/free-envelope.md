# A ceiling at one third

**EE-305 · Free probability**

> **Let X have a symmetric finite law on [−1,1] with variance q ≥ 1/3. Define r_j by M(z) = 1 + Σ_{j≥1} r_j z^j M(z)^(2j), where M(z) = Σ_{j≥0} E[X^(2j)] z^j. Is |r_j| ≤ Catalan(j−1) q^j for every j ≥ 1?**

## An extremal binary choice

Put $m_j=\mathbb E X^{2j}$ and $M(z)=\sum_{j\ge0}m_jz^j$. For a symmetric law define its even free cumulants $r_j$ by

$$M(z)=1+\sum_{j\ge1}r_jz^j M(z)^{2j}.$$

Compare coefficients in increasing order. The first three are $q=m_1$, $m_2-2q^2$ and $m_3-6qm_2+7q^3$.

For a fair sign times $\sqrt q$, $M(z)=1/(1-qz)$. Writing $u=zM(z)^2$ gives $M(M-1)=qu$. Expansion of the square root yields $r_j=(-1)^{j-1} C_{j-1}q^j$, where $C_i=\binom{2i}{i}/(i+1)$.

## Why the cutoff is necessary

Put mass $1-q$ at zero and split $q$ equally between $-1$ and $1$. Then $r_2=q-2q^2$, above $q^2$ whenever $0<q<1/3$. Conversely $q^2\le m_2\le q$ proves the proposed fourth-order bound for all $q\ge 1/3$.

At the threshold the three-point law ties the fixed radius at $j=2,3,5$. Its absolute cumulants divided by the proposed bounds for $j=1,\ldots,6$ are $1,1,1,3/5,1,5/21$. The coincidences are one reason to keep the endpoint in the question.

## Further reading

[Speicher, Lecture Notes on Free Probability Theory](https://arxiv.org/abs/1908.08125) develops free cumulants and their relation to moments.

[Lean statements and supporting proofs](../Cumulants/Envelope.lean) · [Reproduce the experiments](../experiments/cumulants.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
