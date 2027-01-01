# Direct the collisions

**EE-202 · Inverse dynamics**

> **Put n unit masses at consecutive integer sites. They stick on contact, conserving momentum. Prescribe any order in which the n−1 original gaps must disappear, one at a time. Does an absolute C suffice to realize every order with integer velocities between 0 and n²/8+Cn, allowing repetitions?**

## The director's instructions

Label each gap by the number of particles to its left at the start. Keep its label as the blocks grow. For instance, $3,5,4,1,2$ first glues particles 3 and 4, then particles 5 and 6. The velocities $3,2,5,2,2,0$ realize the full script. See [the boundary clocks](hurry-to-merge.md) for the rule in Lean.

## A quadratic obstruction

Take $n=4m$. First assemble the left half into one block in any fixed order. Next close the $m$ disjoint pairs in the right half, then finish however you like. Those pairs need $m$ distinct positive **integer** speed differences. The first pair collides by time $1/m$. Just before the left half finishes assembling, its last two blocks had initial centers $m$ units apart. Their mean velocities must therefore differ by more than $m^2$.

## Run the film backward

Give the last merger rank 1, the penultimate rank 2 and so on. Start with mean velocity zero at the root. At a split of rank $r$ into left and right children of sizes $a,b$, add $br$ to the parent's velocity on the left and subtract $ar$ on the right. The weighted mean is preserved. The centers meet at time $1/(2r)$.

Why is there no premature collision? At time $t$ take neighboring live blocks $A,B$ in the proposed schedule. Their least common ancestor splits at rank $r$ into children $L,R$ of sizes $a,b$. The two child centers are separated by $(a+b)(1-2rt)/2$. Block $A$ descends by right turns from $L$. At each turn the shift toward the gap is $s(1-2r't)/2$, where $s$ is the size of the sibling and $r'>r$. Thus the total shift is at most $(a-|A|)(1-2rt)/2$. The other side works the same way. The remaining separation is at least $(|A|+|B|)(1-2rt)/2$, positive until the assigned meeting of $L$ and $R$.

Each path picks up at most $(n-1)^2$ in absolute velocity because its sibling sizes sum to $n-1$. Translate every velocity by the same integer to make the minimum zero.

## Further reading

[Inelastic Particle Clusters from Cumulative Momenta](https://arxiv.org/abs/2109.06406) gives a forward description. Here the order of contacts is prescribed.

[Lean statements and supporting proofs](../Rafts/Shapes.lean) · [Reproduce the experiments](../experiments/rafts.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
