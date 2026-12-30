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
---

# Erdős Elsewhere

Twenty-seven AI-assisted research questions in seven volumes. **One Lap** explores a loop of length one. **Cuts** asks what happens when you divide a stick, a sheet, a ribbon or a square. **Repeat** explores discrete dynamics through a voting grid, five cups of water, a card game and a ring of lights. **Ballots** asks how much a majority can hide about individual rankings, who gets represented and what a single voter can change. **Branches** explores the geometry of trees through a moving station, a courier’s route, a missing ruler and a pair of maps. **Dice** asks how the odds change with the scoring rule, the number of rolls and the people at the table. **Words** asks how far two letters can take us, from a message on broken tiles to two readers sharing a line, scattered patterns and the cost of making palindromes.

Each entry pairs a short mathematical question with independently compilable Lean 4 definitions, notes on how the idea evolved, preliminary bounds and links to related work.

**These are candidate questions.** They are inspired by Paul Erdős’s problem-posing style. They were not posed by him. Novelty, difficulty and open status remain unverified.

[Source, Lean proofs and reproducible checks](https://github.com/skulitom/erdos-elsewhere) · [Download One Lap](https://github.com/skulitom/erdos-elsewhere/raw/refs/heads/main/one-lap.html) · [Download Cuts](https://github.com/skulitom/erdos-elsewhere/raw/refs/heads/main/cuts.html) · [Download Repeat](https://github.com/skulitom/erdos-elsewhere/raw/refs/heads/main/dynamics.html) · [Download Ballots](https://github.com/skulitom/erdos-elsewhere/raw/refs/heads/main/ballots.html) · [Download Branches](https://github.com/skulitom/erdos-elsewhere/raw/refs/heads/main/branches.html) · [Download Dice](https://github.com/skulitom/erdos-elsewhere/raw/refs/heads/main/dice.html) · [Download Words](https://github.com/skulitom/erdos-elsewhere/raw/refs/heads/main/words.html)

| ID | Question | Field |
| --- | --- | --- |
| [EE-001](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/empty-arc.md) | How long an empty arc can pairwise independent points leave on average? | Probability |
| [EE-002](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/half-a-lap.md) | Which convex track gives two walkers half a lap apart the largest midpoint hull? | Convex geometry |
| [EE-003](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/one-start.md) | Can one starting point keep sampling errors small through every doubling of the grid? | Real analysis |
| [EE-004](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/announced-cut.md) | How many cuts can you save by hearing the fraction before choosing a stick? | Probability |
| [EE-005](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/thirds.md) | Can the midpoints of all one-third cuts surround more than a sixth of a convex sheet? | Convex geometry |
| [EE-006](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/ribbon.md) | How evenly can three cuts divide a ribbon whose neighboring weights differ by at most one? | Fair division |
| [EE-007](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/settings.md) | Can three cut ratios keep a square optimally subdivided forever? | Geometric optimization |
| [EE-008](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/pixel.md) | Can one pixel change seven times under majority voting if we look every other tick? | Discrete dynamics |
| [EE-009](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/cups.md) | Can one of five cups hit the nearest grid point to one fifth at every even deadline? | Pairwise averaging |
| [EE-010](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/piles.md) | If each distinct pile height contributes one card, is the single pile uniquely slowest to settle? | Discrete dynamics |
| [EE-011](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/lights.md) | On a ring of lights, is the runner-up obtained by inverting the winning pattern? | Discrete dynamics |
| [EE-012](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/dissent.md) | How much freedom do voters have near a two-thirds majority around a circle? | Social choice |
| [EE-013](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/list.md) | Can one list guarantee at least (1+√5)/4 of the best coverage at every committee size? | Approval voting |
| [EE-014](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/runoff.md) | How few voters suffice to let one last ballot choose among n−2 runoff winners? | Social choice |
| [EE-015](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/ranks.md) | If at most three judges reverse any pair, how many can get every single position wrong? | Rank aggregation |
| [EE-016](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/station.md) | Can the optimal station travel more than half the diameter as the distance exponent increases? | Metric geometry |
| [EE-017](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/leg.md) | Can a courier minimize the longest leg and still travel at most four times the tree’s length? | Tree metrics |
| [EE-018](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/ruler.md) | How many rulers recover every leaf distance even if one ruler disappears? | Metric geometry |
| [EE-019](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/twins.md) | Can two trees of length k hold more than k²+1 labels with all combined distances at least two? | Metric geometry |
| [EE-020](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/lead.md) | How many faces let the favorite change repeatedly as each die gets more rolls? | Order statistics |
| [EE-021](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/cycle.md) | Can every win in a three-die cycle reach 61% under both high and low rules? | Nontransitive dice |
| [EE-022](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/team.md) | Can a team of two win 53% of four-player games if every pair and trio is fair? | Probability and fairness |
| [EE-023](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/tie.md) | Can a fixed scoring rule keep two-way ties for first above 20.1% in the lower limit? | Extreme values |
| [EE-024](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/hop.md) | Do you need 4k tiles to spell every k-letter message after any one tile breaks? | Subsequences with gaps |
| [EE-025](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/queue.md) | How much text must two readers skip to keep their copies identical and their lengths close? | Twins in words |
| [EE-026](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/nest.md) | Do four blocks always maximize the smaller of the ABBA and BAAB counts? | Pattern counts |
| [EE-027](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/mirror.md) | Do the costliest palindrome repairs approach five coins per 22 letters? | Palindromic partitions |

## Load a question

```python
from datasets import load_dataset

rows = load_dataset("Skulitom/erdos-elsewhere", split="train")
print(rows[0]["question"])
print(rows[0]["lean_statement"])
```

The single public split contains all twenty-seven records. The first twenty-three records are unchanged. Use the `id` field to select a particular question. There is no answer key, held-out set or difficulty label. The split name is a loading convention.

## What each row contains

- `id`, `title`, `area`, `question` and `status` identify the problem. The question stands alone.
- `first_attempt` and `refinement` explain how a broad idea became a specific target.
- `bounds`, `notes_url` and `references` give preliminary mathematical results, a worked note and related reading. Hide these columns for an unaided attempt.
- `lean_toolchain`, `lean_statement` and `lean_targets` give the version, complete Lean source for the problem and names of the target propositions. Some targets take a proposed numerical answer as an argument.
- `supporting_lemmas` lists separate declarations proved in [One Lap](https://github.com/skulitom/erdos-elsewhere/tree/main/OneLap), [Cuts](https://github.com/skulitom/erdos-elsewhere/tree/main/Cuts), [Repeat](https://github.com/skulitom/erdos-elsewhere/tree/main/Dynamics), [Ballots](https://github.com/skulitom/erdos-elsewhere/tree/main/Ballots), [Branches](https://github.com/skulitom/erdos-elsewhere/tree/main/Branches), [Dice](https://github.com/skulitom/erdos-elsewhere/tree/main/Dice) or [Words](https://github.com/skulitom/erdos-elsewhere/tree/main/Words).

## Construction and limits

The collection was developed with OpenAI Codex by brainstorming questions, checking special cases, seeking counterexamples, searching for related work and refining the statements. The examples and bounds in the notes are included to make the questions easier to investigate. The literature search was limited and the notes have not been independently refereed.

All twenty-seven statement snippets were type-checked separately with Lean and mathlib v4.19.0. The 226 listed supporting lemmas were checked without unfinished proofs. The main questions remain propositions to investigate. The formal checks cover selected steps in the notes and cannot establish that the natural-language questions are novel or that the translations capture every intended detail.

For corrections or prior references, [open an issue with the question ID](https://github.com/skulitom/erdos-elsewhere/issues). Original material is available under the [MIT License](https://huggingface.co/datasets/Skulitom/erdos-elsewhere/blob/main/LICENSE).
