# Hiding the energy defect

**EE-386 · Geometric integration**

> **A word uses m drifts D and m kicks K in any order. With real step t, D sends (q,p) to (q+tp,p) and K sends it to (q,p−tq). Is there an integer C ≥ 1 such that for every r ≥ 2 one can choose 1 ≤ m ≤ r^C and a word with equally many alternating subsequences starting with D and with K at each length 1 through r−1?**

## Why compare the starting letters?

Write the product matrix as $\left(\begin{smallmatrix}a&b\\c&d\end{smallmatrix}\right)$. Each update preserves determinant one, so

$$ a^2+b^2+c^2+d^2-2=(a-d)^2+(b+c)^2. $$

Up to a factor two, the left side measures the mean increase of squared radius from a uniformly random unit vector. For positive even lengths the difference of the two [alternating counts](kick-fourth.md) gives the coefficient of $a-d$ up to sign. At odd lengths it gives that of $b+c$ up to sign. The stated cancellation therefore postpones the mean defect to order at least $2r$. This does not give the same order of phase accuracy.

## Building a test sequence

Start with DK. Append a copy with D and K exchanged. Iterating gives DKKD, DKKDKDDK and then DKKDKDDKKDDKDKKD. In the last word the two counts agree at lengths one to four with common values $8,32,84,160$, then split to 264 and 200. This construction doubles the length each time.

## Further reading

[On the linear stability of splitting methods](https://www.damtp.cam.ac.uk/user/na/NA_papers/NA2006_08.pdf) studies matrix polynomials and the stability of splitting schemes.

[Lean statements and supporting proofs](../Kicks/Energy.lean) · [Reproduce the experiments](../experiments/kicks.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
