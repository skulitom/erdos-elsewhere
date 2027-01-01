# One more set of disks

**EE-196 · Asymptotic geometric optimization**

> **Fix a finite nonempty multiset of positive real disk radii. Let W(k) be the minimum width for k copies of the multiset, reordered freely, with all disks touching a common floor and having disjoint interiors. Must W(k+1)−W(k) eventually be constant?**

## Two copies can cooperate

Every disk touches a horizontal floor from above. Write $a$ for the square root of its radius, so its center is $(x,a^2)$. Two disks of sizes $a,b$ with centers in left-to-right order have disjoint interiors precisely when the horizontal separation is at least $2ab$. Indeed,

$$(a^2+b^2)^2-(a^2-b^2)^2=4a^2b^2.$$

A shelf of width $W$ also requires $a^2\le x\le W-a^2$ for every center.

For a fixed order, place each center as far left as possible. The next size $b$ goes at the maximum of $b^2$ and $x+2ab$ over **all** earlier disks $(a,x)$. By induction each resulting coordinate is no greater than in any feasible placement in that order. The shelf width is the largest right edge, which need not belong to the last disk.

For sizes $2,5,6,7$, one optimal order is $2,5,7,6$ with centers at $4,25,95,179$. Two copies fit together in width 426, four units less than two independent runs of width 215. A witnessing order is $2,6,5,7,2,5,7,6$.

The next copy costs 212 units, one more than the second copy. The tested increments stay there for five more additions.

## Remember the next legal centers

For each possible size $s$ store the earliest possible coordinate of the next such center **relative to the current right edge**. Call this number $h_s$. Adding size $a$ extends the width by $D=\max(0,h_a+a^2)$ and changes every entry to

$$h'_s=\max(h_s,h_a+2as)-D.$$

Together with the remaining counts this vector determines the optimal cost of the continuation. The program uses exact integers for the sample instance. For general real inputs a finiteness argument based on integral coordinates would need to be replaced.

## Further reading

[Placing your coins on a shelf](https://jocg.org/index.php/jocg/article/view/3056) studies optimal orders and approximation algorithms for disks supported by a common line.

[Lean statements and supporting proofs](../Coins/Extra.lean) · [Reproduce the experiments](../experiments/coins.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
