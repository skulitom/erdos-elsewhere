# One start for every grid

**EE-003 · Real analysis**

Imagine measuring the mean height of a circular trail. On the first lap, take a single reading at the start. On the second lap, add a reading halfway around. On each subsequent lap, add a reading midway between every two consecutive readings. How accurately can you estimate the mean on *every* lap if you get to inspect the trail before choosing your start?

## The question

Normalize the circumference to one. Let $f$ be a real, 1-periodic, 1-Lipschitz function and write $\mu=\int_0^1 f(s)\,ds$. For $n$ equally spaced readings starting at $t$, define

$$
E_n(t)=\sum_{j=0}^{n-1} f(t+j/n)-n\mu.
$$

The error in the sample mean is $|E_n(t)|/n$. Every $E_n$ is continuous and has mean zero, so each grid admits an exact start. The challenge is to use the same start throughout.

**What is the smallest constant $C$ for which every trail admits a start $t$ satisfying the following bounds?**

$$
|E_{2^k}(t)|\le C \qquad \text{for every integer } k\ge 0.
$$

Let $C_m$ denote the sharp constant for just the first $m$ grids, with $0\le k<m$. **Does $C_m=C$ for some finite $m$?** For fixed $f$ the sets of starts meeting increasingly many bounds are nested and closed on the circle. Compactness therefore gives $C=\sup_m C_m$.

The arguments below give

$$
C_2=\frac{4-\sqrt 7}{18}
<\frac{19}{250}\le C_3\le C\le\frac{4}{25}.
$$

In particular, the four-point grid already forces a larger error than the first two grids alone.

## Two grids

Subtract $\mu$ from $f$ so that it has mean zero. Set $L=1/2$ and split the two heights half a lap apart into their average and half-difference,

$$
U(t)=\frac{f(t)+f(t+L)}2,\qquad
V(t)=\frac{f(t)-f(t+L)}2.
$$

Then $U(t+L)=U(t)$, $V(t+L)=-V(t)$, and $\int_0^L U=0$. Both functions are absolutely continuous, with

$$
|U'|+|V'|=\max\bigl(|f'(t)|,|f'(t+L)|\bigr)\le 1
$$

almost everywhere. The two starts $t$ and $t+L$ have the same error $E_2=2U$ and first readings $U+V$ and $U-V$. Choosing the better start gives a maximum absolute scaled error of

$$
M(t)=\max\bigl(2|U|,\ \bigl||V|-|U|\bigr|\bigr).
$$

Suppose $b=\min_t M(t)>0$. Since $V$ changes sign after half a lap, we can rotate the trail to make $V(0)=V(L)=0$. After possibly negating $f$, we have $U(0)=U(L)\ge b/2$.

Wherever $|U|<b/2$, the inequality $M\ge b$ forces $|V|\ge b+|U|$. Let $a$ and $z$ be the infimum and supremum of the set of $t$ in $[0,L]$ with $U(t)<b/2$. This set is nonempty by the mean of $U$. At both boundaries $U=b/2$, so continuity gives $|V|\ge 3b/2$ there. Since $V$ is 1-Lipschitz, $a\ge 3b/2$ and $L-z\ge 3b/2$.

Between $a$ and $z$ the drop of $U$ below $b/2$ is at most $\min(t-a,z-t)$. This triangle has area $(z-a)^2/4$, so

$$
0=\int_0^L U\ge \frac{bL}{2}-\frac{(L-3b)^2}{4}.
$$

Using $3b\le L=1/2$ gives $b\le (4-\sqrt7)/18$. The next construction attains this bound.

## A trail that forces a third grid

We use one family of trails for both lower bounds. For $0\le t\le L$, put $x=\min(t,L-t)$, $r=3b/2$ and $T=\max(0,d-|x-r|)$. Define

$$
U(t)=b/2-\max(0,x-r)-T,\qquad
V(t)=\min(x,r)-T.
$$

Extend by $U(t+L)=U(t)$ and $V(t+L)=-V(t)$, then set $f=U+V$. For the two choices below, $0\le d<r$ and $r+d<1/4$. On each linear piece exactly one of $U,V$ moves at unit speed and the other stays constant. Thus $f$ is 1-Lipschitz. The two triangular peaks of $T$ each subtract area $d^2$ from $U$, giving

$$
\int_0^L U=\frac b4-\left(\frac14-r\right)^2-2d^2.
$$

**Two grids.** Take $b=(4-\sqrt7)/18$ and $d=0$. The displayed integral vanishes, so $f$ has mean zero. For $x\le r$ we have $E_2=b$. For $x>r$ we have $V=r$, so whenever $|U|<b/2$, both $|U+V|$ and $|U-V|$ exceed $b$. This proves the matching lower bound for $C_2$.

