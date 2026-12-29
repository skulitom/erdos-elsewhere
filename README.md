# Erdős Elsewhere · One Lap

Two walkers set off around a park, half a lap apart. They keep the same speed and direction. **Which shape of park makes their midpoint trace the largest convex hull?**

That is one of three questions in *One Lap*. Each starts with an experiment on a loop of length one. Each asks what happens at an extreme. The collection borrows Paul Erdős’s taste for short, concrete questions. These are AI-assisted proposals, and none is attributed to Erdős.

![Three diagrams showing a circle with a missing sector, the midpoint of two walkers on a triangle, and a trail sampled four times](one-lap.svg)

[Download the interactive demo](https://github.com/skulitom/erdos-elsewhere/raw/refs/heads/main/one-lap.html) · [Browse the dataset on Hugging Face](https://huggingface.co/datasets/Skulitom/erdos-elsewhere) · [Read the Lean statements](OneLap/Questions.lean)

Open the downloaded HTML file in a browser. It works offline. Shuffle the points, change the park, or move the first reading along the trail.

## Three questions

### [EE-001 · The longest empty arc](notes/empty-arc.md)

Every point is uniform on the circle and every pair is independent. What is the largest possible expected gap? With 100 points, one construction **always** leaves at least a whole eleventh of the lap empty. For $n$ points the scale is $1/\sqrt n$. Does the normalized maximum converge, and to what?

### [EE-002 · Half a lap apart](notes/half-a-lap.md)

Give every park perimeter one. On a square the mark never moves. On an equilateral triangle it traces a triangle with sides a quarter as long. Can any convex track enclose more than $\sqrt{3}/576$ in the convex hull of its marks? The note settles the comparison among triangles and gives a weaker bound for all convex tracks.

### [EE-003 · One start for every grid](notes/one-start.md)

Estimate the mean height of a circular trail by taking 1, 2, 4, 8, … evenly spaced readings, always starting at the same point. Each grid alone can be exact. What error can one start guarantee on every grid if height changes by at most the distance walked? The note gives a trail on which adding the four-point grid strictly increases the best worst-case error.

## What has been checked

**Candidate** means the question has a precise formulation and some preliminary analysis. Novelty, open status and difficulty have not been established. The notes link to related literature and give arguments that still need independent review.

[Questions.lean](OneLap/Questions.lean) defines each research target as a proposition. No research target is assumed as an axiom. The supporting proofs are in [Bounds.lean](OneLap/Bounds.lean) and [Witness.lean](OneLap/Witness.lean).

| Topic | Lean 4 checks | Further arguments in the note |
| --- | --- | --- |
| Probability | Deleting points, the two slot-count formulas, and algebra for the window bound | Constructing the joint law, averaging over windows, and the two-window refinement |
| Convex geometry | Stationary marks and zero area under symmetry, a product inequality, and the last triangle perimeter step | Reduction to the side lengths and the bound for arbitrary tracks |
| Real analysis | Restricting grids, the folded example's area identity and error inequality for every real coordinate | Extension to a periodic trail, integration, the sharp two-grid result and the bound over all grids |

Lean checks the definitions for type correctness and the listed proofs against those definitions. Matching each formalization to its informal intent is a separate review task. The numerical experiments are finite checks.

## Reproduce the results

Use Lean 4 with Lake and Python 3.10 or newer. The repository pins Lean and mathlib to v4.19.0. The Python scripts use only the standard library.

```sh
lake exe cache get
lake build
python verify.py
python checks.py
```

The first command downloads precompiled mathlib files. `verify.py` checks the dataset against its sources, compiles each row as a separate Lean file, checks its target names and prints the axiom dependencies of the 12 listed lemmas. On the initial run those dependencies were limited to `propext`, `Classical.choice` and `Quot.sound`.

`checks.py` checks the two bin probabilities using fractions, searches 10,000 convex hulls with seed 1729 and samples the analysis example at 100,000 starting points. The largest midpoint hull area in that run was approximately 0.003000014, below the equilateral value of 0.003007033. The smallest maximum absolute sum over the three grids in the sampled example was 0.076.

## Use the dataset

[one-lap.jsonl](data/one-lap.jsonl) contains three UTF-8 JSON objects, one per line. To work on a problem without seeing the preliminary arguments, start with `question` or `lean_statement` alone. For example, from the repository root,

```python
import json
from pathlib import Path

rows = [json.loads(line) for line in
        Path("data/one-lap.jsonl").read_text(encoding="utf-8").splitlines()]
print(rows[1]["question"])
Path("Track.lean").write_text(rows[1]["lean_statement"], encoding="utf-8")
```

Run `lake env lean Track.lean` in this project to check the extracted statement. The names in `lean_targets` identify exactly what to investigate. A target with a real argument asks for the value that makes the proposition true.

| Fields | Contents |
| --- | --- |
| `id`, `title`, `area`, `question`, `status` | Stable identifier, topic, self-contained question and current review status |
| `first_attempt`, `refinement`, `bounds` | Starting idea, reason for changing it and preliminary results |
| `notes_url`, `references` | Worked note and links to related publications |
| `lean_toolchain`, `lean_statement`, `lean_targets`, `supporting_lemmas` | Pinned version, independently compilable source, target names and proved supporting declarations |

Edit [dataset.py](dataset.py) and the Lean sources, then run `python dataset.py` to regenerate the JSONL. The three public entries have no hidden answers or independent test set.

## Corrections and reuse

A reference to a prior solution is as useful as a counterexample. Please [open an issue](https://github.com/skulitom/erdos-elsewhere/issues) with the question ID and the relevant statement, computation or proof. In particular, flag any mismatch between the English and Lean versions.

The original dataset, notes, code and diagrams are released under the [MIT License](LICENSE). Linked publications retain their own terms.
