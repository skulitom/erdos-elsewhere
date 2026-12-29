# How many settings?

**EE-007 · Geometric optimization**

A paper cutter has a dial. Set it to $r$ and it splits a rectangle into fractions $r$ and $1-r$ along either dimension. You choose the rectangle and the direction each time. Once the machine is built, you can use only the settings engraved on its dial.

Start with a unit square and keep cutting, one rectangle at a time. All cuts go straight across, parallel to a side. With $n$ rectangles on the table let $d_n$ be their longest diagonal. The score is

$$
\sup_{n\ge1} n d_n^2.
$$

Small scores are good. The factor $n$ compensates for the decreasing size of the pieces. A grid of $n$ equal squares would score two at that stage. The catch is that every intermediate stage counts.

**Can three fixed settings attain the best score possible with an unrestricted dial?**

We identify $r$ with $1-r$, so a setting lies in $[1/2,1)$. The argument below gives a surprisingly narrow choice. Two settings fail, and four work.

## Where the score comes from

Define $A$ and $B$ by

$$
D=3(1+(1-A)^2)=4(A^2+B^2)=5(A^2+(1-B)^2),
$$

where $0.69<A<0.70$ and $0.58<B<0.59$. Numerically,

$$
A\approx0.69391111249136,\quad B\approx0.58202678052922,\quad D\approx3.281071221169.
$$

To see there is exactly one such pair, write $D(x)=3(1+(1-x)^2)$ and $B(x)=1/2+D(x)/40$, the latter forced by the last two equalities. The function $4(x^2+B(x)^2)-D(x)$ changes sign from negative to positive across the indicated interval. It is strictly increasing there since its derivative is $8x+(B(x)/5-1)D'(x)>0$.

Suppose a strategy keeps its score at most $D$. Split the square into strips of widths $a$ and $1-a$ with $a\ge1/2$. At three pieces the wider strip cannot still be intact, since $3(1+a^2)\ge15/4>D$. At four pieces no full-height rectangle can remain. Thus the next two cuts after the initial division must have split the heights of the wider and then the narrower strip.

Let $b\ge1/2$ be the larger height fraction in the wide strip. At five pieces at least one of its two children remains. The stages with three, four and five pieces force, respectively,

$$
3(1+(1-a)^2)\le D,\qquad 4(a^2+b^2)\le D,\qquad
5(a^2+(1-b)^2)\le D.
$$

The first gives $a\ge A$. The last two then give both $b\le B$ and $b\ge B$, forcing $b=B$ and $a=A$. Thus every qualifying dial needs both settings, and no strategy can beat $D$ even with a free choice of ratios.

## Why two settings fail

Suppose the only settings are $A,B$. Going from four to five pieces, the large $A$ by $B$ rectangle must be cut. Its sibling of size $A$ by $1-B$ must be cut next since its squared diagonal is $D/5$.

Look at the six pieces now on the table. The larger child of the narrow strip has squared diagonal at least $(1-A)^2+B^2>D/8$. What happened to the two children of the large $A$ by $B$ rectangle?

- If the cut shortened the side $B$, both squared diagonals are at least $A^2>D/8$.
- If it shortened the side $A$ using setting $A$, the larger child has squared diagonal $A^4+B^2>D/6$. This already fails at six pieces.
- If it shortened the side $A$ using setting $B$, both squared diagonals are at least $B^2+A^2(1-B)^2>D/8$.

In the surviving cases three rectangles need a cut before the eight-piece test. Only two cuts remain. The comparisons above follow even from the coarse bounds on $A,B$ and $D<3.3$.

## How four settings work

Use $A$, $B$, $C=13/25$ and the half setting. The first 34 cuts use this sequence, read left to right.

~~~text
ABCBBCBCBCCCCCCCBBBBBBBCBBBBBBBCCC
~~~

For reproducibility, store an upper bound for each side length. Choose the tile with the largest sum of squared upper bounds, breaking ties by earliest creation. Split its longer stored dimension, putting the larger child first. The exact rational rounding rules are in [settings_check.py](../settings_check.py). They use

$$
0.693911112491360<A<0.693911112491361,
$$

checked by the two signs of the increasing function above. Bound each child separately using the upper endpoint for its own fraction. This gives a definite schedule even if rectangles have almost equal diagonals. The bounds follow the corresponding physical sides when they are reordered.

At three, four and five pieces the critical tiles are the ones in the defining equations for $D$. The script checks their identities and bounds every other score before stage 35 by $3.28$ using rational arithmetic.

### An infinite schedule from 35 tiles

Turn each of the 35 tiles into four half-size copies. Bisect the longer stored side, then bisect the other dimension of each child. These 105 cuts can be interleaved. If the stored sides of a tile are $a\ge b$, its three cuts have squared-diagonal bounds

$$
a^2+b^2,\qquad a^2/4+b^2,\qquad a^2/4+b^2.
$$

Sort all 105 numbers in decreasing order $e_1,\ldots,e_{105}$ and perform the corresponding cuts in that order. Parents always precede children. At the end we have four scaled copies of the initial 35-tile collection, so we can repeat indefinitely.

In repetition $j=0,1,\ldots$, perform event $i$ on all $4^j$ copies before starting event $i+1$. During that block there are at most $(35+i)4^j$ tiles. Unfinished tiles awaiting cuts have squared diagonals at most $e_i/4^j$. Completed quarter tiles have squared diagonals at most $e_1/4^{j+1}$. Therefore a single finite check covers **every** later stage,

$$
\max_{1\le i\le105}(35+i)\max(e_i,e_1/4)<3.274<D.
$$

Run `python settings_check.py` to verify that inequality and the initial schedule. This uses exact fractions. The displayed decimals printed at the end just summarize the enclosures.

The unresolved choice is particularly concrete. Can a single third setting, together with $A$ and $B$, do the jobs of both $13/25$ and $1/2$? A different schedule is allowed.

## Related work and status

[Kakutani’s Splitting Procedure in Higher Dimension](https://rendiconti.dmi.units.it/volumi/39/07.pdf) studies refinement in the unit cube. Smilansky studies [tile statistics in random Kakutani partitions](https://arxiv.org/abs/2108.05956). Here each individual cut counts, and the question constrains the number of ratios available over an infinite run.

[Settings.lean](../Cuts/Settings.lean) defines the infinite scheduling question and proves the piece count change, the relation between the parameters, the forced ratios from the three inequalities, the deadline comparisons and the scaling identity. The geometric deductions and the Python certificate have separate roles in the argument. The entire schedule has not been formalized in Lean.

This AI-assisted candidate and the proposed arguments need independent review. Novelty and open status are unverified.

[Back to the collection](../README.md)