**Three grids.** Take

$$
b=\frac{19}{250},\qquad d=\frac{\sqrt{63}}{500},\qquad r=\frac{57}{500}.
$$

Again the integral vanishes. In this example the four-point error covers a short stretch where both earlier errors can be small. We check both starts $t$ and $t+L$ at once.

- For $x\le r-d$, we have $E_2=b$.
- For $r-d\le x\le r$, shifting by $1/4$ changes the folded coordinate $x$ to $1/4-x\ge r+d$. Hence $E_4=2U(t)+2U(t+1/4)=8b-1/2-2d>b$, since $d<0.016$.
- For $r\le x\le r+d$, we have $U=b/2-d>0$ and $V\ge r-d=b+|U|$. Thus both first readings have magnitude at least $b$.
- For $x\ge r+d$, we have $V=r$. Either $|E_2|\ge b$ or $|U|<b/2$ and both first readings have magnitude greater than $b$.

Every start therefore incurs an absolute scaled error of at least $19/250$ on one of the first three grids.

## One start for all the grids

The key estimate bounds the total squared error averaged over all starts. Write $\widehat f(h)=\int_0^1 f(t)e^{-2\pi iht}\,dt$. Summing the translates cancels every frequency except multiples of $n$, and centering cancels the constant term. Parseval's identity and the nonnegativity of the sums give

$$
\begin{aligned}
\int_0^1\sum_{k\ge0}|E_{2^k}(t)|^2\,dt
&=\sum_{h\ne0}|\widehat f(h)|^2\sum_{2^k\mid h}4^k\\
&\le \frac43\sum_{h\ne0}h^2|\widehat f(h)|^2\\
&=\frac{1}{3\pi^2}\int_0^1|f'(t)|^2\,dt
\le \frac{1}{3\pi^2}.
\end{aligned}
$$

Here the inner sum is geometric with largest term at most $h^2$. The derivative identity follows by integration by parts and Parseval, since $f$ is absolutely continuous with $|f'|\le1$ almost everywhere.

Set $b=4/25$. Call a dyadic grid active if some start gives $|E_n|>b$. The rescaled function $g_n(u)=E_n(u/n)$ is 1-periodic, 1-Lipschitz and has mean zero. Because $E_n$ repeats every $1/n$, the values of $g_n$ and $E_n$ have the same distribution over a unit period.

For each active grid, follow the two arcs of the unit circle from a zero of $g_n$ to a point where $|g_n|>b$. On each arc stop when $|g_n|$ first reaches $b$. Over the last length $b$ before this stop, its magnitude is at least $b-s$ at distance $s$ back from the stop. These two disjoint stretches, up to endpoints, give

$$
\int_{\{|E_n|\le b\}} |E_n(t)|^2\,dt
\ge 2\int_0^b(b-s)^2\,ds=\frac{2b^3}{3},
$$

where the integral on the left is over a unit period.

If at least three grids are active and every start violates a bound, the terms exceeding $b$ in magnitude contribute at least $b^2$ to the total squared integral. The portions at or below $b$ contribute at least $3\cdot 2b^3/3$ more. This contradicts the estimate above because

$$
b^2+2b^3=0.033792>\frac{1}{3\pi^2}.
$$

With no active grids every start works. With one we can choose an exact start for it. For two active grids of sizes $n<m$, there are two cases.

- If $m\ge4n$, take a zero of $E_n$ and move to the nearest zero of $E_m$. Periodicity limits the move to $1/(2m)$, so the resulting $|E_n|$ is at most $n/(2m)\le1/8$.
- If $m=2n$, apply the two-grid bound to $g_n$. Its one-point and two-point errors at $u$ are $E_n(u/n)$ and $E_{2n}(u/n)$, respectively.

In every case one start works for all dyadic grids, proving $C\le4/25$.

## Related work and status

G. A. Karagulyan studies almost-everywhere convergence of these grid averages in [On Riemann sums and maximal functions](https://arxiv.org/abs/0803.4392). Yoshihito Kazashi, Frances Y. Kuo and Ian H. Sloan study deterministic shifts for numerical integration in [Derandomised lattice rules for high dimensional integration](https://arxiv.org/abs/1903.05145). The question here allows the start to depend on the function and asks for a sharp simultaneous guarantee across grid sizes.

This is an AI-assisted problem proposal and proof note. The arguments have not undergone independent mathematical review. Novelty and the open status of both questions remain unverified.

[Back to One Lap](../README.md)
