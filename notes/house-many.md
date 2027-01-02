# Which three populations allow the most orders?

**EE-511 · Enumerative apportionment**

> **In d labeled districts with positive integer populations totaling m, a seat order names one recipient of each of m successive seats. At every prefix of length t a district of size a must have ⌊ta/m⌋ or ⌈ta/m⌉ seats. With d = 3 can a maximum always be attained with two equal populations? More precisely, if 3 does not divide m and q = ⌊m/3⌋, do q,q,m−2q maximize the count except when m is 5 or 14 or is 8 modulo 12, when q,q+1,q+1 do?**

## The cost of exact equality

Write $F(a,b,c)$ for the count. If all populations are $k$, every third seat ends a block containing one copy of each district. Thus $F(k,k,k)=6^k$. At nine people the $216$ orders from this construction fall just short of $F(2,2,5)=220$.

There is a general obstruction to the idea that equal populations mean more freedom. Scaling a population vector by $r$ forces an exact match at the end of each of $r$ blocks. Each block can be chosen independently. Scaling raises the count to the $r$th power. Slightly perturbing the populations may remove all these forced stops.

## Close races

For totals one above a multiple of three, the proposal uses the three most equal populations. For totals two above a multiple of three, compare the two ways to have a repeated size near the mean.

| $m$ | $F(q,q,q+2)$ | $F(q,q+1,q+1)$ |
|---:|---:|---:|
| 11 | 1152 | 1152 |
| 14 | 7056 | 7200 |
| 17 | 65888 | 64320 |
| 20 | 262144 | 401408 |
| 26 | 22581504 | 22364672 |

At multiples of three the question deliberately predicts less. At 84 people, for instance, the search returns $25,25,34$. The repeated size may move some distance away from the mean.

## Further reading

[A dynamical view of Tijdeman's solution of the chairman assignment problem](https://arxiv.org/abs/2405.08532) relates the construction of balanced sequences to dynamics. Here the quantity to maximize is their finite count.

[Lean statements and supporting proofs](../Houses/Many.lean) · [Reproduce the experiments](../experiments/houses.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
