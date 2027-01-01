# Someone picks the first arrow

**EE-089 · Vector balancing**

> **Take a nonempty list of vectors in the Euclidean unit disk in the plane, summing to zero. An adversary chooses which occurrence must come first. Can the remaining vectors be ordered so that every partial sum has length at most √2?**

## The second step can decide the scale

Let $m\ge 1$, $t=1/(2m)$ and $a=\sqrt{1-t^2}$. Use one upward arrow $(0,1)$, $m$ copies of $(a,-t)$ and $m$ copies of $(-a,-t)$. All have length one and the total is zero.

Require the upward arrow first. Whichever step comes next, the squared distance from the origin becomes

$$ a^2+(1-t)^2=2-2t=2-1/m. $$

This is attained as the maximum squared distance along the whole walk by alternating the two remaining types. At even numbers of downward steps the horizontal coordinate is zero, and at odd numbers its absolute value is $a$. The vertical coordinate decreases throughout.

## A bound that works for every launch

Apply the planar Steinitz theorem before fixing the starting point. A walk of radius at most $\sqrt5/2$ has diameter at most $\sqrt5$. Rotate its cyclic list to put the designated occurrence first. This translates the old starting vertex of that occurrence to zero and preserves the diameter. The [diameter problem](small-diameter.md) would improve this argument to two.

The experiment treats the two signs as separate types. Even though $a$ may be irrational, all squared distances for this family are rational.

## Further reading

[On the Power of Linear Dependencies](https://www.renyi.hu/~barany/cikkek/steinitz.pdf) records the example behind Bergström’s planar bound. We use that same family with the exceptional vector required to come first.

[Lean statements and supporting proofs](../Arrows/Launch.lean) · [Reproduce the experiments](../experiments/arrows.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
