# Five bunches of marks

**EE-501 · Extremal geometric probability**

> **Put n ≥ 3 distinct marks at integer sites on a loop of any integer circumference m ≥ n. A triple scores if cutting at its three marks gives lengths forming an acute triangle. Is the largest score over all such loops attained by five tight bunches at equal intervals, with sizes as equal as possible? More precisely, for n = 5q+r, 0 ≤ r < 5, is it 5q³ + 3rq² + uᵣq + vᵣ with u = (0,0,2,5,9) and v = (0,0,0,1,2)?**

## A loop of thread

The triangle's sides are the **lengths of thread**. The chords joining the marks do not enter. For gaps $a,b,c$, success means

$$ 2\max(a,b,c)^2<a^2+b^2+c^2. $$

This also rules out degenerate triangles. Place one mark at each of five equally spaced positions. The successful triples have gaps $1,2,2$ in units of a fifth of the perimeter. Number the positions cyclically. With bunch sizes $w_0,\ldots,w_4$, their contribution is

$$ \sum_{i=0}^4 w_iw_{i+1}w_{i+3}. $$

Start with $q$ in each bunch and give the first $r$ positions in the order $0,3,1,2,4$ one more each. Expansion gives the question's formula. The construction uses distinct sites. Space the centers by $100n$ and place each bunch at consecutive sites starting at its center. Each good gap changes by at most $n$. Even $201^2<199^2+99^2$. All other triples have a gap longer than half the perimeter.

For ten marks put two at each of five centers. Every choice of a good trio of centers lifts to eight triples. Three bunches of sizes $4,3,3$ give only 36. Compare the area objective in [EE-502](loop-area.md).

## Reducing a search

Temporarily allow several marks at one site. Repeated locations in a triple cannot score. If a pair of occupied sites never occurs together in a successful triple, its two weights can be combined at the more profitable site without decreasing the score. The objective is linear along this transfer.

In the resulting support every pair occurs in a success. In particular there are no antipodal pairs. For each consecutive pair there must be a mark strictly inside the opposite arc between its antipodes. Otherwise no third mark works. These arcs are disjoint, so the marks and their antipodes alternate. The support has odd size since half a turn exchanges the two kinds of point.

Double the coordinates. The successive distances along one half-turn sum to $m$, repeat on the next half-turn and have the parity of $m$. For two adjacent distances $x,y$, the original consecutive pair has only one possible partner, with required pieces $x+y,m-x,m-y$ in doubled units. Test that condition during enumeration and then test all pairs.

Through circumference 80, the surviving supports with any success have either three points or five. On five points the alternation implies exactly two other marks lie clockwise within a half-turn of each mark. The only possible triples around the center have cyclic index gaps $1,2,2$, and all five score. A single triangle on three points can also be represented by making two pentagon weights zero. Checking the integer weights through total 40 suffices for the stated finite upper bound. The reduction does not require the original marks to have weights.

## Further reading

[Things to do with a broken stick](https://arxiv.org/abs/1009.0890) studies random breaks and triangle data. Here the experimenter chooses the possible cut sites.

[Lean statements and supporting proofs](../Loops/Five.lean) · [Reproduce the experiments](../experiments/loops.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
