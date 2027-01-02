# Can a short relation predict the crossing width?

**EE-579 · Geometry of numbers**

> **Place p equally spaced marks numbered from zero around a circle. Frame r consists of the chords from rj to (r+1)j modulo p, one for each j = 1,…,p−1. Crossing requires four distinct alternating endpoints. For prime p and 1 ≤ r ≤ (p−3)/2 let s be the least a+b for positive integers a,b with ar+b(r+1) divisible by p. Is there an absolute C such that whenever p > Cs², the largest number of pairwise crossing chords in frame r equals s?**

## Counting multiples

Take $w$ pairwise crossing chords. List their $2w$ endpoints in cyclic order as increasing integers $x_i$, extended by $x_{i+2w}=x_i+p$. The mate of $x_i$ is $x_{i+w}$. For each of the $w$ actual starting endpoints, $a x_i+b x_{i+w}$ is divisible by $p$. These expressions increase strictly and gain $sp$ over a full turn. Hence $w\le s$.

## Why odd sums behave better

For a shortest relation $a,b$ are coprime. Indeed $s<p$ since one may take $b=1$ and solve for the positive representative of $a$, with $a=p-1$ impossible. A common divisor could therefore be cancelled.

On each of the lines $a x+b y=hp$, $0\le h<s$, the ideal diameter starts at $x=(h-b/2)p/s$ and ends at $y=x+p/2$. Round to an integer solution along the line. The errors are at most $b/2$ and $a/2$ since the lattice step is $(b,-a)$.

For odd $s$ the two sets of endpoints alternate with spacing $p/(2s)$. If $p>s^2$, no pair can change order. Like endpoints are even farther apart. Reducing modulo $p$ gives $s$ pairwise crossing chords of the frame, since the line congruence specifies exactly the required endpoint ratio.

For even $s$ the two ideal sets coincide. At 4621 marks the relation has weights $a=23,b=25$. The [width algorithm](bounces-crowds.md) gives 47 despite $4621>2\cdot48^2$.

## Further reading

[Billiards, by Serge Tabachnikov](https://num.math.uni-goettingen.de/~summer/tabachnikov_billiardsbook.pdf) introduces circular billiards and the constant angle of a trajectory in Section 2.1.

[Lean statements and supporting proofs](../Bounces/Slope.lean) · [Reproduce the experiments](../experiments/bounces.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
