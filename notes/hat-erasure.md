# A missing neighbor

**EE-498 · Hat guessing and deletion channels**

> **For every d ≥ 1, does some finite radius r ≥ d admit the following guarantee on every binary hat ring of size at least 2r+1? Each player sees the r hats on either side in clockwise order, omitting their own. An adversary deletes exactly d entries separately from each view and closes the gaps without marking them. All players simultaneously apply one fixed deterministic rule to their surviving strings. At least one player must guess their own hat correctly, for every coloring and every choice of deletions.**

## Erase the divider too

Take the game of [EE-437](hat-fraction.md) and pass each player's view through the deletion operation in [EE-457](trace-double.md). If the full window is `010[1]101`, the player gets `010101` before interference. Deleting the first or the fourth visible bit gives `10101` or `01001`. The player receives no clue about which side lost a bit.

Call a position **protected** when every allowed deletion there leads to the right answer. A ring can be defeated exactly when it has no protected position. The adversary can make a different choice for each player.

## One deletion needs five neighbors on each side

Here is a rule for $r=5$. Interpret the surviving nine bits as a binary number, most significant bit first. For input $j$ return bit $j$ of this integer, starting at the low end with bit zero.

`0xfffefeeefceaeaee00cac8ea00ca008a00caecef00cae8ef008a00cf008800ce08eeccef88eee8ee008a00ef000000ee00cae8ef008fe0ef00ce00cf0000000c`

A word of eleven bits is a directed edge from its first ten bits to its last ten. The middle bit is the hat to be guessed. Assign each ten-bit word a rank between 0 and 20 so that every unprotected edge goes to a higher rank. The experiment computes ranks by repeatedly extending paths. Lean checks the packed rank table against all 2,048 edges and proves the run bound for this graph.

Thus any 21 consecutive players include a protected one. For this particular rule the length cannot be shortened. The word

`000001100011110101100000001010`

contains 20 successive eleven-bit windows, all unprotected. Repeat it on a ring. This asks for a guarantee on short arcs in the spirit of [EE-439](hat-windows.md).

## Why a smaller view fails

Take all primitive periods through length ten, once per rotation. They give 226 tests. Repeat a short period until the ring has enough players. For each period we must choose at least one position to protect.

Two choices with opposite center bits conflict exactly when their visible words have a common subsequence of length $2r-d$. That subsequence could be delivered to both players, forcing the rule to output both bits. Conversely, a conflict-free selection defines the rule on every surviving word needed by those choices. The experiment branches on the period with the fewest remaining choices and checks conflicts by longest common subsequence.

The tests alone rule out $(r,d)=(4,1),(9,2),(14,3),(19,4)$. The short version of the experiment needs only 36, 13, 17 and 19 of the 226 periods respectively. Run `--large` to use all 226.

Ruling out a radius covers smaller ones too. A larger view can simulate a smaller one by trimming the same number of surviving bits at each end. After this trimming every retained bit lies in the smaller view and its length is exactly the required one. The rule in Lean uses periodic words of any positive length, since any such word can be repeated to meet the size condition.

## Further reading

[The hat guessing number of graphs](https://arxiv.org/abs/1812.09752) studies simultaneous guesses on graphs. A single rule here must work for every ring size.

[The Input and Output Entropies of the k-Deletion/Insertion Channel](https://arxiv.org/abs/2202.03024) studies the ambiguity left by deletions in a probabilistic model. The deletions here are adversarial.

[Lean statements and supporting proofs](../Intersections/Hats.lean) · [Reproduce the experiments](../experiments/intersections.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
