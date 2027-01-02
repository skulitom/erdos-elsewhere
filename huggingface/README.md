---
pretty_name: "Erdős Elsewhere"
license: mit
language:
  - en
size_categories:
  - n<1K
tags:
  - mathematics
  - lean4
  - formal-mathematics
  - synthetic
  - probability
  - geometry
  - real-analysis
  - fair-division
  - optimization
  - discrete-dynamics
  - cellular-automata
  - social-choice
  - voting-theory
  - metric-geometry
  - trees
  - order-statistics
  - dice
  - combinatorics-on-words
  - subsequences
  - palindromes
  - discrete-tomography
  - combinatorics
  - extremal-problems
configs:
  - config_name: default
    data_files:
      - split: train
        path:
          - data/one-lap.jsonl
          - data/cuts.jsonl
          - data/dynamics.jsonl
          - data/ballots.jsonl
          - data/branches.jsonl
          - data/dice.jsonl
          - data/words.jsonl
          - data/shadows.jsonl
          - data/bridges.jsonl
          - data/chords.jsonl
          - data/rosters.jsonl
          - data/moves.jsonl
          - data/curves.jsonl
          - data/glow.jsonl
          - data/couplings.jsonl
          - data/orders.jsonl
          - data/folds.jsonl
          - data/partners.jsonl
          - data/chains.jsonl
          - data/stopping.jsonl
          - data/turning.jsonl
          - data/tiles.jsonl
          - data/arrows.jsonl
          - data/calls.jsonl
          - data/reunion.jsonl
          - data/parking.jsonl
          - data/echoes.jsonl
          - data/scales.jsonl
          - data/gardens.jsonl
          - data/keys.jsonl
          - data/meanders.jsonl
          - data/tickets.jsonl
          - data/gates.jsonl
          - data/shelves.jsonl
          - data/mosaics.jsonl
          - data/drops.jsonl
          - data/sweeps.jsonl
          - data/brackets.jsonl
          - data/express.jsonl
          - data/hooks.jsonl
          - data/baskets.jsonl
          - data/runners.jsonl
          - data/strings.jsonl
          - data/fireflies.jsonl
          - data/quadrature.jsonl
          - data/bubbles.jsonl
          - data/panels.jsonl
          - data/pockets.jsonl
          - data/coins.jsonl
          - data/homecoming.jsonl
          - data/rafts.jsonl
          - data/lanterns.jsonl
          - data/tables.jsonl
          - data/pivots.jsonl
          - data/friezes.jsonl
          - data/quotas.jsonl
          - data/footprints.jsonl
          - data/stairs.jsonl
          - data/riffles.jsonl
          - data/tents.jsonl
          - data/trends.jsonl
          - data/valleys.jsonl
          - data/mirrors.jsonl
          - data/tropics.jsonl
          - data/leaves.jsonl
          - data/carpets.jsonl
          - data/handles.jsonl
          - data/deals.jsonl
          - data/avalanches.jsonl
          - data/beams.jsonl
          - data/juggling.jsonl
          - data/races.jsonl
          - data/frames.jsonl
          - data/equilibria.jsonl
          - data/crossroads.jsonl
          - data/chasing.jsonl
          - data/cumulants.jsonl
          - data/exclusion.jsonl
          - data/stacks.jsonl
          - data/slices.jsonl
          - data/waiting.jsonl
          - data/petals.jsonl
          - data/catalysts.jsonl
          - data/radii.jsonl
          - data/drifts.jsonl
          - data/promotion.jsonl
          - data/snakes.jsonl
          - data/probes.jsonl
          - data/nodes.jsonl
          - data/impacts.jsonl
          - data/strands.jsonl
          - data/generations.jsonl
          - data/critical.jsonl
          - data/resetting.jsonl
          - data/ramps.jsonl
          - data/linkages.jsonl
          - data/kicks.jsonl
          - data/strips.jsonl
          - data/silence.jsonl
          - data/confluence.jsonl
          - data/voices.jsonl
          - data/ladders.jsonl
          - data/polarizers.jsonl
          - data/dust.jsonl
          - data/flips.jsonl
          - data/rents.jsonl
          - data/contents.jsonl
          - data/powers.jsonl
          - data/stops.jsonl
          - data/hats.jsonl
          - data/switches.jsonl
          - data/rooks.jsonl
          - data/spins.jsonl
