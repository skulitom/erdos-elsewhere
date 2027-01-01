# Random lanes and the spread of delay

**EE-377 · Traffic equilibria**

> **Take n steps of ±1, equally many of each, starting at height zero. For a set S of open interior times, take the least concave majorant of the points at S and both endpoints. Its score is the sum of horizontal length times squared slope over its segments. Choose the balanced walk uniformly for n = 2m and open every interior time. Does the variance of the score minus 3 log n converge to a finite limit as m grows, using natural logarithms?**

## Two lanes and a common destination

One unit of traffic chooses an upper or lower lane. Each of $n$ stages has one link costing its own flow and another costing one. A plus puts the flow-dependent link on top, a minus puts it below. An open ramp lets traffic switch from top to bottom for free, with no return. Thus the top flows $x_i$ are nonincreasing and may drop only at ramps.

At equilibrium the used routes minimize travel time given the flows. Integrating each link cost from zero to its flow gives a potential whose derivative along any transfer is the difference in route costs. Since the potential is convex, its minimum describes equilibrium. Here it reduces, up to scaling and constants, to fitting the signs by nonincreasing $2x_i-1$.

Pool consecutive blocks whose slopes increase. This least-squares fit is the slope of the upper hull at the open times. Each stage contributes $x_i^2+1-x_i=3/4+(2x_i-1)^2/4$ to total delay. Without ramps the fit is zero for a balanced walk. The score is therefore four times the additional delay.

## The first distribution

The six walks of length four give scores $0,0,4/3,4/3,2,4$, with variance $149/81$. A logarithmic term is suggested by the following heuristic. A long block of independent signs has squared displacement divided by length with second moment near three. Random hulls have contributions on many length scales. Conditioning on a bridge and the dependence among blocks both matter for the constant term.

## Further reading

[Wardrop equilibrium and Braess’s paradox for varying demand](https://arxiv.org/abs/2310.04256) discusses traffic equilibria and the cost of opening routes.

[Distribution-free properties of isotonic regression](https://arxiv.org/abs/1812.04249) connects monotone fitting to hulls of random walks.

[Lean statements and supporting proofs](../Ramps/Variance.lean) · [Reproduce the experiments](../experiments/ramps.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
