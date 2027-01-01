# One ramp against them all

**EE-378 · Extremal isotonic regression**

> **Take n steps of ±1, equally many of each, starting at height zero. For a set S of open interior times, take the least concave majorant of the points at S and both endpoints. Its score is the sum of horizontal length times squared slope over its segments. Over balanced walks with positive best single-time score, does the largest ratio of the all-open score to the best single-time score differ from (log n)/2 by a bounded amount for all even n ≥ 2?**

## A tent through one point

At an interior time $j$ with height $h>0$ the majorant through that point and the endpoints has two slopes. Its [delay score](ramp-variance.md) is

$$ h^2/j+h^2/(n-j)=nh^2/(j(n-j)). $$

Nonpositive heights give zero. If the best single score is $B$, every height is at most $\sqrt{Bj(n-j)/n}$. Near either end this envelope has successive differences about $\sqrt B/(2\sqrt j)$ at distance $j$ from that end. Squaring and adding both ends suggests $(B/2)\log n$.

## Sixteen stages

For `+-+-++-+-+--+-+-`, the majorant touches at times $0,1,6,10,15,16$, ignoring redundant collinear contacts. The score is $1+1/5+0+1/5+1=12/5$. The best single ramp gives $16/15$, a ratio of $9/4$. The lower-bound challenge for large $n$ is fitting a walk of unit steps beneath the envelope without losing much of its squared-slope sum.

## Further reading

[Distribution-free properties of isotonic regression](https://arxiv.org/abs/1812.04249) connects monotone fitting to hulls of random walks.

[Lean statements and supporting proofs](../Ramps/Leverage.lean) · [Reproduce the experiments](../experiments/ramps.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
