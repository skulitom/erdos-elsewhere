# A random order of shifts

**EE-071 · Random structures**

> **For n = 2^k, order the n cyclic shifts uniformly at random. Label cell (i,j) by the zero-based position of j−i mod n in this order. A stable matching selects one cell per row and column with no entry strictly below its row’s chosen value and strictly above its column’s. If M is the expected number of stable matchings, is 2^(c√(nk)) M ≤ 2^n for some absolute c > 0 and all large k?**

## Cut at a change of parity

The order $(0,2,1,3)$ gives eight stable matchings. The order $(0,1,2,3)$ gives four. Why does rearranging the same four shifts matter?

At a boundary between two consecutive shifts of opposite parity their difference is odd, hence generates the full cycle modulo $2^k$. The [cycle argument](uniform-partners.md) forces every stable matching to stay on one side of this boundary. So all selected shifts belong to one maximal run of equal parity.

For an ordered list $w$ of allowed shifts, count the stable matchings using those shifts and testing only cells in that list. A one-term list gives one matching. Within a parity run $R$, even and odd rows are independent after splitting the columns according to that parity. Dividing the shifts by two, rounding down, gives two smaller problems identical up to translation of the column labels. No shift outside the run can block. Thus

$$ S(w)=\sum_{R} S(\lfloor R/2\rfloor)^2. $$

Here $w$ is a list of distinct shifts in a cyclic group of order a power of two. The same cycle argument works with omitted shifts because every allowed shift still matches the full set of rows to the full set of columns. The script averages the sum by counting run positions.

## A rare prefix with a large reward

For $t$ a power of two, ordering all $t$ shifts recursively by parity, evens first, gives $2^{t-1}$ stable matchings by the recurrence. In the large board prescribe the first $t$ shifts to be this order multiplied by $n/t$. Its probability is at least $n^{-t}$.

Each residue class modulo $n/t$ now supports that smaller problem independently. Other shifts are ranked later, so a row cannot prefer one. Hence

$$ M\ge n^{-t}(2^{t-1})^{n/t}=2^{n-n/t-kt}. $$

Take the largest power of two no greater than $\sqrt{n/k}$. This costs at most $3\sqrt{nk}$ in the exponent. The Lean statement uses integer square roots and a fixed integer divisor to express the conjectured reverse estimate up to a constant factor.

## Further reading

[How Do I Marry Thee? Let Me Count the Ways!](https://scholarship.claremont.edu/hmc_fac_pub/87/) constructs instances with many stable assignments. Here all rows read translations of a common random order.

[Lean statements and supporting proofs](../Partners/Shifts.lean) · [Reproduce the experiments](../experiments/partners.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
