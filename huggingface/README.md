---
pretty_name: "Erdős Elsewhere · One Lap"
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
configs:
  - config_name: default
    data_files:
      - split: train
        path: data/one-lap.jsonl
---

# Erdős Elsewhere · One Lap

Three AI-assisted research questions about a lap of length one. Each entry pairs a short mathematical question with independently compilable Lean 4 definitions, notes on how the idea evolved, preliminary bounds and links to related work.

**These are candidate questions.** They are inspired by Paul Erdős’s problem-posing style. They were not posed by him. Novelty, difficulty and open status remain unverified.

[Source, Lean proofs and reproducible checks](https://github.com/skulitom/erdos-elsewhere) · [Download the offline interactive demo](https://github.com/skulitom/erdos-elsewhere/raw/refs/heads/main/one-lap.html)

| ID | Question | Field |
| --- | --- | --- |
| [EE-001](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/empty-arc.md) | How long an empty arc can pairwise independent points leave on average? | Probability |
| [EE-002](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/half-a-lap.md) | Which convex track gives two walkers half a lap apart the largest midpoint hull? | Convex geometry |
| [EE-003](https://github.com/skulitom/erdos-elsewhere/blob/main/notes/one-start.md) | Can one starting point keep sampling errors small through every doubling of the grid? | Real analysis |

## Load a question

```python
from datasets import load_dataset

rows = load_dataset("Skulitom/erdos-elsewhere", split="train")
print(rows[0]["question"])
print(rows[0]["lean_statement"])
```

The single public split contains all three records. It has no answer key, held-out set or difficulty labels. The split name is a loading convention.

## What each row contains

- `id`, `title`, `area`, `question` and `status` identify the problem. The question stands alone.
- `first_attempt` and `refinement` explain how a broad idea became a specific target.
- `bounds`, `notes_url` and `references` give preliminary mathematical results, a worked note and related reading. Hide these columns for an unaided attempt.
- `lean_toolchain`, `lean_statement` and `lean_targets` give the version, complete Lean source for the problem and names of the target propositions. Some targets take a proposed real constant as an argument.
- `supporting_lemmas` lists separate declarations proved in the [Lean project](https://github.com/skulitom/erdos-elsewhere/tree/main/OneLap).

## Construction and limits

The collection was developed with OpenAI Codex by brainstorming loop-based questions, checking special cases, seeking counterexamples, searching for related work and refining the statements. The examples and bounds in the notes are included to make the questions easier to investigate. The literature search was limited and the notes have not been independently refereed.

All three statement snippets were type-checked separately with Lean and mathlib v4.19.0. The 12 listed supporting lemmas were checked without unfinished proofs. The main questions remain propositions to investigate. The formal checks cover selected steps in the notes and cannot establish that the natural-language questions are novel or that the translations capture every intended detail.

For corrections or prior references, [open an issue with the question ID](https://github.com/skulitom/erdos-elsewhere/issues). Original material is available under the [MIT License](https://huggingface.co/datasets/Skulitom/erdos-elsewhere/blob/main/LICENSE).
