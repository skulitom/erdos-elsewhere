# The unluckiest driver

**EE-103 · Random permutations**

> **In uniform random order, n drivers park at the first free space at or above their preference on 0 through n−1. Sorted preferences satisfy pᵢ ≤ i starting at zero. Let D = ∑(i−pᵢ) ≥ 1 and let M be the largest extra distance. For every integer t ≥ 0, is E[max(M−t,0)] at most its value for the D+1 preferences 0,0,1,…,D−1 on D+1 spaces?**

## A different bill

[EE-101](parking-tail.md) adds the charges of all the drivers. Here we charge only the driver with the largest delay. The two bills agree if $2t\ge D$, since two delays strictly above $t$ would use more than the available distance. At $t=0$ the earlier bill is constant. Here the entire question of maximizing the expected peak remains.

At $D=3$, preferences $0,0,0$ give peak two with certainty. For $0,0,1,2$ the probabilities of peaks $1,2,3$ are $2/24,10/24,12/24$. The latter peak has larger expectation, despite being less likely to reach two. The change of street length allows the comparison to use the same total delay even when the original preferences are tightly packed.

## Record gaps

In the comparison list, lay out the arrival times in order of the drivers' preferred positions, using a fixed order for the two zero-preferring drivers. The later of the first two times starts a running maximum. Scan rightward. Whenever a new record occurs, there is a handoff to that driver. The current driver takes the space that the new record wanted. Every skipped driver arrived before the current record and took their own space. At the end use the last space as a final stop. The largest distance between handoffs, including the initial and terminal parts, is the peak.

An equivalent recursion avoids simulating the scan. Let $F(n,t)$ be the probability of peak at most $t$ for the comparison on $n$ spaces. It equals one for $t\ge n-1$. Otherwise conditioning on the last driver gives

$$ nF(n,t)=\sum_{j=\max(2,n-t)}^{n-1} F(j,t). $$

A last arrival preferring zero is disallowed. A last arrival wanting $j-1>0$ travels $n-j$, leaving a smaller comparison on $j$ spaces and lucky drivers to its right. Summing $1-F(n,u)$ for $u\ge t$ gives the expected excess.

## Further reading

[Statistics on ℓ-interval parking functions](https://arxiv.org/abs/2507.07243) studies parking with a limit on how far a car may travel from its preference.

[Lean statements and supporting proofs](../Parking/Peak.lean) · [Reproduce the experiments](../experiments/parking.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
