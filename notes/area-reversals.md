# How often can area change sign?

**EE-303 · Discrete heat flow**

> **Pick a closed list of n ≥ 3 corners of [−1,1]² with repetitions. In every round all vertices move to the midpoints with their successors. Do there exist fixed positive integers C,d such that for every k ≥ 1 some list with n ≤ C k^d has k sign changes of signed area by round n², ignoring zeros?**

## A small double reversal

Take the columns below as the successive corners, reading a plus as $1$ and a minus as $-1$.

```text
x   +--+-+-+
y   -+-+--+-
```

Multiply twice the signed area by $4^t$. Its values at rounds 0, 2 and 5 are $4,-4,16$. The convex hull can only shrink but the signs of the different loops need not agree.

## A restriction from the spectrum

Pair the conjugate Fourier frequencies. The area sequence is a real linear combination of $\cos^{2t}(\pi j/n)$ for $1\le j<n/2$. The constant mode and the alternating mode, when present, contribute zero. A nonzero combination of $r$ distinct positive exponentials has at most $r-1$ real zeros. Divide by the slowest term, differentiate and use Rolle's theorem inductively. Thus $k$ changes require $n\ge 2k+3$.

Prescribing the coefficients freely would miss the central restriction. They must come from two sign lists. The experiment checks longer witnesses by exact integer convolution, including alternating signs at rounds $0,1,6,9,74,150$ on eighty vertices.

## Further reading

[Schwartz, The Projective Heat Map](https://www.math.brown.edu/reschwar/Papers/heat2.pdf) introduces the midpoint iteration and its Fourier analysis before developing a projective analogue.

[Lean statements and supporting proofs](../Chasing/Reversals.lean) · [Reproduce the experiments](../experiments/chasing.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
