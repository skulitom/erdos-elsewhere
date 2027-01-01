# One flash per tick

**EE-198 · Pursuit and incidence geometry**

> **On a ring of n ≥ 2 sites a runner occupies a+vt modulo n at integer time t, with both the start a and speed v unknown. Can one fix at most 2n−1 successive flashes, one site per tick starting at time t = 0, that guarantee a sighting for every integer a and v?**

## A moving target with a fixed speed

[EE-165](runners-on-time.md) watched several speeds at once. [EE-173](resting-firefly.md) lit only one site each night. Keep the one-site limit and require the runner to choose a single speed for the whole film.

For a fixed $v$, flashing site $b_t$ at time $t$ catches exactly the starting residue $b_t-vt$. The union of these residues must be the full ring for each speed.

## A prime-sized shortcut

Watch site zero for $n$ ticks, then visit $1,2,\ldots,n-1$ in order. At prime $n$ every nonzero speed visits zero within the first $n$ ticks. The moving flash then finds any stationary runner. For six sites start at 2 with speed 3. The first six positions alternate 2 and 5. In the second part the runner still avoids each flash.

Yet ten flashes suffice for six sites.

```text
0 0 0 1 0 2 3 4 3 5
```

To find the minimum, normalize the first two flashes to zero by subtracting a function $u+wt$ from every observation. This just permutes the possible starts and speeds. Track the covered starting sites separately for each speed. If the remaining time cannot cover even one speed's missing sites, discard that prefix.

## Further reading

[A new lower bound for the size of an affine blocking set](https://arxiv.org/abs/1804.09511) studies point sets meeting every affine line. At prime sizes the flash pattern has an extra time constraint.

[Lean statements and supporting proofs](../Homecoming/Beacon.lean) · [Reproduce the experiments](../experiments/homecoming.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
