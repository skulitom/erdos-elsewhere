# When using rungs becomes expensive

**EE-408 · Weighted enumeration**

> **A ladder has two parallel paths starting and ending at rungs. Consecutive rungs have gaps 1 or 2, measured in edges along each path. Write cⱼ for the number of spanning trees using exactly j rungs. For m gaps of each size, score a ladder by ∑ⱼ cⱼ zʲ. Call a coefficient list a winner if it strictly beats every different list at some real z > 0. Are there at least c·m winners for some constant c > 0 and all sufficiently large m?**

## Two prices, two winners

With six gaps the weight polynomials of 112221 and 121221 differ by

$$ P_{112221}(z)-P_{121221}(z)=4z^2-8z^3-48z^4-32z^5. $$

At $z=1/10$ their scores are 4.0197952 and 3.9929152. At $z=1$ they are 11179 and 11263. Exhaustive comparison at those two weights confirms the two winners.

## Counting the changes

At very small weights the first nonconstant comparison comes from trees using two rungs. Gap $i$ contributes twice its length times $i(2m+1-i)$ to this coefficient, so central gaps are valuable. The [unit-weight candidate](ladder-seam.md) puts long gaps much farther apart.

The experiment compares the polynomials at rational weights after clearing denominators. It keeps one copy of every [coefficient list](ladder-echo.md). A strict winner on the sample is a genuine winner. A narrow interval between sample points could hide others.

## Further reading

[Probability on Trees and Networks](https://rdlyons.pages.iu.edu/prbtree/book_corr.pdf) gives background on uniform spanning trees and electrical networks.

[Lean statements and supporting proofs](../Ladders/Winners.lean) · [Reproduce the experiments](../experiments/ladders.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
