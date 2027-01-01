# How much shelf can disks share?

**EE-193 · Geometric packing density**

> **Disks of radii between 1 and 9 rest on the same straight shelf, have disjoint interiors and fit between two vertical walls. Is the distance between the walls at least 36/53 times the sum of the diameters?**

## Square roots turn contact into a product

Every disk touches a horizontal floor from above. Write $a$ for the square root of its radius, so its center is $(x,a^2)$. Two disks of sizes $a,b$ with centers in left-to-right order have disjoint interiors precisely when the horizontal separation is at least $2ab$. Indeed,

$$(a^2+b^2)^2-(a^2-b^2)^2=4a^2b^2.$$

A shelf of width $W$ also requires $a^2\le x\le W-a^2$ for every center.

When $1\le a,b\le3$, the product $(3a-b)(3b-a)$ is nonnegative. Consequently $2ab\ge 3(a^2+b^2)/5$. Add this inequality along consecutive disks and use the full end radii at the two walls to get the preliminary lower bound.

## The proposed constant

Put size-three disks at $9,27,45,\ldots,9+18k$. In each 18-unit gap place sizes $1,3/2,1$ at offsets $6,9,12$ from its left center. Every pair obeys the separation test. In particular the two large disks touch directly, even with three smaller disks between them.

The chain has width $18(k+1)$. Each new gap adds $18+2+9/2+2=53/2$ to the sum of diameters. The ratio therefore approaches $36/53$ from above. The challenge is to bound all placements, including ones without any size-three disks.

## Further reading

[Placing your coins on a shelf](https://jocg.org/index.php/jocg/article/view/3056) studies optimal orders and approximation algorithms for disks supported by a common line.

[Lean statements and supporting proofs](../Coins/Density.lean) · [Reproduce the experiments](../experiments/coins.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
