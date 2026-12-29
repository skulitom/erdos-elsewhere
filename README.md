# Erdős Elsewhere

Seven short mathematical questions in two volumes. Each starts with an experiment, then asks for a sharp bound or a way to beat one. The collection borrows Paul Erdős’s taste for concrete questions. These are AI-assisted proposals, and none is attributed to Erdős.

[Browse all seven on Hugging Face](https://huggingface.co/datasets/Skulitom/erdos-elsewhere) · [Lean proofs and checks](#what-has-been-checked) · [Dataset format](#use-the-dataset)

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

Each research target is defined as a proposition. No target is assumed as an axiom. The [Cuts files](Cuts) place the supporting proofs after each question. One Lap separates its [questions](OneLap/Questions.lean) from [bounds](OneLap/Bounds.lean) and the [sampling example](OneLap/Witness.lean).

| Topic | Lean 4 checks | Further arguments in the note |
| --- | --- | --- |
| [Stick](Cuts/Stick.lean) | Conservation of length, first-cut recursion, charge and savings inequalities | Existence and bounds for the limit |
| [Sheet](Cuts/Sheet.lean) | Original sheet containment, triangle coordinates, area arithmetic and scalar slope bounds | Integration over slices and centroid argument |
| [Ribbon](Cuts/Ribbon.lean) | Full discrepancy upper bound for every share size, including the discrete crossing step | Sharp odd examples and lower bounds for even sizes |
| [Settings](Cuts/Settings.lean) | Forced ratios from three inequalities, deadline comparisons and scaling | Geometric reduction and explicit infinite schedule with a separate Python certificate |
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
python cuts_checks.py
python settings_check.py
```

The first command downloads precompiled mathlib files. `verify.py` checks the dataset against its sources, compiles each row as a separate Lean file, checks its target names and prints the axiom dependencies of the 34 listed lemmas. Those dependencies were limited to `propext`, `Classical.choice` and `Quot.sound`.

`cuts_checks.py` verifies a decision in the stick game, samples cuts of 128 polygons and checks ribbon constructions with exact arithmetic. `settings_check.py` uses rational enclosures to verify the opening sequence and all 105 events in the repeating construction.

`checks.py` checks the two bin probabilities using fractions, searches 10,000 convex hulls with seed 1729 and samples the analysis example at 100,000 starting points. The largest midpoint hull area in that run was approximately 0.003000014, below the equilateral value of 0.003007033. The smallest maximum absolute sum over the three grids in the sampled example was 0.076.

## Use the dataset

Both UTF-8 files in [data](data) use the same schema, with one record per line. To work on a problem without seeing the preliminary arguments, start with `question` or `lean_statement` alone. From the repository root, extract the walkers question with the following code.

```python
import json
from pathlib import Path

rows = [json.loads(line) for name in ("one-lap", "cuts") for line in
        Path(f"data/{name}.jsonl").read_text(encoding="utf-8").splitlines()]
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

Edit [dataset.py](dataset.py) and the Lean sources, then run `python dataset.py` to regenerate the JSONL. The public entries have no hidden answers or independent test set.

## Corrections and reuse

A reference to a prior solution is as useful as a counterexample. Please [open an issue](https://github.com/skulitom/erdos-elsewhere/issues) with the question ID and the relevant statement, computation or proof. In particular, flag any mismatch between the English and Lean versions.

The original dataset, notes, code and diagrams are released under the [MIT License](LICENSE). Linked publications retain their own terms.
