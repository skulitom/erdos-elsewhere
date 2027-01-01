# The price of sharing a calendar

**EE-042 · Scheduling inequalities**

> **Three workers have positive quotas adding to N days in a repeating roster with one duty per day. Sum the squares of all cyclic gaps between successive duties of each worker, across all three workers. Can one keep this cost within 2N/5 of the sum of their separate minima, where each worker alone can choose any days?**

## Paying for a collision

A worker with $m$ duties has $m$ gaps summing to $N$. Replacing gaps $x,y$ with $x+1,y-1$ saves $2(y-x-1)$ when $y\ge x+2$. Write $N=mq+r$, with $0\le r<m$. The separate minimum is

$$ L(N,m)=mq^2+r(2q+1). $$

For quotas $(2,3,5)$ these minima are 50, 34 and 20. In `ABCCBACBCC`, A and B achieve their own minima while C gets gaps $1,3,2,1,3$, costing 24. The minimum overall is 108 by exact search. There are only $\binom{10}{2}\binom{8}{3}=2520$ labeled rosters to check.

## Why one half works

Put three equally spaced sets of appointments around a circle, using independent uniform phases. Here each set is evenly spaced within itself and the sizes are the quotas. Read off the labels. In a gap between two successive appointments of a fixed worker, the counts from the other two have the form

$$ \lfloor b/m\rfloor+X,\qquad \lfloor c/m\rfloor+Y, $$

where $X,Y$ are independent Bernoulli variables of means $u,v$, the fractional parts of $b/m,c/m$. Relative to the line interpolating the square function at the two consecutive integers bracketing the mean gap, the expected excess of this gap is

$$ 2\min\{uv,(1-u)(1-v)\}. $$

Indeed when $u+v\le1$, only two upward roundings together incur a penalty of two. For $u+v\ge1$ the symmetric argument counts two downward roundings. In either case the smaller product is at most $1/4$. Summing the interpolating lines gives the separate minima in expectation. Some roster therefore has excess at most $N/2$.

## Verification

Lean proves the adjacent smoothing inequality and checks the displayed roster and baseline. The experiment checks all 2520 ten-day assignments directly. For larger periods it lists subsets by individual excess, discards choices that already exceed the allowed budget and obtains the third set by complementation.

## Further reading

[The Response Time Variability Problem. A Review](https://upcommons.upc.edu/bitstream/handle/2117/6269/The%20Response%20Time%20Variability%20Problem.%20A%20Review.pdf?sequence=1) surveys cyclic scheduling by squared deviations. With fixed quotas, replacing squared gaps by squared deviations shifts all costs by the same constant.

[Lean statements and supporting proofs](../Rosters/Delay.lean) · [Reproduce the experiments](../experiments/rosters.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
