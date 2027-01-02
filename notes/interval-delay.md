# The slowest cycle at every rank

**EE-549 · Interval dynamics**

> **For a single-cycle permutation p of 0,…,n−1 join the points (i,p(i)) by straight lines. Time each unit interval until its iterated image first fills [0,n−1], retaining permutations where all times are finite. For n ≥ 5 is the coordinatewise greatest sorted list of times n−2 through 2n−4 for odd n, and for even n one n−3, three copies of n−2, then n−1 through 2n−7, all in ascending order?**

## A map you can iterate with integers

The image of $[i,j]$ is the interval from the minimum to the maximum of $p(i),\ldots,p(j)$. It cannot be shorter than the input because those $j-i+1$ integers are distinct. If a proper interval repeats before the whole segment is reached, its starting gap will never finish.

At five sites take $p=(2,4,3,1,0)$ in one-line notation. The four times from left to right are $4,6,3,5$. Starting at time zero the counts of unfinished gaps are $4,4,4,3,2,1,0$. These counts determine the sorted times, which is how Lean states the question.

## One construction for both parities

Put $r=\lfloor(n-1)/2\rfloor$ first. List all the other numbers in descending order. For even $n$ also interchange the entries at indices $r$ and $r+1$ from zero. At size eight this gives

$$3,7,6,4,5,2,1,0.$$

The largest time is nine. The seven-site construction manages ten. A proof must account for the loss induced by the parity change, and rule out profiles that improve a smaller rank while sacrificing the last.

## Further reading

[Combinatorial dynamics](https://www.scholarpedia.org/article/Combinatorial_dynamics) gives background on interval patterns and the maps associated to them.

[Lean statements and supporting proofs](../Intervals/Profile.lean) · [Reproduce the experiments](../experiments/intervals.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