---

# Erdős Elsewhere

452 AI-assisted mathematical research questions in 113 volumes. Each entry includes an independently compilable Lean 4 statement, an account of the refinement, preliminary bounds, a worked note and related reading.

**Candidate questions inspired by Paul Erdős.** No question is attributed to him. Novelty, difficulty and open status remain unverified.

[Repository](https://github.com/skulitom/erdos-elsewhere) · [All questions](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md) · [Download the offline reader](https://github.com/skulitom/erdos-elsewhere/raw/refs/heads/main/reader.html)

The reader works offline. It contains the questions, Lean files, Markdown notes and interactive examples. Use the JSONL download button to save the whole split or just the rows matching a search. Links to external publications need an internet connection.

The [EE-400 note](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/one-cut-on-the-circle.md#a-consequence-for-the-earlier-parking-question) revisits the parking bound in [EE-200](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/last-empty-space.md) and gives an informal counterexample. The original question remains in the dataset.

| Volume | Subject | Questions |
| --- | --- | --- |
| [1. One Lap](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-1) | Problems on a circle | [EE-001](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/empty-arc.md) · [EE-002](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/half-a-lap.md) · [EE-003](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/one-start.md) |
| [2. Cuts](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-2) | Fair division | [EE-004](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/announced-cut.md) · [EE-005](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/thirds.md) · [EE-006](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/ribbon.md) · [EE-007](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/settings.md) |
| [3. Repeat](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-3) | Discrete dynamics | [EE-008](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/pixel.md) · [EE-009](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/cups.md) · [EE-010](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/piles.md) · [EE-011](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/lights.md) |
| [4. Ballots](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-4) | Social choice | [EE-012](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/dissent.md) · [EE-013](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/list.md) · [EE-014](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/runoff.md) · [EE-015](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/ranks.md) |
| [5. Branches](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-5) | Tree geometry | [EE-016](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/station.md) · [EE-017](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/leg.md) · [EE-018](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/ruler.md) · [EE-019](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/twins.md) |
| [6. Dice](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-6) | Probability | [EE-020](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/lead.md) · [EE-021](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/cycle.md) · [EE-022](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/team.md) · [EE-023](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/tie.md) |
| [7. Words](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-7) | Combinatorics on words | [EE-024](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/hop.md) · [EE-025](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/queue.md) · [EE-026](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/nest.md) · [EE-027](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/mirror.md) |
| [8. Shadows](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-8) | Discrete tomography | [EE-028](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/rook-shadows.md) · [EE-029](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/paper-shapes.md) · [EE-030](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/hidden-edges.md) · [EE-031](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/hide-rooks.md) |
| [9. Bridges](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-9) | Random walks | [EE-032](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/bridge-snapshots.md) · [EE-033](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/peak-calendar.md) · [EE-034](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/midpoint-queries.md) · [EE-035](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/calling-peaks.md) |
| [10. Chords](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-10) | Circular matchings | [EE-036](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/two-stacks.md) · [EE-037](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/every-length-once.md) · [EE-038](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/indispensable-chord.md) · [EE-039](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/crossing-balance.md) |
| [11. Rosters](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-11) | Scheduling | [EE-040](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/one-day-grace.md) · [EE-041](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/shift-exchange.md) · [EE-042](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/waiting-cost.md) · [EE-043](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/all-handoffs.md) |
| [12. Moves](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-12) | Combinatorial games | [EE-044](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/last-losing-heap.md) · [EE-045](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/doubling-coins.md) · [EE-046](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/three-rows.md) · [EE-047](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/safe-openings.md) |
| [13. Curves](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-13) | Approximation theory | [EE-048](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/imitate-a-coin.md) · [EE-049](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/convex-coin.md) · [EE-050](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/probability-swings.md) · [EE-051](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/fairest-bit.md) |
| [14. Glow](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-14) | Bootstrap percolation | [EE-052](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/one-spare.md) · [EE-053](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/rook-clock.md) · [EE-054](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/diagonal-race.md) · [EE-055](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/first-photo.md) |
| [15. Couplings](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-15) | Optimal transport | [EE-056](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/dice-distance.md) · [EE-057](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/thin-dice.md) · [EE-058](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/one-die-ahead.md) · [EE-059](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/hidden-die.md) |
| [16. Orders](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-16) | Order theory | [EE-060](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/parallel-comparisons.md) · [EE-061](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/adjacent-jumps.md) · [EE-062](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/first-or-average.md) · [EE-063](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/two-rankings.md) |
| [17. Folds](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-17) | Computational origami | [EE-064](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/folding-work.md) · [EE-065](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/one-punch.md) · [EE-066](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/height-ratio.md) · [EE-067](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/stack-order.md) |
| [18. Partners](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-18) | Stable matching | [EE-068](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/rank-span.md) · [EE-069](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/latin-veto.md) · [EE-070](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/uniform-partners.md) · [EE-071](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/random-shifts.md) |
| [19. Chains](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-19) | Convex lattice paths | [EE-072](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/unit-turns.md) · [EE-073](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/area-window.md) · [EE-074](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/popular-step.md) · [EE-075](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/three-steps.md) |
| [20. Stopping](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-20) | Optimal stopping | [EE-076](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/target-blocks.md) · [EE-077](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/skip-a-rank.md) · [EE-078](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/two-prizes.md) · [EE-079](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/median-window.md) |
| [21. Turning points](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-21) | Real polynomials | [EE-080](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/prescribed-turns.md) · [EE-081](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/centered-turns.md) · [EE-082](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/two-gap-sizes.md) · [EE-083](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/nearly-centered.md) |
| [22. Tiles](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-22) | Domino tilings | [EE-084](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/parallel-flips.md) · [EE-085](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/fixed-windows.md) · [EE-086](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/adaptive-windows.md) · [EE-087](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/typical-flips.md) |
| [23. Arrows](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-23) | Geometric balancing | [EE-088](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/small-diameter.md) · [EE-089](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/forced-launch.md) · [EE-090](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/walking-energy.md) · [EE-091](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/two-color-walk.md) |
| [24. Calls](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-24) | Information dissemination | [EE-092](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/four-friends.md) · [EE-093](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/round-orders.md) · [EE-094](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/call-length.md) · [EE-095](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/start-anywhere.md) |
| [25. Reunion](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-25) | Problems across fields | [EE-096](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/cyclic-ballots.md) · [EE-097](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/fair-punch.md) · [EE-098](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/second-look.md) · [EE-099](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/vector-news.md) · [EE-100](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/one-empty-arc.md) |
| [26. Parking](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-26) | Parking functions | [EE-101](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/parking-tail.md) · [EE-102](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/lucky-counts.md) · [EE-103](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/parking-records.md) · [EE-104](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/two-queues.md) |
| [27. Echoes](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-27) | Distance geometry | [EE-105](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/four-missing-marks.md) · [EE-106](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/twice-on-a-ruler.md) · [EE-107](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/hiding-a-gap.md) · [EE-108](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/scrambled-gaps.md) |
| [28. Scales](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-28) | Combinatorial search | [EE-109](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/two-heavy-coins.md) · [EE-110](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/short-weighings.md) · [EE-111](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/three-batches.md) · [EE-112](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/half-full-scale.md) |
| [29. Gardens](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-29) | Growth on graphs | [EE-113](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/missed-days.md) · [EE-114](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/shifted-calendar.md) · [EE-115](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/diamond-deadline.md) · [EE-116](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/longest-bare-run.md) |
| [30. Keys](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-30) | Harmonic analysis | [EE-117](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/every-window.md) · [EE-118](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/rotating-signs.md) · [EE-119](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/both-ends-quiet.md) · [EE-120](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/silent-moments.md) |
| [31. Meanders](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-31) | Planar topology | [EE-121](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/nested-arches.md) · [EE-122](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/one-loop-rotations.md) · [EE-123](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/loop-spectrum.md) · [EE-124](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/meander-detour.md) |
| [32. Tickets](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-32) | Counting and online decisions | [EE-125](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/odd-change.md) · [EE-126](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/opening-the-line.md) · [EE-127](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/separate-drawers.md) · [EE-128](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/cashier-foresight.md) |
| [33. Gates](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-33) | Boolean functions | [EE-129](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/shallow-switches.md) · [EE-130](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/nearly-fair-gates.md) · [EE-131](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/switching-leaders.md) · [EE-132](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/hidden-routes.md) |
| [34. Shelves](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-34) | Combinatorial dynamics | [EE-133](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/shelf-histograms.md) · [EE-134](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/far-apart-books.md) · [EE-135](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/back-of-shelf.md) · [EE-136](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/missing-book.md) |
| [35. Mosaics](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-35) | Geometric dissections | [EE-137](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/different-tiles.md) · [EE-138](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/squared-saws.md) · [EE-139](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/row-denominators.md) · [EE-140](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/ancestral-cuts.md) |
| [36. Drops](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-36) | Approximation and refinement | [EE-141](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/excess-gaps.md) · [EE-142](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/log-gap-rigidity.md) · [EE-143](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/integer-refinement.md) · [EE-144](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/two-gaps-three.md) |
| [37. Sweeps](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-37) | Averaging on graphs | [EE-145](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/straight-sweep.md) · [EE-146](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/changing-sweeps.md) · [EE-147](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/average-to-the-right.md) · [EE-148](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/defer-the-drop.md) |
| [38. Brackets](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-38) | Tournament theory | [EE-149](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/fair-brackets.md) · [EE-150](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/anyone-can-win.md) · [EE-151](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/one-seed-swap.md) · [EE-152](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/universal-draws.md) |
| [39. Express](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-39) | Graph spanners | [EE-153](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/express-mileage.md) · [EE-154](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/express-bottleneck.md) · [EE-155](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/three-departures.md) · [EE-156](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/closed-stop.md) |
| [40. Hooks](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-40) | Integer partitions | [EE-157](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/two-diagram-readings.md) · [EE-158](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/unbroken-hooks.md) · [EE-159](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/short-hooks.md) · [EE-160](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/moving-champions.md) |
| [41. Baskets](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-41) | Ordinal fair division | [EE-161](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/counting-baskets.md) · [EE-162](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/trading-baskets.md) · [EE-163](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/cutting-baskets.md) · [EE-164](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/three-judges.md) |
| [42. Runners](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-42) | Incidence geometry | [EE-165](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/runners-on-time.md) · [EE-166](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/crowded-photographs.md) · [EE-167](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/quietest-frame.md) · [EE-168](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/runners-in-threes.md) |
| [43. Strings](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-43) | Spectral theory | [EE-169](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/three-strings.md) · [EE-170](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/two-determinants.md) · [EE-171](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/spaced-spikes.md) · [EE-172](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/two-wells.md) |
| [44. Fireflies](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-44) | Pursuit games | [EE-173](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/resting-firefly.md) · [EE-174](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/failed-flashes.md) · [EE-175](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/rotating-lamps.md) · [EE-176](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/four-step-arms.md) |
| [45. Quadrature](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-45) | Numerical integration | [EE-177](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/keep-the-samples.md) · [EE-178](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/one-more-subinterval.md) · [EE-179](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/missing-sample-sites.md) · [EE-180](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/diagonal-free-samples.md) |
| [46. Bubbles](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-46) | Sorting networks | [EE-181](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/waiting-to-swap.md) · [EE-182](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/turning-cards.md) · [EE-183](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/same-busy-gaps.md) · [EE-184](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/old-neighbors.md) |
| [47. Panels](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-47) | Electrical networks | [EE-185](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/one-broken-wire.md) · [EE-186](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/slit-in-a-grid.md) · [EE-187](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/spacing-bridges.md) · [EE-188](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/corners-and-wires.md) |
| [48. Pockets](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-48) | Bin packing | [EE-189](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/bigger-pockets.md) · [EE-190](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/shuffle-the-parcels.md) · [EE-191](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/first-two-parcels.md) · [EE-192](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/ring-of-parcels.md) |
| [49. Coins](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-49) | Geometric packing | [EE-193](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/disks-in-the-gaps.md) · [EE-194](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/reverse-some-coins.md) · [EE-195](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/farey-coins.md) · [EE-196](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/one-more-set.md) |
| [50. Homecoming](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-50) | Problems across fields | [EE-197](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/repair-a-ranking.md) · [EE-198](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/flash-on-a-loop.md) · [EE-199](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/copper-and-switches.md) · [EE-200](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/last-empty-space.md) |
| [51. Rafts](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-51) | Sticky particle dynamics | [EE-201](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/hurry-to-merge.md) · [EE-202](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/direct-the-collisions.md) · [EE-203](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/one-second-polynomial.md) · [EE-204](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/the-last-impact.md) |
| [52. Lanterns](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-52) | Potential theory | [EE-205](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/two-pairs-of-lamps.md) · [EE-206](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/shade-the-glare.md) · [EE-207](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/how-many-light-readings.md) · [EE-208](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/brightest-spots.md) |
| [53. Tables](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-53) | Nonassociative algebra | [EE-209](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/four-damaged-cells.md) · [EE-210](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/only-forced-triples.md) · [EE-211](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/a-secret-triangle.md) · [EE-212](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/nine-identical-letters.md) |
| [54. Pivots](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-54) | Numerical linear algebra | [EE-213](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/a-costly-tie.md) · [EE-214](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/a-choir-of-pivots.md) · [EE-215](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/fractional-pivots.md) · [EE-216](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/pivots-in-a-circle.md) |
| [55. Friezes](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-55) | Conway–Coxeter friezes | [EE-217](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/identical-frieze-bags.md) · [EE-218](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/room-for-new-integers.md) · [EE-219](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/the-second-sum.md) · [EE-220](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/adding-the-cheapest-ear.md) |
| [56. Quotas](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-56) | Cooperative game theory | [EE-221](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/pivots-by-the-prefix.md) · [EE-222](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/one-fair-threshold.md) · [EE-223](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/joining-two-votes.md) · [EE-224](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/randomize-the-threshold.md) |
| [57. Footprints](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-57) | Algebraic area of lattice walks | [EE-225](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/area-on-a-grid.md) · [EE-226](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/four-corners-of-the-walk.md) · [EE-227](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/erase-the-area.md) · [EE-228](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/no-step-back.md) |
| [58. Stairs](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-58) | Monomial ideals | [EE-229](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/small-square.md) · [EE-230](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/square-remembers.md) · [EE-231](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/stair-settles.md) · [EE-232](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/full-stairs.md) |
| [59. Riffles](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-59) | Card shuffling | [EE-233](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/packets-in-step.md) · [EE-234](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/tail-of-shuffle.md) · [EE-235](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/deck-tour.md) · [EE-236](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/packet-pairs.md) |
| [60. Tents](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-60) | Approximate convexity | [EE-237](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/tent-crown.md) · [EE-238](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/mirror-tent.md) · [EE-239](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/uneven-tent.md) · [EE-240](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/few-radii.md) |
| [61. Trends](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-61) | Robust statistics | [EE-241](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/steepest-window.md) · [EE-242](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/median-of-rows.md) · [EE-243](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/turn-the-record.md) · [EE-244](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/opposite-trends.md) |
| [62. Valleys](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-62) | Persistent homology | [EE-245](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/same-valleys.md) · [EE-246](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/barcode-coincidence.md) · [EE-247](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/last-deep-valley.md) · [EE-248](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/valley-reversals.md) |
| [63. Mirrors](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-63) | Lattice optics | [EE-249](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/single-mirror-loop.md) · [EE-250](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/shortest-escape.md) · [EE-251](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/mirror-histogram.md) · [EE-252](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/light-reaches.md) |
| [64. Tropics](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-64) | Max-plus algebra | [EE-253](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/two-tropical-rings.md) · [EE-254](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/tropical-delay.md) · [EE-255](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/tropical-clock.md) · [EE-256](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/stationary-scores.md) |
| [65. Leaves](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-65) | Alphabetic coding | [EE-257](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/alternating-leaves.md) · [EE-258](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/fibonacci-trees.md) · [EE-259](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/rotate-optima.md) · [EE-260](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/myopic-merges.md) |
| [66. Carpets](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-66) | Analysis on fractals | [EE-261](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/largest-hole.md) · [EE-262](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/best-carpet-hubs.md) · [EE-263](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/carpet-bends.md) · [EE-264](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/carpet-corners.md) |
| [67. Handles](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-67) | Combinatorial topology | [EE-265](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/genus-span.md) · [EE-266](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/undo-a-handle.md) · [EE-267](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/short-bands.md) · [EE-268](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/genus-zeros.md) |
| [68. Deals](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-68) | Nontransitive probability | [EE-269](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/spaced-dice.md) · [EE-270](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/dice-histogram.md) · [EE-271](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/balance-by-chance.md) · [EE-272](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/area-of-a-deal.md) |
| [69. Avalanches](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-69) | Self-organized criticality | [EE-273](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/shrinking-spills.md) · [EE-274](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/sand-clock.md) · [EE-275](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/thin-first-spill.md) · [EE-276](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/cross-source.md) |
| [70. Beams](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-70) | Discrete calculus of variations | [EE-277](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/missing-beam-areas.md) · [EE-278](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/beam-stability.md) · [EE-279](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/floor-of-a-beam.md) · [EE-280](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/rounding-a-beam.md) |
| [71. Juggling](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-71) | Enumerative dynamics | [EE-281](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/six-beat-jumps.md) · [EE-282](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/where-to-rest.md) · [EE-283](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/density-of-rests.md) · [EE-284](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/exchanging-landings.md) |
| [72. Races](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-72) | Probability on words | [EE-285](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/rightward-reply.md) · [EE-286](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/safe-pairs.md) · [EE-287](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/three-way-coin-race.md) · [EE-288](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/tie-at-one-bias.md) |
| [73. Frames](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-73) | Convex geometry | [EE-289](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/three-surviving-segments.md) · [EE-290](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/odd-frame-area.md) · [EE-291](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/two-smaller-frames.md) · [EE-292](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/seven-directions.md) |
| [74. Equilibria](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-74) | Zero-sum games | [EE-293](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/uniform-after-an-upset.md) · [EE-294](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/how-many-moves-disappear.md) · [EE-295](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/choosing-the-same-move.md) · [EE-296](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/turning-one-player.md) |
| [75. Crossroads](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-75) | Problems across fields | [EE-297](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/balanced-mergers.md) · [EE-298](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/secret-patterns.md) · [EE-299](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/backward-current.md) · [EE-300](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/one-hole-on-the-ring.md) |
| [76. Chasing](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-76) | Polygonal heat flow | [EE-301](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/square-efficiency.md) · [EE-302](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/square-crossover.md) · [EE-303](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/area-reversals.md) · [EE-304](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/last-wrong-turn.md) |
| [77. Cumulants](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-77) | Free probability | [EE-305](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/free-envelope.md) · [EE-306](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/cumulant-signs.md) · [EE-307](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/cumulant-barrier.md) · [EE-308](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/equal-radii.md) |
| [78. Exclusion](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-78) | Lattice gases | [EE-309](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/quiet-square.md) · [EE-310](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/corner-reach.md) · [EE-311](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/rook-cracks.md) · [EE-312](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/rook-parity.md) |
| [79. Stacks](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-79) | Permutation dynamics | [EE-313](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/stack-circle.md) · [EE-314](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/stack-compass.md) · [EE-315](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/stack-thirds.md) · [EE-316](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/stack-collisions.md) |
| [80. Slices](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-80) | Convex geometry | [EE-317](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/wide-cube.md) · [EE-318](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/thin-cube.md) · [EE-319](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/cube-overtakes.md) · [EE-320](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/slice-fingerprint.md) |
| [81. Waiting](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-81) | Queueing theory | [EE-321](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/quiet-appointments.md) · [EE-322](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/closing-delay.md) · [EE-323](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/late-overrun.md) · [EE-324](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/clear-at-closing.md) |
| [82. Petals](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-82) | Knot theory | [EE-325](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/petal-spirals.md) · [EE-326](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/petal-switch.md) · [EE-327](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/petal-gaps.md) · [EE-328](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/petal-silence.md) |
| [83. Catalysts](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-83) | Majorization | [EE-329](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/small-catalyst.md) · [EE-330](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/catalyst-menu.md) · [EE-331](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/common-catalyst.md) · [EE-332](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/three-or-four.md) |
| [84. Radii](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-84) | Discrete conformal geometry | [EE-333](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/two-large-circles.md) · [EE-334](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/large-wall.md) · [EE-335](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/circle-pulse.md) · [EE-336](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/circle-notch.md) |
| [85. Drifts](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-85) | Markov chains | [EE-337](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/single-drift.md) · [EE-338](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/double-drift.md) · [EE-339](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/drift-range.md) · [EE-340](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/drift-return.md) |
| [86. Promotion](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-86) | Young tableaux | [EE-341](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/long-promotion.md) · [EE-342](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/promotion-exits.md) · [EE-343](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/promotion-spread.md) · [EE-344](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/promotion-sensor.md) |
| [87. Snakes](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-87) | Planar topology | [EE-345](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/snake-boundary.md) · [EE-346](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/snake-bends.md) · [EE-347](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/snake-burst.md) · [EE-348](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/snake-span.md) |
| [88. Probes](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-88) | Decision theory | [EE-349](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/probe-detour.md) · [EE-350](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/probe-exponent.md) · [EE-351](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/probe-twins.md) · [EE-352](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/probe-pivot.md) |
| [89. Nodes](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-89) | Approximation theory | [EE-353](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/node-drift.md) · [EE-354](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/node-ties.md) · [EE-355](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/node-loss.md) · [EE-356](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/node-descent.md) |
| [90. Impacts](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-90) | Mathematical mechanics | [EE-357](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/impact-count.md) · [EE-358](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/impact-arrival.md) · [EE-359](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/impact-finish.md) · [EE-360](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/impact-echo.md) |
| [91. Strands](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-91) | Fair division | [EE-361](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/strand-choices.md) · [EE-362](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/strand-length.md) · [EE-363](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/strand-singles.md) · [EE-364](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/strand-repair.md) |
| [92. Generations](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-92) | Branching processes | [EE-365](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/branch-correction.md) · [EE-366](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/branch-singleton.md) · [EE-367](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/branch-pair.md) · [EE-368](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/branch-shuffle.md) |
| [93. Critical](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-93) | Complex analysis | [EE-369](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/critical-edge.md) · [EE-370](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/critical-gap.md) · [EE-371](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/critical-moment.md) · [EE-372](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/critical-reach.md) |
| [94. Resetting](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-94) | Automata theory | [EE-373](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/reset-funnel.md) · [EE-374](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/reset-choices.md) · [EE-375](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/reset-parity.md) · [EE-376](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/reset-deletion.md) |
| [95. Ramps](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-95) | Traffic equilibria | [EE-377](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/ramp-variance.md) · [EE-378](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/ramp-leverage.md) · [EE-379](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/ramp-greedy.md) · [EE-380](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/ramp-corners.md) |
| [96. Linkages](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-96) | Topology of configuration spaces | [EE-381](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/linkage-budget.md) · [EE-382](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/linkage-peaks.md) · [EE-383](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/linkage-profiles.md) · [EE-384](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/linkage-random.md) |
| [97. Kicks](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-97) | Geometric integration | [EE-385](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/kick-fourth.md) · [EE-386](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/kick-energy.md) · [EE-387](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/kick-traces.md) · [EE-388](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/kick-growth.md) |
| [98. Strips](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-98) | Representation theory | [EE-389](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/strip-staircase.md) · [EE-390](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/strip-layers.md) · [EE-391](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/strip-twins.md) · [EE-392](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/strip-output.md) |
| [99. Silence](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-99) | Epistemic logic | [EE-393](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/silence-longest.md) · [EE-394](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/silence-fastest.md) · [EE-395](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/silence-fragile.md) · [EE-396](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/silence-instant.md) |
| [100. Confluence](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-100) | Problems across fields | [EE-397](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/stacked-petals.md) · [EE-398](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/particle-questions.md) · [EE-399](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/branching-habitats.md) · [EE-400](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/one-cut-on-the-circle.md) |
| [101. Voices](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-101) | Opinion dynamics | [EE-401](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/voice-camps.md) · [EE-402](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/voice-nine.md) · [EE-403](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/voice-ripple.md) · [EE-404](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/voice-clock.md) |
| [102. Ladders](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-102) | Spanning trees | [EE-405](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/ladder-ends.md) · [EE-406](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/ladder-seam.md) · [EE-407](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/ladder-echo.md) · [EE-408](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/ladder-weight.md) |
| [103. Polarizers](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-103) | Mathematical optics | [EE-409](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/polarizer-block.md) · [EE-410](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/polarizer-strays.md) · [EE-411](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/polarizer-pair.md) · [EE-412](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/polarizer-coin.md) |
| [104. Dust](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-104) | Fractal approximation | [EE-413](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/dust-odd.md) · [EE-414](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/dust-corners.md) · [EE-415](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/dust-centers.md) · [EE-416](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/dust-unequal.md) |
| [105. Flips](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-105) | Discrete geometry | [EE-417](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/flip-strict.md) · [EE-418](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/flip-optima.md) · [EE-419](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/flip-barrier.md) · [EE-420](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/flip-trap.md) |
| [106. Rents](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-106) | Mathematical economics | [EE-421](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/rent-common.md) · [EE-422](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/rent-cycle.md) · [EE-423](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/rent-balance.md) · [EE-424](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/rent-typical.md) |
| [107. Contents](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-107) | Representation theory | [EE-425](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/content-gaps.md) · [EE-426](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/content-overlap.md) · [EE-427](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/content-center.md) · [EE-428](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/content-paths.md) |
| [108. Powers](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-108) | Metric geometry | [EE-429](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/power-tripod.md) · [EE-430](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/power-comb.md) · [EE-431](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/power-binary.md) · [EE-432](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/power-levels.md) |
| [109. Stops](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-109) | Facility location | [EE-433](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/stop-slack.md) · [EE-434](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/stop-profile.md) · [EE-435](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/stop-closure.md) · [EE-436](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/stop-grid.md) |
| [110. Hats](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-110) | Local guessing games | [EE-437](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/hat-fraction.md) · [EE-438](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/hat-mirror.md) · [EE-439](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/hat-windows.md) · [EE-440](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/hat-period.md) |
| [111. Switches](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-111) | Experimental design | [EE-441](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/switch-linear.md) · [EE-442](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/switch-square.md) · [EE-443](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/switch-repeats.md) · [EE-444](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/switch-crossings.md) |
| [112. Rooks](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-112) | Geometric discrepancy | [EE-445](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/rook-step.md) · [EE-446](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/rook-one.md) · [EE-447](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/rook-random.md) · [EE-448](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/rook-triple.md) |
| [113. Spins](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md#volume-113) | Statistical mechanics | [EE-449](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/spin-spread.md) · [EE-450](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/spin-middle.md) · [EE-451](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/spin-zero.md) · [EE-452](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/spin-field.md) |

## Load a question

```python
from datasets import load_dataset

rows = load_dataset("Skulitom/erdos-elsewhere", split="train")
print(rows[0]["question"])
print(rows[0]["lean_statement"])
```

The single public split contains 452 records in ID order. Use the `id` field to select a particular question. There is no answer key, held-out set or difficulty label. The split name is a loading convention.

## What each row contains

- `id`, `title`, `area`, `question` and `status` identify the problem. The question stands alone.
- `first_attempt` and `refinement` explain how a broad idea became a specific target.
- `bounds`, `notes_url` and `references` give preliminary mathematical results, a worked note and related reading. Hide these columns for an unaided attempt.
- `lean_toolchain`, `lean_statement` and `lean_targets` give the version, complete Lean source for the problem and names of the target propositions. Some targets take a proposed numerical answer as an argument.
- `supporting_lemmas` lists separate proved declarations. The [catalog](https://github.com/skulitom/erdos-elsewhere/blob/main/catalog.md) links their sources.

## Construction and limits

The collection was developed with OpenAI Codex by brainstorming questions, checking special cases, seeking counterexamples, searching for related work and refining the statements. The examples and bounds in the notes are included to make the questions easier to investigate. The literature search was limited and the notes have not been independently refereed.

All 452 statement snippets were type-checked separately with Lean and mathlib v4.19.0. The 1993 listed supporting lemmas were checked without unfinished proofs. The main questions remain propositions to investigate. The formal checks cover selected steps in the notes and cannot establish that the natural-language questions are novel or that the translations capture every intended detail.

For corrections or prior references, [open an issue with the question ID](https://github.com/skulitom/erdos-elsewhere/issues). Original material is available under the [MIT License](https://huggingface.co/datasets/Skulitom/erdos-elsewhere/blob/main/LICENSE).
