# Before the lights go out

**EE-011 · Discrete dynamics**

Put $n=2^k$ lights on a ring, each on or off. At every tick a light comes on if it and its clockwise neighbor **differed** at the previous tick. Otherwise it goes off. All lights update together.

The ring always goes dark by tick $n$. Score one point per lit bulb per frame, starting with the initial frame. For eight bulbs, two starts that look quite different have exactly the same future.

~~~text
tick    start A     start B
 0      10110110    01001001
 1      11011011    11011011
 2      01101100    01101100
 3      10110100    10110100
 4      11011101    11011101
 5      01100110    01100110
 6      10101010    10101010
 7      11111111    11111111
 8      00000000    00000000
score      41          39
~~~

Let $p_n$ be the first $n$ bits of $101101101\ldots$, wrapped into a ring. It achieves the highest possible score, by the argument below. Now ban this start and all its rotations.

> **For every $n=2^k\ge4$, does the inverted pattern $\overline{p_n}$ achieve the highest remaining score? From $n=32$ onward, must every tie be a rotation of $\overline{p_n}$?**

The second question needs its own cutoff. On sixteen bulbs there are 48 ways to score 153, only sixteen of which are rotations of the inverse.

## Why it goes dark

Write $S$ for shifting to the next neighbor and add bits modulo two. One tick is $F=I+S$. Squaring cancels the middle terms, so

$$
F^{2^r}=I+S^{2^r}.
$$

At $2^r=n$ the shift is a whole lap. Also, inverting all the lights leaves every neighboring difference unchanged. Thus the score lost by inverting $p_n$ is just twice its initial number of ones minus $n$.

## The unrestricted winner

Write $W(x)$ for the score of a ring and $P_n(j)=W(F^j p_n)$ for the score remaining after $j$ steps. We show that for **every** $j\ge0$ and every start $x$ of length $n$,

$$
W(F^j x)\le P_n(j).
$$

This stronger assertion is convenient because $P_n(j)$ decreases until the lights go out. At size one it is immediate.

**Split the picture into four.** On a ring of size $2m$, let $A,B$ be the even and odd positions of $x$. At the next tick these two halves are $C=A+B$ and $D=B+SA$, using the shift on the smaller ring. Since $F^2=I+S^2$, two ticks advance each half by one tick of its own. Sorting by parity of both position and time gives

$$
W(x)=W(A)+W(B)+W(C)+W(D).
$$

**How the proposed winner splits.** On a ring of size $n$ put $L=I+S+S^2$. The only word with $Lx=0$ is zero. Such a word repeats every three places, hence is constant since $3$ and $n$ are coprime, and a constant one fails the equation. Thus $L$ is invertible. For $p_n$ all cyclic triples have even sum except one, as one sees by checking the wrap at lengths $1$ and $2$ modulo three. So $Lp_n$ is a single lit position, say $e$.

Apply $L^2=I+S^2+S^4$ to $p_{2m}$. The result is $Le=e+Se+S^2e$. Reading its two parities gives a single light and a pair of consecutive lights on the smaller ring, counting modulo two. On each parity the operator on the left acts as the smaller $L$. Therefore $A,B$ are rotations of $p_m$ and $Fp_m$ in some order. Applying $F$ to $Le$ gives $e+S^3e$, one light in each parity, so $C,D$ are both rotations of $p_m$.

**Why no other split does better.** Every even-weight word has a predecessor under $F$. Choose the first bit, then reconstruct the rest successively from the differences. Even parity closes the loop. For a nonzero word, passing to predecessors must eventually give an odd-weight word, since $F^n=0$. A predecessor can only increase the score remaining after any fixed number of steps. It therefore suffices to bound starts of odd weight.

For such a start one of $A,B$ has even weight, so it is itself a successor. By induction its contribution after $r$ smaller ticks is bounded by $P_m(r+1)$. The other three contribute at most $P_m(r)$ each. For the odd starting time $2r+1$, the four contributions instead start with $C,D,FA,FB$ after $r$ smaller ticks. Thus, writing $P=P_m$,

