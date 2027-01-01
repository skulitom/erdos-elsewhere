# Rotations that make one loop

**EE-122 · Extremal topology**

> **Take a noncrossing matching of 2n cyclically ordered dots and draw a rotated copy on the other side. For odd n divisible by three, must at least εn of the 2n shifts give more than one loop, for some absolute ε > 0?**

## A divisibility obstacle

The nested matching is $a(x)=-1-x$ modulo $2n$. Its shift by $s$ sends $x$ to $2s-1-x$. Alternating one original arch and one shifted arch adds $2s$ to the index. Each loop meets the even dots in one orbit of this translation. The loop count is therefore $\gcd(n,s)$.

For $n$ an odd prime, only $s=0,n$ fail. When three divides $n$, every third shift fails for this pattern.

## More than one rainbow

On 18 dots, concatenate nested groups on 2, 8 and 8 dots. In parentheses the matching is `()(((())))(((())))`. It connects at shifts

$$ 1,2,3,4,6,7,9,11,12,14,15,16,17. $$

It recovers several shifts divisible by three at a cost elsewhere. In particular, the half-turn works. Shifts count with multiplicity even if the matching has rotational symmetries.

Lean labels the rotation by its forward offset. The shift by zero is always among the unsuccessful choices for a matching with at least two pairs.

## Further reading

[Cycles in random meander systems](https://arxiv.org/abs/2011.13449) studies loop counts for several models of paired arch systems.

[Lean statements and supporting proofs](../Meanders/Rotations.lean) · [Reproduce the experiments](../experiments/meanders.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
