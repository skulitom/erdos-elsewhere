# One transfer stop closes

**EE-156 · Fault-tolerant graphs**

> **On n = 2^d ordered stops, install forward links so that after closing any one stop all remaining forward journeys still use at most two links. Require the same when all stops are open. Must every network have at least 2nd − Cn links for some absolute C?**

## A local requirement

For a pair $i<j$ a direct link is enough. Otherwise there must be two distinct possible transfer stops strictly between them. If a transfer is unique, its closure defeats the journey. Conversely at least one of two distinct transfers survives any one closure. In particular all links of lengths one and two are forced.

## A construction and its first saving

Take two adjacent central stops. Install every forward link incident to either of them and recurse separately on the two outside groups. A journey from one side to the other has two possible transfers. The recursion costs at most $2n$ links per level for at most $d$ levels when $n=2^d$.

On seven stops the construction uses fifteen links. Instead take all six links of length one, all five of length two, and $0\to4,1\to5,2\to6$. For instance the longest journey $0\to6$ has transfers at 2 and 4. This plan works with fourteen links.

The finite search branches over the direct link and all pairs of possible intermediate stops at the first unmet request. Lean proves that a length-two link cannot be avoided.

## Further reading

[Transitive-Closure Spanners](https://arxiv.org/abs/0808.1787) studies directed graphs that preserve reachability using short paths.

[Lean statements and supporting proofs](../Express/Closed.lean) · [Reproduce the experiments](../experiments/express.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
