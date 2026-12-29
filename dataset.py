"""Build the public JSONL from the questions and their Lean definitions."""
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parent
OUT = ROOT / "data" / "one-lap.jsonl"
BASE = "https://github.com/skulitom/erdos-elsewhere/blob/main/"
QUESTIONS = (ROOT / "OneLap/Questions.lean").read_text(encoding="utf-8")
HEADER = QUESTIONS.split("namespace OneLap.", 1)[0]
TOOLCHAIN = (ROOT / "lean-toolchain").read_text(encoding="utf-8").strip()

def row(number, area, page, question, first_attempt, refinement, bounds,
        module, targets, lemmas, references):
    """Keep one independently compilable Lean snippet in each row."""
    note = f"notes/{page}.md"
    body = (ROOT / note).read_text(encoding="utf-8")
    title = body.splitlines()[0].removeprefix("# ")
    identifier = f"EE-{number:03d}"
    assert identifier in body
    assert all(url in body for url in references)
    namespace = "OneLap." + module
    start = QUESTIONS.index("namespace " + namespace)
    end = QUESTIONS.index("end " + namespace, start) + len("end " + namespace)
    snippet = HEADER + QUESTIONS[start:end] + "\n\nend\n"
    return {
        "id": identifier, "title": title, "area": area, "question": question,
        "status": "candidate", "first_attempt": first_attempt, "refinement": refinement,
        "bounds": bounds, "notes_url": BASE + note, "references": references,
        "lean_toolchain": TOOLCHAIN,
        "lean_targets": [namespace + "." + t for t in targets],
        "lean_statement": snippet,
        "supporting_lemmas": ["OneLap." + name for name in lemmas],
    }


def records():
    yield row(
        1, "Probability", "empty-arc",
        "Place n ≥ 2 uniform random points on a circle of circumference 1. Every pair "
        "is independent, but full independence is optional. Let M_n be the supremum, "
        "over such joint laws, of the expected length of the longest empty open arc. "
        "Does √n M_n converge as n → ∞? If so, what is its limit?",
        "How much empty space can pairwise independence hide?",
        "A construction with one missing sector and a sliding-window estimate pin "
        "down the order of growth. Ask for the leading constant.",
        "1/(⌈√n⌉+1) ≤ M_n ≤ 2/(√n+1). For n ≥ 6 also M_n ≤ 4√6/(5√n).",
        "Arc", ["converges", "limitIs"],
        ["Arc.bin_formulas", "Arc.gap_restrict", "Arc.window_bound", "Arc.window_choice"],
        ["https://arxiv.org/abs/1405.6114", "https://arxiv.org/abs/2006.00516"])
    yield row(
        2, "Convex geometry", "half-a-lap",
        "Two walkers travel in the same direction at equal constant speed around "
        "the boundary of a compact convex planar region with nonempty interior and "
        "perimeter 1. They start half a lap apart. Is the area of the convex hull "
        "of all their midpoints at most √3/576, with equality only for an equilateral triangle?",
        "On which track does the midpoint of the walkers roam the most?",
        "The hull measures spread even if the path retraces itself. Central symmetry "
        "freezes the mark. The triangle case supplies an exact target for all convex tracks.",
        "The equilateral triangle attains √3/576 and wins among triangles. "
        "The note gives a universal upper bound of 1/(64π).",
        "Track", ["bound", "rigid"],
        ["Track.fixed_mark", "Track.symmetric_area", "Track.product_bound", "Track.triangle_perimeter"],
        ["https://tizian.cs.uni-bonn.de/publications/degkr-gdhc-05.pdf",
         "https://files.ele-math.com/articles/mia-12-55.pdf"])
    yield row(
        3, "Real analysis", "one-start",
        "For each 1-periodic, 1-Lipschitz function f from ℝ to ℝ, choose one start t. "
        "What is the least universal C such that for every f there is a t for which "
        "the mean of f(t+j/n), j=0,…,n−1, differs from the integral of f over [0,1] "
        "by at most C/n simultaneously for every n=2^k, k=0,1,…? Does some finite "
        "prefix of these grid sizes already force the same constant?",
        "Where should you start sampling a circular trail to estimate its mean height?",
        "Any single grid has an exact start. Reuse one start through successive "
        "doublings and measure the error in units of the grid spacing.",
        "For the first two grids C₂=(4−√7)/18. For the first three and all grids, "
        "19/250 ≤ C₃ ≤ C ≤ 4/25.",
        "Grid", ["sharp", "stabilizes"],
        ["Grid.restrict_grids", "Witness.d_bounds", "Witness.mass_identity", "Witness.cover"],
        ["https://arxiv.org/abs/0803.4392", "https://arxiv.org/abs/1903.05145"])


if __name__ == "__main__":
    data = "".join(json.dumps(r, ensure_ascii=False) + "\n" for r in records())
    if sys.argv[1:] == ["--check"]:
        if OUT.read_bytes() != data.encode("utf-8"):
            raise SystemExit("Data changed. Regenerate with python dataset.py")
        print("JSONL agrees with the sources.")
    else:
        OUT.parent.mkdir(exist_ok=True)
        OUT.write_bytes(data.encode("utf-8"))
        print(f"Wrote {data.count(chr(10))} questions to {OUT.name}.")
