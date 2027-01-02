# Erdős Elsewhere

**600 questions in 150 volumes.** Each starts with a concrete experiment and asks for a sharp bound, an extremal example or a way to beat one. These AI-assisted proposals draw inspiration from Paul Erdős’s style of posing problems. Novelty and open status remain unverified.

[Download the offline reader](https://github.com/skulitom/erdos-elsewhere/raw/refs/heads/main/reader.html) · [Browse the questions](catalog.md) · [Hugging Face](https://huggingface.co/datasets/Skulitom/erdos-elsewhere) · [Reproduce the results](#reproduce-the-results)

Open the HTML in a browser to search by topic or ID. Download all the records as one JSONL file, or filter first to save a subset. Each question includes a Lean file and Markdown note. The examples and seven original interactive volumes work offline. In EE-600 select a site with the mouse or arrow keys to close its incoming edge and see the new cost. Try a [reading path](catalog.md#reading-paths) to follow an idea across volumes.

## Latest volume · Leveling

Spread a line of rooks across a board. Return to the original circle and ask how much work it takes to give every site an equal share.

### [EE-597 · Which rooks are hardest to spread out?](notes/leveling-rooks.md)

Place n rooks on an n by n board, one per row and column. Each rook sends out n units, one for each of n distinct destinations. Every square must receive one unit. A unit can stay put or move one king step at a time, at cost one per step. For n ≥ 4, is the minimum total cost at most n⌊n²/4⌋, with equality exactly when the rooks lie on one of the two long diagonals?

### [EE-598 · How cheap is transport without triples?](notes/leveling-minimum.md)

Place m−1 labelled tokens on a cycle of m ≥ 3 sites. Each location is uniform, every pair is independent and no site ever holds more than two tokens. Split their unit masses and transport them in either direction until each site holds (m−1)/m. Work is mass times edges travelled. Let Cₘ be the least possible expected optimal work divided by m. Does Cₘ/log m tend to π²/(28ζ(3)), with natural logarithms and ζ(3) = 1 + 1/2³ + 1/3³ + …?

### [EE-599 · What does a limit on the slope cost?](notes/leveling-capped.md)

Place m−1 labelled tokens on a cycle of m ≥ 3 sites. Each location is uniform, every pair is independent and no site ever holds more than two tokens. Split their unit masses and transport them in either direction until each site holds (m−1)/m. Work is mass times edges travelled. Let Bₘ be the largest possible expected optimal work divided by m. Is liminf as m → ∞ of (√(m/12) − Bₘ) at least 1/6?

### [EE-600 · One last lap to level the circle](notes/leveling-maximum.md)

Place m−1 labelled tokens on a cycle of m ≥ 3 sites. Each location is uniform and every pair is independent. Split their unit masses and transport them in either direction until each site holds (m−1)/m. Work is mass times edges travelled. Let Mₘ be the largest possible expected optimal work divided by m. Does √(m/12) − Mₘ tend to a finite, strictly positive constant?

### Revisiting an earlier question

The [EE-400 note](notes/one-cut-on-the-circle.md#a-consequence-for-the-earlier-parking-question) gives a counterexample to the proposed bound in [EE-200](notes/last-empty-space.md). The argument is on paper. The [Lean proof](Confluence/Circle.lean) establishes the exact five-site optimum for the new question.

## Complete collection

| Volume | Subject | Problems |
| --- | --- | --- |
| [1. One Lap](catalog.md#volume-1) | Problems on a circle | [EE-001 to EE-003](data/one-lap.jsonl) |
| [2. Cuts](catalog.md#volume-2) | Fair division | [EE-004 to EE-007](data/cuts.jsonl) |
| [3. Repeat](catalog.md#volume-3) | Discrete dynamics | [EE-008 to EE-011](data/dynamics.jsonl) |
| [4. Ballots](catalog.md#volume-4) | Social choice | [EE-012 to EE-015](data/ballots.jsonl) |
| [5. Branches](catalog.md#volume-5) | Tree geometry | [EE-016 to EE-019](data/branches.jsonl) |
| [6. Dice](catalog.md#volume-6) | Probability | [EE-020 to EE-023](data/dice.jsonl) |
| [7. Words](catalog.md#volume-7) | Combinatorics on words | [EE-024 to EE-027](data/words.jsonl) |
| [8. Shadows](catalog.md#volume-8) | Discrete tomography | [EE-028 to EE-031](data/shadows.jsonl) |
| [9. Bridges](catalog.md#volume-9) | Random walks | [EE-032 to EE-035](data/bridges.jsonl) |
| [10. Chords](catalog.md#volume-10) | Circular matchings | [EE-036 to EE-039](data/chords.jsonl) |
| [11. Rosters](catalog.md#volume-11) | Scheduling | [EE-040 to EE-043](data/rosters.jsonl) |
| [12. Moves](catalog.md#volume-12) | Combinatorial games | [EE-044 to EE-047](data/moves.jsonl) |
| [13. Curves](catalog.md#volume-13) | Approximation theory | [EE-048 to EE-051](data/curves.jsonl) |
| [14. Glow](catalog.md#volume-14) | Bootstrap percolation | [EE-052 to EE-055](data/glow.jsonl) |
| [15. Couplings](catalog.md#volume-15) | Optimal transport | [EE-056 to EE-059](data/couplings.jsonl) |
| [16. Orders](catalog.md#volume-16) | Order theory | [EE-060 to EE-063](data/orders.jsonl) |
| [17. Folds](catalog.md#volume-17) | Computational origami | [EE-064 to EE-067](data/folds.jsonl) |
| [18. Partners](catalog.md#volume-18) | Stable matching | [EE-068 to EE-071](data/partners.jsonl) |
| [19. Chains](catalog.md#volume-19) | Convex lattice paths | [EE-072 to EE-075](data/chains.jsonl) |
| [20. Stopping](catalog.md#volume-20) | Optimal stopping | [EE-076 to EE-079](data/stopping.jsonl) |
| [21. Turning points](catalog.md#volume-21) | Real polynomials | [EE-080 to EE-083](data/turning.jsonl) |
| [22. Tiles](catalog.md#volume-22) | Domino tilings | [EE-084 to EE-087](data/tiles.jsonl) |
| [23. Arrows](catalog.md#volume-23) | Geometric balancing | [EE-088 to EE-091](data/arrows.jsonl) |
| [24. Calls](catalog.md#volume-24) | Information dissemination | [EE-092 to EE-095](data/calls.jsonl) |
| [25. Reunion](catalog.md#volume-25) | Problems across fields | [EE-096 to EE-100](data/reunion.jsonl) |
| [26. Parking](catalog.md#volume-26) | Parking functions | [EE-101 to EE-104](data/parking.jsonl) |
| [27. Echoes](catalog.md#volume-27) | Distance geometry | [EE-105 to EE-108](data/echoes.jsonl) |
| [28. Scales](catalog.md#volume-28) | Combinatorial search | [EE-109 to EE-112](data/scales.jsonl) |
| [29. Gardens](catalog.md#volume-29) | Growth on graphs | [EE-113 to EE-116](data/gardens.jsonl) |
| [30. Keys](catalog.md#volume-30) | Harmonic analysis | [EE-117 to EE-120](data/keys.jsonl) |
| [31. Meanders](catalog.md#volume-31) | Planar topology | [EE-121 to EE-124](data/meanders.jsonl) |
| [32. Tickets](catalog.md#volume-32) | Counting and online decisions | [EE-125 to EE-128](data/tickets.jsonl) |
| [33. Gates](catalog.md#volume-33) | Boolean functions | [EE-129 to EE-132](data/gates.jsonl) |
| [34. Shelves](catalog.md#volume-34) | Combinatorial dynamics | [EE-133 to EE-136](data/shelves.jsonl) |
| [35. Mosaics](catalog.md#volume-35) | Geometric dissections | [EE-137 to EE-140](data/mosaics.jsonl) |
| [36. Drops](catalog.md#volume-36) | Approximation and refinement | [EE-141 to EE-144](data/drops.jsonl) |
| [37. Sweeps](catalog.md#volume-37) | Averaging on graphs | [EE-145 to EE-148](data/sweeps.jsonl) |
| [38. Brackets](catalog.md#volume-38) | Tournament theory | [EE-149 to EE-152](data/brackets.jsonl) |
| [39. Express](catalog.md#volume-39) | Graph spanners | [EE-153 to EE-156](data/express.jsonl) |
| [40. Hooks](catalog.md#volume-40) | Integer partitions | [EE-157 to EE-160](data/hooks.jsonl) |
| [41. Baskets](catalog.md#volume-41) | Ordinal fair division | [EE-161 to EE-164](data/baskets.jsonl) |
| [42. Runners](catalog.md#volume-42) | Incidence geometry | [EE-165 to EE-168](data/runners.jsonl) |
| [43. Strings](catalog.md#volume-43) | Spectral theory | [EE-169 to EE-172](data/strings.jsonl) |
| [44. Fireflies](catalog.md#volume-44) | Pursuit games | [EE-173 to EE-176](data/fireflies.jsonl) |
| [45. Quadrature](catalog.md#volume-45) | Numerical integration | [EE-177 to EE-180](data/quadrature.jsonl) |
| [46. Bubbles](catalog.md#volume-46) | Sorting networks | [EE-181 to EE-184](data/bubbles.jsonl) |
| [47. Panels](catalog.md#volume-47) | Electrical networks | [EE-185 to EE-188](data/panels.jsonl) |
| [48. Pockets](catalog.md#volume-48) | Bin packing | [EE-189 to EE-192](data/pockets.jsonl) |
| [49. Coins](catalog.md#volume-49) | Geometric packing | [EE-193 to EE-196](data/coins.jsonl) |
| [50. Homecoming](catalog.md#volume-50) | Problems across fields | [EE-197 to EE-200](data/homecoming.jsonl) |
| [51. Rafts](catalog.md#volume-51) | Sticky particle dynamics | [EE-201 to EE-204](data/rafts.jsonl) |
| [52. Lanterns](catalog.md#volume-52) | Potential theory | [EE-205 to EE-208](data/lanterns.jsonl) |
| [53. Tables](catalog.md#volume-53) | Nonassociative algebra | [EE-209 to EE-212](data/tables.jsonl) |
| [54. Pivots](catalog.md#volume-54) | Numerical linear algebra | [EE-213 to EE-216](data/pivots.jsonl) |
| [55. Friezes](catalog.md#volume-55) | Conway–Coxeter friezes | [EE-217 to EE-220](data/friezes.jsonl) |
| [56. Quotas](catalog.md#volume-56) | Cooperative game theory | [EE-221 to EE-224](data/quotas.jsonl) |
| [57. Footprints](catalog.md#volume-57) | Algebraic area of lattice walks | [EE-225 to EE-228](data/footprints.jsonl) |
| [58. Stairs](catalog.md#volume-58) | Monomial ideals | [EE-229 to EE-232](data/stairs.jsonl) |
| [59. Riffles](catalog.md#volume-59) | Card shuffling | [EE-233 to EE-236](data/riffles.jsonl) |
| [60. Tents](catalog.md#volume-60) | Approximate convexity | [EE-237 to EE-240](data/tents.jsonl) |
| [61. Trends](catalog.md#volume-61) | Robust statistics | [EE-241 to EE-244](data/trends.jsonl) |
| [62. Valleys](catalog.md#volume-62) | Persistent homology | [EE-245 to EE-248](data/valleys.jsonl) |
| [63. Mirrors](catalog.md#volume-63) | Lattice optics | [EE-249 to EE-252](data/mirrors.jsonl) |
| [64. Tropics](catalog.md#volume-64) | Max-plus algebra | [EE-253 to EE-256](data/tropics.jsonl) |
| [65. Leaves](catalog.md#volume-65) | Alphabetic coding | [EE-257 to EE-260](data/leaves.jsonl) |
| [66. Carpets](catalog.md#volume-66) | Analysis on fractals | [EE-261 to EE-264](data/carpets.jsonl) |
| [67. Handles](catalog.md#volume-67) | Combinatorial topology | [EE-265 to EE-268](data/handles.jsonl) |
| [68. Deals](catalog.md#volume-68) | Nontransitive probability | [EE-269 to EE-272](data/deals.jsonl) |
| [69. Avalanches](catalog.md#volume-69) | Self-organized criticality | [EE-273 to EE-276](data/avalanches.jsonl) |
| [70. Beams](catalog.md#volume-70) | Discrete calculus of variations | [EE-277 to EE-280](data/beams.jsonl) |
| [71. Juggling](catalog.md#volume-71) | Enumerative dynamics | [EE-281 to EE-284](data/juggling.jsonl) |
| [72. Races](catalog.md#volume-72) | Probability on words | [EE-285 to EE-288](data/races.jsonl) |
| [73. Frames](catalog.md#volume-73) | Convex geometry | [EE-289 to EE-292](data/frames.jsonl) |
| [74. Equilibria](catalog.md#volume-74) | Zero-sum games | [EE-293 to EE-296](data/equilibria.jsonl) |
| [75. Crossroads](catalog.md#volume-75) | Problems across fields | [EE-297 to EE-300](data/crossroads.jsonl) |
| [76. Chasing](catalog.md#volume-76) | Polygonal heat flow | [EE-301 to EE-304](data/chasing.jsonl) |
| [77. Cumulants](catalog.md#volume-77) | Free probability | [EE-305 to EE-308](data/cumulants.jsonl) |
| [78. Exclusion](catalog.md#volume-78) | Lattice gases | [EE-309 to EE-312](data/exclusion.jsonl) |
| [79. Stacks](catalog.md#volume-79) | Permutation dynamics | [EE-313 to EE-316](data/stacks.jsonl) |
| [80. Slices](catalog.md#volume-80) | Convex geometry | [EE-317 to EE-320](data/slices.jsonl) |
| [81. Waiting](catalog.md#volume-81) | Queueing theory | [EE-321 to EE-324](data/waiting.jsonl) |
| [82. Petals](catalog.md#volume-82) | Knot theory | [EE-325 to EE-328](data/petals.jsonl) |
| [83. Catalysts](catalog.md#volume-83) | Majorization | [EE-329 to EE-332](data/catalysts.jsonl) |
| [84. Radii](catalog.md#volume-84) | Discrete conformal geometry | [EE-333 to EE-336](data/radii.jsonl) |
| [85. Drifts](catalog.md#volume-85) | Markov chains | [EE-337 to EE-340](data/drifts.jsonl) |
| [86. Promotion](catalog.md#volume-86) | Young tableaux | [EE-341 to EE-344](data/promotion.jsonl) |
| [87. Snakes](catalog.md#volume-87) | Planar topology | [EE-345 to EE-348](data/snakes.jsonl) |
| [88. Probes](catalog.md#volume-88) | Decision theory | [EE-349 to EE-352](data/probes.jsonl) |
| [89. Nodes](catalog.md#volume-89) | Approximation theory | [EE-353 to EE-356](data/nodes.jsonl) |
| [90. Impacts](catalog.md#volume-90) | Mathematical mechanics | [EE-357 to EE-360](data/impacts.jsonl) |
| [91. Strands](catalog.md#volume-91) | Fair division | [EE-361 to EE-364](data/strands.jsonl) |
| [92. Generations](catalog.md#volume-92) | Branching processes | [EE-365 to EE-368](data/generations.jsonl) |
| [93. Critical](catalog.md#volume-93) | Complex analysis | [EE-369 to EE-372](data/critical.jsonl) |
| [94. Resetting](catalog.md#volume-94) | Automata theory | [EE-373 to EE-376](data/resetting.jsonl) |
| [95. Ramps](catalog.md#volume-95) | Traffic equilibria | [EE-377 to EE-380](data/ramps.jsonl) |
| [96. Linkages](catalog.md#volume-96) | Topology of configuration spaces | [EE-381 to EE-384](data/linkages.jsonl) |
| [97. Kicks](catalog.md#volume-97) | Geometric integration | [EE-385 to EE-388](data/kicks.jsonl) |
| [98. Strips](catalog.md#volume-98) | Representation theory | [EE-389 to EE-392](data/strips.jsonl) |
| [99. Silence](catalog.md#volume-99) | Epistemic logic | [EE-393 to EE-396](data/silence.jsonl) |
| [100. Confluence](catalog.md#volume-100) | Problems across fields | [EE-397 to EE-400](data/confluence.jsonl) |
| [101. Voices](catalog.md#volume-101) | Opinion dynamics | [EE-401 to EE-404](data/voices.jsonl) |
| [102. Ladders](catalog.md#volume-102) | Spanning trees | [EE-405 to EE-408](data/ladders.jsonl) |
| [103. Polarizers](catalog.md#volume-103) | Mathematical optics | [EE-409 to EE-412](data/polarizers.jsonl) |
| [104. Dust](catalog.md#volume-104) | Fractal approximation | [EE-413 to EE-416](data/dust.jsonl) |
| [105. Flips](catalog.md#volume-105) | Discrete geometry | [EE-417 to EE-420](data/flips.jsonl) |
| [106. Rents](catalog.md#volume-106) | Mathematical economics | [EE-421 to EE-424](data/rents.jsonl) |
| [107. Contents](catalog.md#volume-107) | Representation theory | [EE-425 to EE-428](data/contents.jsonl) |
| [108. Powers](catalog.md#volume-108) | Metric geometry | [EE-429 to EE-432](data/powers.jsonl) |
| [109. Stops](catalog.md#volume-109) | Facility location | [EE-433 to EE-436](data/stops.jsonl) |
| [110. Hats](catalog.md#volume-110) | Local guessing games | [EE-437 to EE-440](data/hats.jsonl) |
| [111. Switches](catalog.md#volume-111) | Experimental design | [EE-441 to EE-444](data/switches.jsonl) |
| [112. Rooks](catalog.md#volume-112) | Geometric discrepancy | [EE-445 to EE-448](data/rooks.jsonl) |
| [113. Spins](catalog.md#volume-113) | Statistical mechanics | [EE-449 to EE-452](data/spins.jsonl) |
| [114. Cavities](catalog.md#volume-114) | Cubical geometry | [EE-453 to EE-456](data/cavities.jsonl) |
| [115. Traces](catalog.md#volume-115) | Information theory | [EE-457 to EE-460](data/traces.jsonl) |
| [116. Pegs](catalog.md#volume-116) | Deterministic diffusion | [EE-461 to EE-464](data/pegs.jsonl) |
| [117. Bundles](catalog.md#volume-117) | Mathematical economics | [EE-465 to EE-468](data/bundles.jsonl) |
| [118. Orbits](catalog.md#volume-118) | Outer billiards | [EE-469 to EE-472](data/orbits.jsonl) |
| [119. Projections](catalog.md#volume-119) | Banach space geometry | [EE-473 to EE-476](data/projections.jsonl) |
| [120. Mergers](catalog.md#volume-120) | Random partitions | [EE-477 to EE-480](data/mergers.jsonl) |
| [121. Calendars](catalog.md#volume-121) | Combinatorial optimization | [EE-481 to EE-484](data/calendars.jsonl) |
| [122. Contours](catalog.md#volume-122) | Combinatorial patchworking | [EE-485 to EE-488](data/contours.jsonl) |
| [123. Rounds](catalog.md#volume-123) | Finite model theory | [EE-489 to EE-492](data/rounds.jsonl) |
| [124. Snapshots](catalog.md#volume-124) | Dynamic tomography | [EE-493 to EE-496](data/snapshots.jsonl) |
| [125. Intersections](catalog.md#volume-125) | Problems across fields | [EE-497 to EE-500](data/intersections.jsonl) |
| [126. Loops](catalog.md#volume-126) | Geometric probability | [EE-501 to EE-504](data/loops.jsonl) |
| [127. Pulses](catalog.md#volume-127) | Switched linear systems | [EE-505 to EE-508](data/pulses.jsonl) |
| [128. Houses](catalog.md#volume-128) | Apportionment | [EE-509 to EE-512](data/houses.jsonl) |
| [129. Quartets](catalog.md#volume-129) | Tree shape statistics | [EE-513 to EE-516](data/quartets.jsonl) |
| [130. Seams](catalog.md#volume-130) | Square-tiled surfaces | [EE-517 to EE-520](data/seams.jsonl) |
| [131. Tosses](catalog.md#volume-131) | Exact simulation | [EE-521 to EE-524](data/tosses.jsonl) |
| [132. Splines](catalog.md#volume-132) | Cubic interpolation | [EE-525 to EE-528](data/splines.jsonl) |
| [133. Tablesums](catalog.md#volume-133) | Algebraic statistics | [EE-529 to EE-532](data/tablesums.jsonl) |
| [134. Skyline](catalog.md#volume-134) | Terrain visibility | [EE-533 to EE-536](data/skyline.jsonl) |
| [135. Minuses](catalog.md#volume-135) | Alternating sign matrices | [EE-537 to EE-540](data/minuses.jsonl) |
| [136. Torsion](catalog.md#volume-136) | Discrete potential theory | [EE-541 to EE-544](data/torsion.jsonl) |
| [137. Parses](catalog.md#volume-137) | Formal language theory | [EE-545 to EE-548](data/parses.jsonl) |
| [138. Intervals](catalog.md#volume-138) | One-dimensional dynamics | [EE-549 to EE-552](data/intervals.jsonl) |
| [139. Fekete](catalog.md#volume-139) | Discrete interpolation | [EE-553 to EE-556](data/fekete.jsonl) |
| [140. Copying](catalog.md#volume-140) | Interacting particle systems | [EE-557 to EE-560](data/copying.jsonl) |
| [141. Geoboards](catalog.md#volume-141) | Geometric probability | [EE-561 to EE-564](data/geoboards.jsonl) |
| [142. Kruskal](catalog.md#volume-142) | Random spanning trees | [EE-565 to EE-568](data/kruskal.jsonl) |
| [143. Prices](catalog.md#volume-143) | Information design | [EE-569 to EE-572](data/prices.jsonl) |
| [144. Bernstein](catalog.md#volume-144) | Polynomial approximation | [EE-573 to EE-576](data/bernstein.jsonl) |
| [145. Bounces](catalog.md#volume-145) | Circular billiards | [EE-577 to EE-580](data/bounces.jsonl) |
| [146. Clues](catalog.md#volume-146) | Machine teaching | [EE-581 to EE-584](data/clues.jsonl) |
| [147. Trap](catalog.md#volume-147) | Mathematical physics | [EE-585 to EE-588](data/trap.jsonl) |
| [148. Cancellations](catalog.md#volume-148) | Extremal linear algebra | [EE-589 to EE-592](data/cancellations.jsonl) |
| [149. Kings](catalog.md#volume-149) | Metric geometry | [EE-593 to EE-596](data/kings.jsonl) |
| [150. Leveling](catalog.md#volume-150) | Discrete optimal transport | [EE-597 to EE-600](data/leveling.jsonl) |

## Original interactive volumes

## Volume 7 · Words

Write down `AAABAABABBBAAABABBABBB`. You can cut it into pieces and change letters until every piece is a palindrome. Pay one coin per piece and one per changed letter. **The cheapest price is six coins. Every extra copy of the block adds exactly five.** Can a different word drive the long-run price higher?

![Four experiments with two letters showing a path around a broken tile, identical readings, nested patterns and a palindrome repair](words.svg)

[Download the Words demo](https://github.com/skulitom/erdos-elsewhere/raw/refs/heads/main/words.html) · [Four JSONL records](data/words.jsonl) · [Lean sources](Words)

Open the downloaded file in a browser. Break a tile, hand two readers a line of your own, swap letters or compare the costs of cutting and editing. The four experiments run offline.

### [EE-024 · One broken tile](notes/hop.md)

After one tile breaks, spell any $k$-letter message by jumping two or three spaces at a time. An alternating row of $4k$ tiles works. Can a shorter row survive every break?

### [EE-025 · Two readers](notes/queue.md)

The readers need identical copies and can never use the same letter. With a lead of at most four, a repeating 46-letter line forces them to skip ten letters per repeat. How quickly does the worst loss fall as the allowed lead grows?

### [EE-026 · ABBA and BAAB](notes/nest.md)

Arrange eight copies of each letter. You can get 180 ways to read ABBA and 180 to read BAAB, skipping letters as needed. Does the same four-block pattern always give the highest possible smaller count?

### [EE-027 · The price of a palindrome](notes/mirror.md)

The worst limiting price lies between $5/22$ and $1/4$ coin per letter. Is the lower bound sharp? Can the total ever exceed five coins per 22 letters by an unbounded amount?

## Volume 6 · Dice

Roll two dice once each. A wins three quarters of the time. Give each die nine rolls and compare the highest scores. Now B wins three quarters of the time. **Give them 64 rolls each and A is back on top.** How many faces do the dice need? Exactly 43 each.

![Four dice experiments showing changing favorites, a cycle of winning rolls, team scores and a two-way tie](dice.svg)

[Download the Dice demo](https://github.com/skulitom/erdos-elsewhere/raw/refs/heads/main/dice.html) · [Four JSONL records](data/dice.jsonl) · [Lean sources](Dice)

Open the downloaded file in a browser. All four experiments run offline. Add rolls, switch the rule for keeping a score, take players out of a game or try a table of a million players.

### [EE-020 · The changing favorite](notes/lead.md)

Count a change only when the other die becomes at least a three-in-four favorite. If $N_r$ is the fewest faces that allow $r$ changes, does $N_r$ approach a constant times $q^r$ in ratio? The note gives an argument for the exponential growth rate.

### [EE-021 · High or low?](notes/cycle.md)

Roll twice and keep the higher result. A beats B, B beats C and C beats A, each with probability over 60%. The same dice still work if everyone keeps the lower result. Can any design reach 61% in every matchup?

### [EE-022 · The red team](notes/team.md)

With four players and four ordinary cubes, every pair and every trio can have a fair game while red wins 660 of 1,296 four-player games. With more faces, can the two red players win at least 53% between them?

### [EE-023 · Room for two](notes/tie.md)

Choose a single scoring rule for every table size. How often can exactly two players tie for the highest score? A simple rule guarantees just over 20% in the limit. Can any rule beat 20.1%?

## Volume 5 · Branches

A courier visits eight houses at the ends of a tree of roads. The shortest round trip costs 104. **Cut the longest leg from 20 to 19. How much farther must the courier travel?** An extra 48, because every delivery now requires crossing the bridge.

![A station moving between three towns, a courier crossing a bridge, five rulers measuring a tree and two maps sharing seventeen labels](branches.svg)

[Download the Branches demo](https://github.com/skulitom/erdos-elsewhere/raw/refs/heads/main/branches.html) · [Four JSONL records](data/branches.jsonl) · [Lean sources](Branches)

Open the downloaded file in a browser. All four experiments work offline. Move the station, change the courier’s route, take away a ruler or compare a pair of labels on both maps.

### [EE-016 · The moving station](notes/station.md)

Put a station where it minimizes the sum of the residents’ travel distances raised to a power $p>1$. As $p$ increases, the station can go out along one road, double back and head down another. Can its entire journey ever exceed half the distance between the two farthest towns?

### [EE-017 · The longest leg](notes/leg.md)

Visit every leaf of a tree and return to the start. First minimize the longest leg. Can you still keep the total trip within four times the length of all the roads? Even a tree with just two junctions can force you arbitrarily close to four.

### [EE-018 · One missing ruler](notes/ruler.md)

Draw a binary tree on several number lines, stepping one unit left or right along each edge. Even after losing a line, you must be able to read the true distance between any two leaves on some remaining line. Five lines suffice for eight leaves and eight for 32. In the long run, do you need just three lines for every two levels?

### [EE-019 · Two maps, one pair](notes/twins.md)

Put the same labels on two trees, each with $k$ units of road. For every pair of labels, the distances on the two maps must add up to at least two. Two stars fit $k^2+1$ labels. Can unequal road lengths do better?

## Volume 4 · Ballots

Three judges rank eight contestants. A majority prefers A to B, B to C and so on, with every pair agreeing with alphabetical order. **How many judges put even one contestant in the right place?** It can be zero.

![A circular majority vote, a five-name committee list, a runoff tally and eleven rankings with no correct positions](ballots.svg)

[Download the Ballots demo](https://github.com/skulitom/erdos-elsewhere/raw/refs/heads/main/ballots.html) · [Four JSONL records](data/ballots.jsonl) · [Lean sources](Ballots)

Open the downloaded file in a browser. All four experiments work offline. Swap two names on one ballot, try a different committee list, cast the last vote in a runoff or inspect all 28 pairs in the judges’ rankings.

### [EE-012 · The dissenting ballot](notes/dissent.md)

Seven candidates sit in a circle. Three voters suffice for each candidate to beat the next three clockwise by two votes to one. At this threshold, all ballots must follow one of two routes around the circle. How far can they stray if the required support slips a little?

### [EE-013 · A list for any size](notes/list.md)

Each voter approves two neighbors on a line of candidates. Pick one list before you learn how many people will be seated. Can you always represent at least $(1+\sqrt5)/4$ of the voters you could have reached by knowing the size in advance? Five candidates already rule out any larger guarantee.

### [EE-014 · The last ballot](notes/runoff.md)

Fourteen voters have ranked five candidates. In a runoff the fifteenth voter can elect C, D or E by changing just one ranking. How few voters suffice to give the last voter a choice of $n-2$ different winners among $n$ candidates?

### [EE-015 · Nobody got a place right](notes/ranks.md)

Every judge gets every position wrong. Allow one judge to disagree on each pair and at most three judges can rank eight contestants. Allow two and you can have eight judges. Allow three and you can have eleven. Is the same addition rule exact for every even field of contestants?

## Volume 3 · Repeat

Every square takes a vote with its four neighbors. The majority decides its next color. On a checkerboard every square flips forever. **What if you look only every other tick?**

![An eleven by eleven voting grid, five cups of water, two stages of a card game and a ring of lights unfolded over time](dynamics.svg)

[Download the Repeat demo](https://github.com/skulitom/erdos-elsewhere/raw/refs/heads/main/dynamics.html) · [Four JSONL records](data/dynamics.jsonl) · [Lean sources](Dynamics)

Open the downloaded HTML file in a browser. All four experiments run offline. Edit the voting grid, mix two cups at a time, follow the cards or change the first row of lights.

### [EE-008 · The restless pixel](notes/pixel.md)

Watch a single square of the infinite grid every two ticks. One repeating tile makes it switch color at each of the first six observations after the start. **Can it switch a seventh time**, even if we let it pause between changes?

### [EE-009 · Five cups](notes/cups.md)

One cup holds a liter. Four are empty. Each move splits the contents of any two cups equally. Try to get a single cup as close to a fifth as the arithmetic allows. Can you do it for every even deadline? Four more moves would give a sharp way to balance all five.

### [EE-010 · One of each height](notes/piles.md)

Take one card from one pile of each distinct height and use those cards to start a new pile. A single pile of six cards settles in three moves. A seventh card doubles that time. Does the single pile always take strictly longer than every other start?

### [EE-011 · Before the lights go out](notes/lights.md)

Put a power of two lights on a ring. A bulb lights up next tick exactly when it differs from its clockwise neighbor. Score all the light emitted before the ring goes dark. The note gives a winning pattern. Ban every rotation of it. Is the best remaining pattern the one with every bit flipped?

## Volume 2 · Cuts

A machine announces the fraction at which it will cut. You get to choose which piece goes in. **How much is it worth to know the fraction first?**

![A stick before and after a cut, a chord dividing a triangle, a grid of possible ribbon splits and a rectangle subdivision](cuts.svg)

[Download the Cuts demo](https://github.com/skulitom/erdos-elsewhere/raw/refs/heads/main/cuts.html) · [Four JSONL records](data/cuts.jsonl) · [Lean sources](Cuts)

Open the downloaded HTML file in a browser. It works offline. Play the cutting game, turn a chord, try every division of a ten-swatch ribbon, or follow a square through its first 34 cuts.

### [EE-004 · The announced cut](notes/announced-cut.md)

Break a long stick into pieces of length at most one. Each round gives you a fresh random fraction. Hearing the fraction before selecting a piece lets you beat the usual blind rule. What is the exact limiting cost in cuts per unit length?

### [EE-005 · A third of a sheet](notes/thirds.md)

Mark the midpoint of every straight cut that removes one third of a convex sheet. Stretch a rubber band around the marks. Can it cover more than one sixth of the sheet? Every triangle gives exactly one sixth.

### [EE-006 · Three cuts in a ribbon](notes/ribbon.md)

Split a weighted ribbon at three seams. The two people must get the same number of swatches. If neighbors differ in weight by at most one, how close can the totals always be? Odd share sizes have a sharp answer. The even case leads to a conjectured constant of $4/45$.

### [EE-007 · How many settings?](notes/settings.md)

Cut a square indefinitely, keeping the longest diagonal small at every stage. Two fixed cut ratios fail to reach the optimal score. A repeating construction uses four. **Can three do it?**

## Volume 1 · One Lap

Two walkers set off around a park, half a lap apart. They keep the same speed and direction. **Which shape of park makes their midpoint trace the largest convex hull?**

![Three diagrams showing a circle with a missing sector, the midpoint of two walkers on a triangle, and a trail sampled four times](one-lap.svg)

[Download the One Lap demo](https://github.com/skulitom/erdos-elsewhere/raw/refs/heads/main/one-lap.html) · [Three JSONL records](data/one-lap.jsonl) · [Lean statements](OneLap/Questions.lean)

Open the downloaded HTML file in a browser. It works offline. Shuffle the points, change the park, or move the first reading along the trail.

### [EE-001 · The longest empty arc](notes/empty-arc.md)

Every point is uniform on the circle and every pair is independent. What is the largest possible expected gap? With 100 points, one construction **always** leaves at least a whole eleventh of the lap empty. For $n$ points the scale is $1/\sqrt n$. Does the normalized maximum converge, and to what?

### [EE-002 · Half a lap apart](notes/half-a-lap.md)

Give every park perimeter one. On a square the mark never moves. On an equilateral triangle it traces a triangle with sides a quarter as long. Can any convex track enclose more than $\sqrt{3}/576$ in the convex hull of its marks? The note settles the comparison among triangles and gives a weaker bound for all convex tracks.

### [EE-003 · One start for every grid](notes/one-start.md)

Estimate the mean height of a circular trail by taking 1, 2, 4, 8, … evenly spaced readings, always starting at the same point. Each grid alone can be exact. What error can one start guarantee on every grid if height changes by at most the distance walked? The note gives a trail on which adding the four-point grid strictly increases the best worst-case error.

## What has been checked

**Candidate** means the question has a precise formulation and some preliminary analysis. Novelty, open status and difficulty have not been established. The notes link to related literature and give arguments that still need independent review.

For Volume 8 onward, the [catalog](catalog.md) links each volume’s Lean files and experiments. Each worked note explains which parts are formalized.

Each research target is defined as a proposition. No target is assumed as an axiom. [Words](Words), [Dice](Dice), [Branches](Branches), [Ballots](Ballots), [Repeat](Dynamics) and [Cuts](Cuts) place the supporting proofs after each question. One Lap separates its [questions](OneLap/Questions.lean) from [bounds](OneLap/Bounds.lean) and the [sampling example](OneLap/Witness.lean).

| Topic | Lean 4 checks | Further arguments in the note |
| --- | --- | --- |
| [Tiles](Words/Hop.lean) | Alternating construction and bounds of $3k$ and $4k$ | Exhaustive layouts through $k=6$ |
| [Readers](Words/Queue.lean) | Equivalence of queues and two bounded-lead readings, guarantee from triples | Exact limiting rates through lead five and an obstruction for all larger leads |
| [ABBA](Words/Nest.lean) | Exact count for the four blocks and moment inequalities | Reduction to two support points and the leading term $27n^4/512$ |
| [Palindromes](Words/Mirror.lean) | Exact price of $5m+1$ for all $m$ repeats of a 22-letter word | Averaging bound and reflection test |
| [Favorite](Dice/Lead.lean) | Reordering bound and exact minimum of 43 faces for two changes | Exponential growth up to constant factors |
| [Cycle](Dice/Cycle.lean) | Six-face example, both rules and a tight interval for the proposed family | Reduction to cyclic orders and exhaustive small cases |
| [Team](Dice/Team.lean) | Both constructions, weighted covariance, individual and team upper bounds | Six-face optimum and reduction to ten groups per die |
| [Ties](Dice/Tie.lean) | Logarithmic sum bound and universal ceiling of 0.2036329911 | Limiting behavior and rational bounds for geometric distributions |
| [Station](Branches/Station.lean) | Half-diameter bound for a single move, peak estimate and balance in the three-town example | Total travel on stars with one town per tip |
| [Tour](Branches/Leg.lean) | Lower bound, shortcut inequalities and two-hub arithmetic | Sharp bound for two hubs and a logarithmic bound for all trees |
| [Rulers](Branches/Ruler.lean) | Five drawings for eight leaves, survival after one loss and local counting inequalities | Lower bound, eight drawings for 32 leaves and existence of a limiting ratio |
| [Maps](Branches/Twins.lean) | Two-star construction and counting bounds given unit pieces or tour coordinates | How to partition the edges and obtain the coordinates for arbitrary lengths |
| [Dissent](Ballots/Dissent.lean) | Three voters for every odd circle, and a bound on disagreements in a directed triangle | Two exact reading orders and logarithmic growth of the stability constant |
| [List](Ballots/Seats.lean) | The universal upper bound and two steps in the greedy argument | Greedy guarantee of three quarters via a comparison of paths |
| [Runoff](Ballots/Runoff.lean) | Vote conservation, rising minimum, electorate lower bound and the condition for two possible eliminations | Exact maximum number of winners and a construction with a large electorate |
| [Ranks](Ballots/Ranks.lean) | Chain bound, the two-dissenter construction, and combining panels at powers of two | Exact one-dissenter result, including a bound on how far every rank can move |
| [Pixel](Dynamics/Pixel.lean) | Six changes on the infinite grid, local voting inequality | Summing disagreements over the grid to bound the count by 37 |
| [Cups](Dynamics/Cups.lean) | Conservation, parity and the implication from one cup to all five | Spread lower bound from seven moves onward |
| [Piles](Dynamics/Piles.lean) | Conservation, characterization of fixed positions and settling in at most the tallest height minus one move | Exact time for a single pile and reduction of the search for rivals |
| [Lights](Dynamics/Lights.lean) | Extinction, inversion and splitting the score into four smaller rings | Unrestricted maximum and a recursive search for the runner-up |
| [Stick](Cuts/Stick.lean) | Conservation of length, first-cut recursion, charge and savings inequalities | Existence and bounds for the limit |
| [Sheet](Cuts/Sheet.lean) | Original sheet containment, triangle coordinates, area arithmetic and scalar slope bounds | Integration over slices and centroid argument |
| [Ribbon](Cuts/Ribbon.lean) | Full discrepancy upper bound for every share size, including the discrete crossing step | Sharp odd examples and lower bounds for even sizes |
| [Settings](Cuts/Settings.lean) | Forced ratios from three inequalities, deadline comparisons and scaling | Geometric reduction and explicit infinite schedule with a separate Python certificate |
| Probability | Deleting points, the two slot-count formulas, and algebra for the window bound | Constructing the joint law, averaging over windows, and the two-window refinement |
| Convex geometry | Stationary marks and zero area under symmetry, a product inequality, and the last triangle perimeter step | Reduction to the side lengths and the bound for arbitrary tracks |
| Real analysis | Restricting grids, the folded example's area identity and error inequality for every real coordinate | Extension to a periodic trail, integration, the sharp two-grid result and the bound over all grids |

Lean checks the definitions for type correctness and the listed proofs against those definitions. Matching each formalization to its informal intent is a separate review task. The numerical experiments are finite checks.

## Reproduce the results

Use Lean 4 with Lake and Python 3.10 or newer. The repository pins Lean and mathlib to v4.19.0. The default Python checks use only the standard library. The extended game tables in `experiments/moves.py --large` use NumPy for speed. For the larger voltage calculations in `experiments/crossroads.py --large`, install NumPy and SciPy. The final voltage checks use integer arithmetic. Volume 100 uses NumPy only for 11 or 13 petals. Run `python experiments/confluence.py --large --petals 13` to reproduce all four experiments at their largest sizes. The optional endpoint tests in Volume 147 use NumPy to find trial positions. Run `python experiments/trap.py --large --edge` to include them. The transport certificates in `python experiments/leveling.py --large` use only the standard library.

```sh
lake exe cache get
lake build
python verify.py
python collection.py --check
python experiments/shadows.py
python experiments/crossroads.py
python experiments/confluence.py
python experiments/leveling.py
python checks.py
python cuts_checks.py
python settings_check.py
python dynamics_checks.py
python ballots_checks.py
python branches_checks.py
python dice_checks.py
python words_checks.py
```

`experiments/shadows.py` runs Volume 8. Use the [catalog](catalog.md) to find each later volume’s experiment. Where an experiment offers `--large`, pass it to replay the longest searches in that volume. `collection.py --check` verifies the offline reader and both indexes. Pass `--jobs 2` to `verify.py` to check two standalone Lean files at once.

The first command downloads precompiled mathlib files. `verify.py` checks the dataset against its sources, compiles each row as a separate Lean file, checks its target names and prints the axiom dependencies of the 2729 listed lemmas. Those dependencies were limited to `propext`, `Classical.choice` and `Quot.sound`.

`words_checks.py` searches tile layouts, checks the two-reader calculation on up to 50,792 states, enumerates balanced words through 12 copies of each letter and verifies the palindrome construction.

`dice_checks.py` verifies three changes of favorite, tests cycles through ten faces, finds all 192 qualifying six-face team labelings and certifies bounds for the two infinite series using rational intervals.

`branches_checks.py` tests station travel on 8,564 weighted trees, tries all cyclic delivery orders on 8,768 small examples, checks both ruler constructions and searches 1,266 pairs of tree shapes on four grids.

`ballots_checks.py` enumerates circular orders through nine names, checks 5,454 small approval profiles, tries every final ballot in four runoff examples and finds the exact three-dissenter maxima for four, six and eight contestants.

`dynamics_checks.py` replays the voting tile, enumerates cup schedules, checks all 215,307 starting partitions through 40 cards and searches for high-scoring rings of up to 1,024 bulbs. The larger ring searches use the upper bound in the lights note.

`cuts_checks.py` verifies a decision in the stick game, samples cuts of 128 polygons and checks ribbon constructions with exact arithmetic. `settings_check.py` uses rational enclosures to verify the opening sequence and all 105 events in the repeating construction.

`checks.py` checks the two bin probabilities using fractions, searches 10,000 convex hulls with seed 1729 and samples the analysis example at 100,000 starting points. The largest midpoint hull area in that run was approximately 0.003000014, below the equilateral value of 0.003007033. The smallest maximum absolute sum over the three grids in the sampled example was 0.076.

## Use the dataset

The 150 UTF-8 files in [data](data) use the same schema, with one record per line. To work on a problem without seeing the preliminary arguments, start with `question` or `lean_statement` alone. From the repository root, extract the walkers question with the following code.

```python
import json
from pathlib import Path
from dataset import VOLUMES
rows = [json.loads(line) for name in VOLUMES
        for line in Path(f"data/{name}.jsonl").read_text(encoding="utf-8").splitlines()]
print(rows[1]["question"])
Path("Track.lean").write_text(rows[1]["lean_statement"], encoding="utf-8")
```

Run `lake env lean Track.lean` in this project to check the extracted statement. The names in `lean_targets` identify exactly what to investigate. A target with a numerical argument asks for the value that makes the proposition true.

| Fields | Contents |
| --- | --- |
| `id`, `title`, `area`, `question`, `status` | Stable identifier, topic, self-contained question and current review status |
| `first_attempt`, `refinement`, `bounds` | Starting idea, reason for changing it and preliminary results |
| `notes_url`, `references` | Worked note and links to related publications |
| `lean_toolchain`, `lean_statement`, `lean_targets`, `supporting_lemmas` | Pinned version, independently compilable source, target names and proved supporting declarations |

For Volumes 1–7 the English questions live in [dataset.py](dataset.py). Later volumes have [editorial files](volumes). After editing those or the Lean sources, run `python dataset.py` followed by `python collection.py` to regenerate the records, reader and indexes. The public entries have no hidden answers or independent test set.

## Corrections and reuse

A reference to a prior solution is as useful as a counterexample. Please [open an issue](https://github.com/skulitom/erdos-elsewhere/issues) with the question ID and the relevant statement, computation or proof. In particular, flag any mismatch between the English and Lean versions.

The original dataset, notes, code and diagrams are released under the [MIT License](LICENSE). Linked publications retain their own terms.
