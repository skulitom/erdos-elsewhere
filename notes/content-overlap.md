# Almost disjoint from the transpose

**EE-426 · Asymptotic representation theory**

> **Take Young diagrams with total content zero, meaning that the sum of column minus row over their n squares vanishes. Write I for the number of squares also present after reflection in the main diagonal. As the diagrams grow without bound, is the liminf of I/n^(2/3) equal to 3?**

## The diagonal hooks

Let $d$ be the number of diagonal squares. Write $a_i,b_i$ for the strictly decreasing arm and leg lengths, excluding the diagonal itself. With $T(x)=x(x+1)/2$, the three quantities are

$$ n=d+\sum(a_i+b_i),\qquad I=d+2\sum\min(a_i,b_i),\qquad
\text{content}=\sum(T(a_i)-T(b_i)). $$

Try nearly equal legs of size $d^2$ and one arm of order $d^{5/2}$, keeping the rest of the arms short. This suggests $n$ of order $d^3$ and overlap close to $d^2+2d^2$. The common $d$ by $d$ square accounts for the first term.

## Hitting zero exactly

The script uses legs $d^2+d-1,\ldots,d^2$, with arms below the third decreasing by one to zero. It searches for three leading arms by testing triangular numbers. At $d=1000$ the three are 31,638,573, 24,622 and 7,975. The remaining arithmetic uses only the hook lengths, so there is no need to allocate a billion squares.

A lower bound would have to handle diagrams where the longer side changes repeatedly along the diagonal. Lean uses the equivalent cubed ratio and quantifies over all shapes.

## Further reading

[Spectrum of the Transposition graph](https://arxiv.org/abs/2204.03153) discusses the partition description of the spectrum.

[Proof of a conjecture on eigenvalues of transposition graph](https://arxiv.org/abs/2506.14419) establishes a central interval of consecutive eigenvalues.

[Lean statements and supporting proofs](../Contents/Overlap.lean) · [Reproduce the experiments](../experiments/contents.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
