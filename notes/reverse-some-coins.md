# No single reversal helps

**EE-194 · Local optimization**

> **Fix an integer m ≥ 1. Disks of radii a² for integers a in [m,3m] stand on a common floor between vertical walls without overlap of interiors. Fix their left-to-right order and minimize the width. If reversing any consecutive block cannot improve it, is the width at most 6/5 of the optimum over all orders?**

## What one move can see

Every disk touches a horizontal floor from above. Write $a$ for the square root of its radius, so its center is $(x,a^2)$. Two disks of sizes $a,b$ with centers in left-to-right order have disjoint interiors precisely when the horizontal separation is at least $2ab$. Indeed,

$$(a^2+b^2)^2-(a^2-b^2)^2=4a^2b^2.$$

A shelf of width $W$ also requires $a^2\le x\le W-a^2$ for every center.

For a fixed order, place each center as far left as possible. The next size $b$ goes at the maximum of $b^2$ and $x+2ab$ over **all** earlier disks $(a,x)$. By induction each resulting coordinate is no greater than in any feasible placement in that order. The shelf width is the largest right edge, which need not belong to the last disk.

## Five disks

| Sizes | Centers | Width |
| --- | --- | ---: |
| 2, 3, 2, 6, 3 | 4, 16, 28, 52, 88 | 97 |
| 3, 2, 6, 2, 3 | 9, 21, 45, 69, 81 | 90 |

Every block reversal of the first line leaves the width at least 97. A move that preserves width is allowed in that test. There is no requirement that we also test what happens **after** a tie. Lean checks all blocks, and the program compares all distinct orders of these five disks.

In the worst case one can always lay disks side by side in the chosen order. Conversely $2ab\ge3(a^2+b^2)/5$ within this size range. Summing over adjacent pairs gives a lower bound of three fifths of the diameter sum on any possible width.

## Further reading

[Placing your coins on a shelf](https://jocg.org/index.php/jocg/article/view/3056) studies optimal orders and approximation algorithms for disks supported by a common line.

[Lean statements and supporting proofs](../Coins/Order.lean) · [Reproduce the experiments](../experiments/coins.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
