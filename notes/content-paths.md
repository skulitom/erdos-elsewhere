# Touching the boundary

**EE-428 · Persistence probabilities**

> **Choose uniformly an ordered pair of chains of Young diagrams, both starting empty, adding one square at each step and ending at the same shape of size n. Each diagram has left-justified nonincreasing row lengths. Its content is the sum of column minus row over its squares. Let Wₙ and Sₙ count pairs in which the first chain's contents from step two onward are respectively nonnegative and strictly positive. Does Wₙ/Sₙ converge to a number strictly between 5/2 and 3?**

## Two ways of staying above the line

Consider the history

$$ \varnothing,\ (1),\ (2),\ (2,1),\ (3,1). $$

Its contents are $0,0,1,0,2$. The visit to zero at the third step disqualifies it in the strict count. Each of the three possible second histories ending at $(3,1)$ pairs with it in the weak count.

## Count paths and weight them at the end

Store three counts at every shape. The first is unrestricted. For the other two sum the respective predecessor counts, zeroing the result when the new shape fails the sign test. At size $n$, multiply each restricted count by the unrestricted count of the same shape before summing.

The ratios oscillate around three for small sizes. A persistent difference from three could come from early returns, when a single shape still carries a large probability.

## Further reading

[Stein's Method and Plancherel Measure of the Symmetric Group](https://arxiv.org/abs/math/0305423) studies normal approximation for character ratios under Plancherel measure.

[Martingales and character ratios](https://dornsife.usc.edu/jason-fulman/wp-content/uploads/sites/224/2023/06/SymMart18.pdf) develops the connection between growth and character ratios.

[Lean statements and supporting proofs](../Contents/Paths.lean) · [Reproduce the experiments](../experiments/contents.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
