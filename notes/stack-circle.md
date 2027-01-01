# The most stubborn circular deck

**EE-313 · Permutation dynamics**

> **Put cards 0,…,n−1 around a circle. Pick one cut and make repeated stack passes until increasing. Read left to right. Before pushing a card, pop all smaller cards from the top to the output. Empty the stack to the output at the end. Let D(n) be the maximum over circles of the minimum pass count over cuts. Does (n−D(n))²/n tend to 2?**

## Count cuts before counting passes

For a card $x$ let $h_x$ be the number of larger cards preceding it in a linear deck. A pass cannot add any such inversion. If $h_x>0$, the last larger predecessor is still on the stack when $x$ arrives, since no intervening card could pop it. So $h_x$ decreases by at least one. Sorting takes at most $\max_x h_x$ passes.

Suppose every cut needs at least $n-k$ passes, with $1\le k<n$. Each cut must have a witness $x<k$ with $h_x\ge n-k$. Walk forward from $x$ toward the cut. At most $k-1-x$ larger cards can intervene. Thus the possible cuts for $x$ form a short arc starting just after $x$. Count these arcs in order $x=0,\ldots,k-1$. Cuts immediately after smaller cards are already covered, so at most $k-x$ new cuts appear. Hence $n\le k(k+1)/2$.

## The missing direction

On eight cards the cyclic list $0,4,5,1,6,2,7,3$ has pass counts

$$4,\ 6,\ 5,\ 4,\ 4,\ 4,\ 4,\ 4.$$

For each length we fix zero at the start for the enumeration, then try every cut of that representative. A construction near the triangular bound would have to keep many different cards moving slowly under different cuts. A large initial $h_x$ alone need not do that.

## Further reading

[Defant, Fertility Monotonicity and Average Complexity of the Stack-Sorting Map](https://arxiv.org/abs/2003.05935) studies sorting times and numbers of preimages for the ordinary pass.

[Lean statements and supporting proofs](../Stacks/Cutting.lean) · [Reproduce the experiments](../experiments/stacks.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
