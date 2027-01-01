# The price of one transfer

**EE-153 · Geometric graph theory**

> **Install forward links among 2^d−1 successive stops at unit spacing. Every earlier stop must reach every later one in at most two links. Must total link length be at least 2^(d−1)(2^d−1−d) for every d ≥ 1?**

## The middle-stop plan

Number the stops $0,\ldots,n-1$. Install a link $i\to j$ only for $i<j$. Every adjacent pair needs its own link, since no stop lies strictly between them. For a more distant pair, one stop between them can serve as the transfer.

With $n=2^d-1$, join every earlier stop to the middle and the middle to every later stop. Recurse on the two remaining sides. The new links cost $2^{d-1}(2^{d-1}-1)$. Thus the total $H_d$ satisfies

$$ H_d=2H_{d-1}+2^{d-1}(2^{d-1}-1),\qquad H_1=0. $$

Lean proves the proposed closed form for this recurrence.

## A lower bound from cuts

At a cut with $a$ stops on the left and $b$ on the right, either every left stop starts a crossing link or every right stop ends one. Otherwise some pair would need three links, one before, one across and one after the cut. This forces at least $\min(a,b)$ crossing links. Summing over cuts counts each link once per mile.

The experiment branches at an unmet request. Every valid extension adds either the direct link or both legs through some intermediate stop, keeping any legs already present.

## Further reading

[Transitive-Closure Spanners](https://arxiv.org/abs/0808.1787) studies directed graphs that preserve reachability using short paths.

[Lean statements and supporting proofs](../Express/Miles.lean) · [Reproduce the experiments](../experiments/express.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
