# Listen to the copper

**EE-199 · Reliability and conductance**

> **Take two series-parallel networks of n independent switches, each switch used once. Suppose the networks have the same connection probability for every common closing probability p. With every switch replaced by a unit resistor, is the sixth power of the larger effective conductance at most n times the sixth power of the smaller?**

## Test the same diagram two ways

[EE-132](hidden-routes.md) counted minimal routes behind a reliability curve. [EE-185](one-broken-wire.md) read the current under unit voltage. Here we compare the current in networks indistinguishable by reliability.

Let $x$ denote one switch, $S$ series and $P$ parallel. Each occurrence uses fresh leaves, including repeated occurrences of the same abbreviation. In series, probabilities multiply and resistances add. In parallel, failure probabilities multiply and conductances add.

## Thirteen switches

Define the following pieces.

$$
D=S(x,x),\quad Y=P(x,D),\quad Z=P(x,Y),\quad H=P(x,Z).
$$
$$
A=S(x,P(x,x)),\qquad B=S(x,P(x,P(x,x))).
$$

Compare $L=S(H,P(x,S(Y,Z)))$ with $U=P(D,P(A,S(x,P(A,B))))$. Both have the same reliability polynomial, whose first nonzero terms are $3p^2+4p^3-6p^4$. Lean verifies the full identity. Their conductances are $217/174$ and $305/174$. In particular $(305/217)^8>13$.

## Why amplification matters

Replace every switch of $L$ by a fresh copy of $L$, and do the analogous operation for $U$. The reliability polynomial is composed with itself. All leaf conductances are multiplied by the same factor within each network, so each total conductance squares. Iteration keeps the two reliability curves equal while amplifying the discrepancy. The experiment groups exact polynomial coefficients and keeps both extreme conductances at each entry.

## Further reading

[The Synthesis and Analysis of Stochastic Switching Circuits](https://arxiv.org/abs/1209.0715) studies realization of connection probabilities.

[Explicit Rayleigh's Principles for Resistive Electrical Networks](https://arxiv.org/abs/2411.02111) discusses how voltages and resistances change under deletion of edges.

[Lean statements and supporting proofs](../Homecoming/Copper.lean) · [Reproduce the experiments](../experiments/homecoming.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