$$
\begin{aligned}
W(F^{2r}x)&\le 3P(r)+P(r+1),\\
W(F^{2r+1}x)&\le 2P(r)+P(r+1)+P(r+2).
\end{aligned}
$$

The split of $p_{2m}$ attains both right sides. This proves the assertion.

## The gap to explain

The first row of $p_m$ has $a_m=(2m+(-1)^j)/3$ ones for $m=2^j$. The even formula above at $r=0$ gives $P_{2m}(0)=4P_m(0)-a_m$. Starting with $P_1(0)=1$, this gives

$$
P_n(0)=\frac{9n^2+5n+(-1)^k}{15},
\qquad W(\overline{p_n})=P_n(0)-(2a_n-n).
$$

The proposed gap is only of order $n$ in a picture containing $n^2$ positions. Near equality in the proof requires several small rings to be near their own optima **at the same time**. Their starts must also satisfy $C=A+B$ and $D=B+SA$.

| Bulbs | Best | Best after the ban | Starts attaining the latter |
| --- | --- | --- | --- |
| 4 | 11 | 9 | 4 |
| 8 | 41 | 39 | 24 |
| 16 | 159 | 153 | 48 |
| 32 | 625 | 615 | 32 |
| 64 | 2,479 | 2,457 | 64 |
| 128 | 9,873 | 9,831 | 128 |
| 256 | 39,407 | 39,321 | 256 |
| 512 | 157,457 | 157,287 | 512 |
| 1,024 | 629,487 | 629,145 | 1,024 |

[The experiment](../dynamics_checks.py) enumerates every start through sixteen bulbs. For 32 it uses the split identity and the measured maxima on sixteen bulbs to skip pairs that cannot reach 615. Rotations count separately.

## Searching larger rings

For sizes 32 through 1,024 the script also uses a recursive search **conditional on the unrestricted bound above**. Keep all starts whose score is within $h_n=\lceil n/3\rceil$ of the maximum, up to rotation. This keeps the proposed runner-up since $2a_n-n\le h_n$. An even-weight start has a predecessor, hence scores at most $P_n(1)=P_n(0)-a_n$. This excludes it because $a_n>h_n$ in this size range.

Rotate an odd-weight start of length $2m$ so that $A$ has odd weight and $B$ even. Then $C,D$ both have odd weight. The four deficits from the bounds $P_m(0),P_m(1),P_m(0),P_m(0)$ for $A,B,C,D$ are nonnegative and sum to at most $h_{2m}$. At least two of $A,C,D$ have deficits at most $\lfloor h_{2m}/2\rfloor\le h_m$. We already have a list of every such smaller ring.

Try every pair from this list with every relative rotation. Knowing $A$ and either $C$ or $D$ determines $B$. Knowing just $C,D$ gives $FA=C+D$, with two possible preimages for $A$. Try both. This exhausts the possibilities at the next size without going through all $2^{2m}$ starts. What would rule out a new near tie at a much larger size?

[Lean](../Dynamics/Lights.lean) proves the power-of-two jump, extinction, the effect of inversion and the split identity. The proof of unrestricted optimality above is a pencil-and-paper argument. The two questions about the remaining starts are separate Lean propositions.

## Related work

The binary update is a case of the Ducci game. Glaser and Schöffl discuss the operator in [Ducci-sequences and Pascal's triangle](https://www.fq.math.ca/Scanned/33-4/glaser.pdf). A related weight problem uses a row that shortens at every step. Brunat and Maureso review that literature in [Steinhaus triangles generated by vectors of the canonical basis](https://math.colgate.edu/~integers/s100/s100.pdf). Here the ends touch and every frame has the same length.

This AI-assisted proposal and its arguments have not undergone independent mathematical review. Novelty and open status remain unverified.

[Back to the collection](../README.md)
