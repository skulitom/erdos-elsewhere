# A little below the ceiling

**EE-433 · Sequential facility location**

> **Begin with the single gap 1. At each step split any gap into two positive parts in place. At n gaps gᵢ write Aₙ = n∑gᵢ² and C = 1/(2 log²2), with natural logarithms. Is 7/(288 log²2) the greatest attainable liminf of n²(C−Aₙ) over infinite splitting schedules?**

## The road interpretation

Keep a stop at each end of a road of length one and add one stop at a time. The integral of the distance to the nearer endpoint of a gap $g$ is $g^2/4$. For $n$ gaps the optimum with complete freedom to reposition the stops is $1/(4n)$. Thus $A_n$ measures the factor paid for the current layout.

## A queue of logarithms

Label the first gap 1. Split label $i$ into $2i$ and $2i+1$, always choosing the smallest available label. Give label $i$ length

$$ g_i=\log((i+1)/i)/\log 2. $$

Products telescope, so the lengths add up correctly. With $n$ gaps the labels are $n$ through $2n-1$. On $[1,2]$ the function $f(x)=1/(x\log 2)$ has cell averages $ng_i$ on the equal mesh of width $1/n$. The integral of its square is $C$.

The difference $C-A_n$ is the integrated squared error of those averages. The usual first-order expansion on each small cell suggests $n^2(C-A_n)\to\int_1^2 (f')^2/12=7/(288\log^2 2)$. Can a different schedule gain more at every sufficiently late stage?

## Further reading

[Inserting Points Uniformly at Every Instance](https://www.jaist.ac.jp/~t-asano/papers/teramoto.pdf) considers sequential insertion on an interval.

[Greedy vector quantization](https://arxiv.org/abs/1409.0732) studies the error of growing finite codebooks.

[Lean statements and supporting proofs](../Stops/Slack.lean) · [Reproduce the experiments](../experiments/stops.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
