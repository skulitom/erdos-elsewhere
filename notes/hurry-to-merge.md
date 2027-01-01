# No two collisions at once

**EE-201 · Ballistic aggregation**

> **At sites 0 through n−1 place unit masses with velocities 0 through n−1 in some order. Colliding masses stick and conserve momentum. For all sufficiently large n, can they form a single mass by time 1+C/n for an absolute C, with all n−1 mergers at distinct times?**

## A race with a speed limit

At positions $0,\dots,n-1$ put unit masses with constant initial velocities $v_i$. When particles meet, glue them together and conserve momentum. Simultaneous contacts count at the instant they occur. If two boundaries disappear at the same time, the run does **not** qualify.

Even if ties are allowed, the whole row cannot meet before time 1. The final center must be $(n-1)(1+t)/2$. The leftmost particle travels no faster than $n-1$. In fact at $t=1$ all particles must have been sent in reverse speed order. For every $k$ the first $k$ free positions $i+v_i$ must average at least $n-1$. Their velocities then need the largest possible sum of $k$ distinct speeds, fixing every prefix.

## A clock for each boundary

A block moves at the average of its members' free positions. At time $t$, replace adjacent blocks whose averages are in decreasing order **or equal** by their union until the averages are strictly increasing. These are the sticky clusters. One way to see this is to draw the lower convex hull of the partial sums of free positions. Its sides are blocks, with collinear consecutive sides joined. An interior point of a side cannot come back as a corner, since the height difference from its chord is affine in time and was strictly negative at time zero. When sides merge, their new slope is just the mass-weighted mean.

A boundary survives exactly when a straight supporting line at that partial sum can have more than one slope. Equivalently every interval ending just left of the boundary has strictly smaller average than every interval starting on its right. For lengths $a,b$ and velocity sums $u,v$, the equality time is

$$\frac{ab(a+b)}{2(bu-av)}$$

when the denominator is positive. Take the earliest such time. A zero denominator in Lean records infinity.

## Nine particles

The velocities $8,7,4,5,6,2,3,1,0$ give successive mergers at

$$1/4,\ 1/3,\ 1/2,\ 3/5,\ 3/4,\ 15/16,\ 15/13,\ 9/7.$$

An exhaustive check gives fastest qualifying times $3,2,5/3,3/2,15/11,9/7$ for sizes four through nine. Can one keep the delay on the scale of one particle spacing divided by the largest speed?

## Further reading

[Inelastic Particle Clusters from Cumulative Momenta](https://arxiv.org/abs/2109.06406) explains the convex hull description of clustering.

[Lean statements and supporting proofs](../Rafts/Hurry.lean) · [Reproduce the experiments](../experiments/rafts.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
