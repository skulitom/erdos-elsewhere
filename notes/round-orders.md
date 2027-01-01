# Only forward and backward

**EE-093 · Temporal graphs**

> **There are 2^d people, each starting with a different fact. Each round pairs everyone for calls, and each pair shares everything known so far. Do arbitrarily large d admit a successful d-round schedule for which the only orders of these rounds that inform everyone of all facts are the original order and its reverse?**

## The unavoidable second order

If Alice’s fact can reach Bo in the original schedule, Bo’s fact can reach Alice after reversal. Traverse the same calls backward and wait at the same unused times in reverse order. Lean proves this for arbitrary schedules of pairings. Interchanging the two people then proves that reversal preserves complete dissemination.

At minimum time no call can occur twice, by the [unique path argument](four-friends.md). In particular the list of matchings has distinct entries. We can count orders of matchings directly.

## Sixteen people and four orders

| Round | Pairs |
| --- | --- |
| 1 | 0–1, 2–3, 4–5, 6–7, 8–9, 10–11, 12–13, 14–15 |
| 2 | 0–6, 1–7, 2–4, 3–5, 8–11, 9–13, 10–15, 12–14 |
| 3 | 0–2, 1–5, 3–6, 4–7, 8–12, 9–10, 11–14, 13–15 |
| 4 | 0–9, 1–15, 2–12, 3–13, 4–14, 5–10, 6–11, 7–8 |

The four successful orders are $1234$, $3214$, $4123$ and $4321$. The two halves of eight each complete their internal exchange in rounds 1 through 3. Round 4 then matches across the halves. Running the internal rounds backward accounts for one extra order, and reversing both successful lists gives two more.

In the opposite direction, label people with binary strings of length $d$ and let one round flip each coordinate. Every ordering allows a fact to reach its destination by crossing exactly when the current coordinate needs to change.

## Further reading

[Reordered gossip schemes](https://www.sciencedirect.com/science/article/pii/0012365X9400302Y) studies reordering individual calls. In this problem every round stays intact.

[Lean statements and supporting proofs](../Calls/Orders.lean) · [Reproduce the experiments](../experiments/calls.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
