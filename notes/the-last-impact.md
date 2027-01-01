# The last impact

**EE-204 · Random coalescence**

> **Place unit masses at sites 0 through n−1 and permute the velocities 0 through n−1 uniformly. Masses stick on contact and conserve momentum. If T is the time of the last collision, or zero if there is none, is E[T] at most C √n (1+1/2+⋯+1/n) for an absolute C and every n ≥ 1?**

## How close can two velocities get?

For two colliding blocks of sizes $a,b$ the relative speed is a positive integer divided by $ab$. The [meeting time formula](hurry-to-merge.md) gives an upper bound $ab(a+b)/2\le n^3/8$. This estimate does not require a final single cluster. In Lean we take the maximum of the finite boundary clocks, treating a permanent boundary as contributing zero.

## Six particles

Start with $2,3,4,1,5,0$. The first particle escapes to the left of the other five in their moving frame. The blocks with speeds $3,4,1$ and $5,0$ have mean velocities $8/3$ and $5/2$. Their centers start $5/2$ apart. They do not meet until time 15.

## A family

For $n=4k+2$ with $k\ge 1$, leave one speed $z$ out and make consecutive blocks of sizes $a=2k+1$ and $b=2k$. Their total speed is $S=(2k+1)(4k+1)-z$. For the first block to have sum $u$ with $bu-a(S-u)=1$ we want $a z\equiv 1\bmod (4k+1)$. Choose $z=2$. The two sums must then be $(2k+1)^2-1$ and $2k(2k+1)-1$.

Put speed 2 first. For the right block take $0,4k+1$ and the $k-1$ pairs $(j,4k+2-j)$ for $3\le j\le k+1$. Their sum is exactly $2k(2k+1)-1$. All remaining speeds go to the left block. Order both blocks by decreasing velocity.

Each sticks by time one, since its free positions are then nonincreasing. Before time one even the fastest approach of a suffix of the left block to a prefix of the right has relative speed at most $1/(ab)$, by the decreasing orders. Their centers start at least one apart. Every prefix of the left block also has mean velocity above 2. Thus no contact spoils the construction. The last collision occurs at $ab(a+b)/2=k(2k+1)(4k+1)$, and the combined velocity still exceeds 2.

## Why average?

Two large groups with more typical random velocities might differ in mean speed by order $\sqrt n$. A separation of order $n$ would then take order $\sqrt n$ to close. This informal scale ignores the bias in choosing the final groups and the contribution of almost equal velocities. The harmonic factor in the question allows some room for that tail.

## Further reading

[Inelastic Particle Clusters from Cumulative Momenta](https://arxiv.org/abs/2109.06406) develops the geometry of this model.

[Lean statements and supporting proofs](../Rafts/Tail.lean) · [Reproduce the experiments](../experiments/rafts.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
