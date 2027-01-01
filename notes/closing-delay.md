# What is the value of seeing one delay?

**EE-322 · Adaptive scheduling**

> **Start at workload W = 0. Using a positive integer a updates W to W+a or max(0,W−a) by a fresh fair coin. Use each of 1,…,n once. For all large n can a policy that observes all past outcomes before choosing the next unused number lower the expected final workload by at least c n compared with every fixed order, for some absolute c > 0?**

## One observation already helps

Use type five first. If the workload rises, follow with $1,2,3,4,6$. If it stays at zero, use $4,1,2,3,6$. Sum the terminal workloads over all 64 coin histories. This policy scores 368. The best fixed permutation, for example $5,3,1,2,4,6$, scores 369.

| Appointments | Best fixed sum | Best adaptive sum |
|---|---:|---:|
| 5 | 141 | 141 |
| 6 | 369 | 368 |
| 7 | 930 | 924 |
| 8 | 2274 | 2254 |
| 9 | 5438 | 5381 |

## Different information, different recursions

For a fixed prefix, keep the whole list of counts at each possible workload. Each choice of the next type transfers this list to a new one. For an adaptive schedule the current workload is known, so optimize separately at each state as in [EE-321](quiet-appointments.md), with zero intermediate charges and the workload itself as the terminal cost. These searches establish small positive gaps. The linear scale is a conjecture about much longer lists.

## Further reading

[Performance of the smallest-variance-first rule in appointment sequencing](https://arxiv.org/abs/1812.01467) compares rules for ordering appointments when service times are uncertain.

[Lean statements and supporting proofs](../Waiting/Closing.lean) · [Reproduce the experiments](../experiments/waiting.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
