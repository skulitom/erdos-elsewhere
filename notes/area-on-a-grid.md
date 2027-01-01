# A change at seven

**EE-225 · Log-concavity**

> **Let cₙ(a) count step words with n occurrences each of E, W, N, S and signed area a, calculated by adding x on upward steps and subtracting x on downward steps. For every n ≥ 7 and integer |a| < n², is cₙ(a)² ≥ cₙ(a−1)cₙ(a+1)?**

## A signed area

Read a word of steps E, W, N, S on the square grid starting at the origin. For an upward edge add the current horizontal coordinate, for a downward edge subtract it. Horizontal edges contribute zero. This is $\oint x\,dy$, so opposite orientations cancel and a square traversed twice can count twice.

Let $D(e,w,u,d,a)$ count words with these directional counts and area $a$, allowing open paths in the recursion. A last north step contributes $e-w$, and a last south step contributes $w-e$. Thus each entry comes from at most four shorter entries. The Lean function carries the remaining length explicitly, and the experiment tabulates all areas at once.

For a closed walk with $h$ east steps and $v$ north steps the horizontal range is at most $h$. The difference between the two vertical sums has magnitude at most $hv$. The rectangle attains both extremes. Reversing the traversal negates the area.

## A profile with a kink

With two steps of each kind the counts at nonnegative areas are

| Area | 0 | 1 | 2 | 3 | 4 |
| --- | ---: | ---: | ---: | ---: | ---: |
| Count | 992 | 544 | 180 | 32 | 8 |

They decrease, but $32^2<180\cdot8$. For $n=6$ the counts around area 31 are $14736,6048,2520$, giving a smaller relative failure. From $n=7$ onward in the tested range the inequalities all hold. The question asks about the full range, including near the endpoints where a continuous approximation may be poor.

## Further reading

[Statistics of two-dimensional random walks, the cyclic sieving phenomenon and the Hofstadter model](https://arxiv.org/abs/1504.05989) studies the distribution at prescribed step counts.

[Lean statements and supporting proofs](../Footprints/Concave.lean) · [Reproduce the experiments](../experiments/footprints.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
