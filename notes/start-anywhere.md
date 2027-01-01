# Start anywhere

**EE-095 · Fault tolerance**

> **There are 2^d people, each starting with a different fact. Each round pairs everyone for calls, and each pair shares everything known so far. A schedule of d+1 rounds still informs everyone of all facts after any one round is deleted. If all rounds are used, must every cyclic shift of the schedule also inform everyone?**

## What a spare round buys

Any one round may be moved to another place. Delete it, run the successful remaining schedule in its original order, and insert the extra calls at the new position. A fact can simply wait during them. Lean proves the path statement behind this reasoning. Moving the first or last round across the whole list gives the two one-step rotations.

For a family satisfying the hypothesis, label people by $d$ bits, $d\ge1$. Use one round to toggle each digit in turn, then one final round to toggle all digits at once. If digit $j$ was omitted, use the final round if necessary to correct digit $j$ and arrange the other digits accordingly in the earlier rounds.

## Why ask about a cyclic shift?

Here is a less symmetric example.

| Round | Pairs |
| --- | --- |
| 1 | 0–1, 2–3, 4–5, 6–7, 8–12, 9–13, 10–15, 11–14 |
| 2 | 0–5, 1–4, 2–6, 3–7, 8–10, 9–14, 11–13, 12–15 |
| 3 | 0–3, 1–7, 2–5, 4–6, 8–13, 9–12, 10–11, 14–15 |
| 4 | 0–8, 1–9, 2–10, 3–11, 4–12, 5–13, 6–14, 7–15 |
| 5 | 0–14, 1–10, 2–9, 3–12, 4–11, 5–15, 6–8, 7–13 |

Every single deletion succeeds. Yet the orders $14253$, $15243$, $34251$ and $35241$ fail. The other 116 permutations succeed, including every cyclic rotation.

## A constraint on successful designs

Delete the last round. From any source there is exactly one path to each destination after $d$ rounds, by the [doubling argument](four-friends.md). Restoring the last round gives exactly two paths to each destination. Now choose any round. Exactly one of those two paths waits during it, since the schedule with that round deleted again has exactly one path per destination. So the two paths use complementary sets of rounds. In particular, the path that crosses at every round must return to its source.

## Further reading

[On Gossiping with Faulty Telephone Lines](https://epubs.siam.org/doi/10.1137/0608036) studies unreliable calls. Here the assumed fault removes a full round, and the question concerns running all rounds in cyclic order.

[Lean statements and supporting proofs](../Calls/Backup.lean) · [Reproduce the experiments](../experiments/calls.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
