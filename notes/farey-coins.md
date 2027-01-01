# How many tangencies fit?

**EE-195 · Contact graphs**

> **For an integer R ≥ 2 let F count the reduced fractions in (0,1] of denominator at most R. Among n ≥ 2 disks of radii in [1,R²] touching the same floor and with disjoint interiors, is the number of tangent pairs at most (2−1/F)(n−1)?**

## Put a disk over each fraction

Every disk touches a horizontal floor from above. Write $a$ for the square root of its radius, so its center is $(x,a^2)$. Two disks of sizes $a,b$ with centers in left-to-right order have disjoint interiors precisely when the horizontal separation is at least $2ab$. Indeed,

$$(a^2+b^2)^2-(a^2-b^2)^2=4a^2b^2.$$

A shelf of width $W$ also requires $a^2\le x\le W-a^2$ for every center.

Include $0/1$ as well as the $F$ fractions. For $p/q$ put a disk of size $R/q$ above the coordinate $R^2+2R^2p/q$. For $p/q<r/s$ the separation is $2R^2(qr-ps)/(qs)$. The determinant $qr-ps$ is a positive integer. Its minimum value one gives exactly a tangency.

## Where the fraction in the bound comes from

Start with $0/1$ and $1/1$. Insert mediants between successive fractions whenever the sum of their denominators is at most $R$. Between neighbors of determinant one, the mediant has determinant one with each parent. Moreover every fraction strictly between such neighbors is a positive integer combination of their numerator-denominator vectors, so its denominator is at least their sum. This proves the stopping test misses no fraction.

Each insertion contributes two new contacts and preserves the parent contact. Thus there are at least $1+2(F-1)$ contacts. Copies can be placed end to end, sharing the last disk of one with the first disk of the next.

For $R=3$ the sizes are $3,1,3/2,1,3$. This is also the dense five-disk pattern from [EE-193](disks-in-the-gaps.md).

## Further reading

[Geometry of Farey-Ford polygons](https://arxiv.org/abs/1410.4908) explores the relation between reduced fractions and circles tangent to a line.

[Placing your coins on a shelf](https://jocg.org/index.php/jocg/article/view/3056) studies optimal orders and approximation algorithms for disks supported by a common line.

[Lean statements and supporting proofs](../Coins/Tangencies.lean) · [Reproduce the experiments](../experiments/coins.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
