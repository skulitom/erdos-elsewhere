# Pay by the look

**EE-034 · Adaptive sampling**

> **A walk has 2^d unit steps, k up and the rest down, shuffled uniformly. You know k. A query reveals the exact height at one chosen time. Later queries may depend on earlier answers. To reconstruct every step with certainty, does recursively querying the midpoint of each still ambiguous interval minimize the expected number of queries for every d and k?**

## An unavoidable query

If consecutive steps differ, swapping them changes the height at just their shared boundary. Until that boundary is seen, both possibilities give identical answers. Every switch must therefore be inspected, even by an adaptive algorithm. For length $n$ with $k$ up-steps the expected number of switches is $2k(n-k)/n$. A schedule fixed in advance must inspect every interior time because a switch is possible anywhere when $0<k<n$.

## A recurrence without strategies

Write $T(n,k)$ for the **sum** of optimal costs over all $\binom nk$ words. A constant word costs zero. Query after $i$ steps. Given $j$ up-steps on the left, the two parts are independent uniform words of known composition. Information from one side cannot reduce the expected minimum for the other. Indeed, fixing the whole opposite side lets us simulate its answers for free.

Add $\binom nk$ for the query to

$$
\sum_j\left[T(i,j)\binom{n-i}{k-j}+\binom ij T(n-i,k-j)\right]
$$

and minimize over $0<i<n$. This is the recurrence formalized in Lean. The extra recursion counter starts at $n$, enough because child lengths strictly decrease. Its default option reads all heights. Lean checks that the minimum is bounded by every allowed first split and computes a small case.

The first asymmetric length worth trying is ten. With five up-steps an optimal first query is after **two** steps. The restriction to powers of two matters.

## Further reading

[Search for the maximum of a random walk](https://www-users.cse.umn.edu/~odlyzko/doc/random.walk.pdf) is related work on adaptive access to walk heights. Reconstruction asks for the entire walk.

[Lean statements and supporting proofs](../Bridges/Queries.lean) · [Reproduce the experiments](../experiments/bridges.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
