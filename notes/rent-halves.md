# The first half of the list

**EE-497 · Rent division and Latin squares**

> **There are 2h roommates. Person i gets room i and ranks all the other rooms from 1 to 2h−1 without ties. At each rank every room must appear exactly once across the lists. Count the nonnegative integer rent vectors with minimum zero such that pᵢ−pⱼ never exceeds the rank of room j for i, for i ≠ j. For h ≥ 2, must every ranking profile maximizing this count admit a split into two groups of size h, with each person's first h−1 choices all in their own group?**

## First choices as a timetable

In [EE-421](rent-common.md) many people could want the same backup room. Impose the scheduling condition from [EE-481](calendar-three.md). Each day everybody visits one other room, no room has two visitors that day, and the visits run through all ordered pairs of different rooms exactly once. The day of a visit gives the rank.

A vector is fair when nobody could save more rent by switching rooms than the rank penalty for the switch. Having a rent of zero bounds every rent by $2h-1$. This gives a finite counting problem even though there is no prescribed total rent.

## A six-room example

Read down column $i$ for the list of person $i$. Rooms start at zero.

| Day | 0 | 1 | 2 | 3 | 4 | 5 |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 1 | 2 | 0 | 4 | 5 | 3 |
| 2 | 2 | 0 | 1 | 5 | 3 | 4 |
| 3 | 3 | 4 | 5 | 0 | 1 | 2 |
| 4 | 4 | 5 | 3 | 1 | 2 | 0 |
| 5 | 5 | 3 | 4 | 2 | 0 | 1 |

This calendar has 538 fair vectors. For example, all rents in rooms 0 through 2 can rise together to three while the other three rents stay at zero. If everyone instead visits room $i+t$ modulo six on day $t$, there are only 462 vectors.

## Checking the split

Keep person zero fixed and relabel each other person and their room by the day person zero visits them. The first column is now fixed. If a split exists, the group containing zero has to be $\{0,\ldots,h-1\}$. Test the first $h-1$ days against that one partition.

There are four normalized calendars for four rooms and 9,408 for six. Two of the former and three of the latter maximize the count. All five pass the split test. The experiment stores each individual rent inequality as a set of vectors and intersects these sets as it builds the calendar.

## Further reading

[Fully Polynomial-Time Approximation Schemes for Fair Rent Division](https://arxiv.org/abs/1807.04163) studies fair division with rent payments and more general utilities.

[Birkhoff's Decomposition Revisited](https://arxiv.org/abs/2011.02752) gives a scheduling perspective on decompositions into permutations.

[Lean statements and supporting proofs](../Intersections/Rooms.lean) · [Reproduce the experiments](../experiments/intersections.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
