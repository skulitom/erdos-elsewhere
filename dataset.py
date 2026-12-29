"""Build the public JSONL from the questions and their Lean definitions."""
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parent
VOLUMES = ("one-lap", "cuts")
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
    if number <= 3:
        prefix = "OneLap."
        namespace = prefix + module
        start = QUESTIONS.index("namespace " + namespace)
        end = QUESTIONS.index("end " + namespace, start) + len("end " + namespace)
        snippet = HEADER + QUESTIONS[start:end] + "\n\nend\n"
    else:
        prefix = "Cuts."
        namespace = prefix + module
        source = (ROOT / f"Cuts/{module}.lean").read_text(encoding="utf-8")
        definitions, proofs = source.split("-- Supporting lemmas")
        assert all(f"theorem {name} " in proofs for name in lemmas)
        snippet = definitions.rstrip() + f"\n\nend {namespace}\n"
        if "\nnoncomputable section\n" in definitions:
            snippet += "\nend\n"
    return {
        "id": identifier, "title": title, "area": area, "question": question,
        "status": "candidate", "first_attempt": first_attempt, "refinement": refinement,
        "bounds": bounds, "notes_url": BASE + note, "references": references,
        "lean_toolchain": TOOLCHAIN,
        "lean_targets": [namespace + "." + t for t in targets],
        "lean_statement": snippet,
        "supporting_lemmas": [prefix + (name if "." in name else module + "." + name)
                              for name in lemmas],
    }


def one_lap():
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


def cuts():
    yield row(
        4, "Probability", "announced-cut",
        "Start with a stick of length x > 0. Each round a fresh independent uniform U "
        "in (0,1) is announced. Choose any current piece of length y, even one already "
        "short, and cut it into Uy and (1−U)y. Stop when all pieces have length at most 1. "
        "If T(x) is the infimum expected cut count over measurable strategies using only "
        "current and past information, what is lim_{x→∞} T(x)/x?",
        "How much is it worth to hear the cut ratio before choosing the piece?",
        "A blind strategy costs 2x−1 for x > 1. A switch between siblings saves a "
        "positive fraction of the cost. Ask for the exact limiting value.",
        "The note gives existence of the limit c and 76/75 ≤ c ≤ 2−1/1536.",
        "Stick", ["limitIs"],
        ["cut_invariants", "finished", "short_stick", "first_cut", "cherry_charge",
         "lower_from_counts", "blind_drop", "sibling_gain"],
        ["https://arxiv.org/abs/2508.20749", "https://doi.org/10.1214/aop/1078415840"])
    yield row(
        5, "Convex geometry", "thirds",
        "For every straight line cutting a compact convex planar region of positive "
        "area into parts of area ratio 1 to 2, mark the midpoint of the full chord "
        "on that line. Must the convex hull of all the marks have area at most one "
        "sixth of the original area, with equality only for triangles?",
        "How much of a sheet can the midpoints of cuts removing a third surround?",
        "A triangle gives a hexagon of marks after taking the hull. Its exact area "
        "suggests a universal bound and an equality question.",
        "Every triangle attains 1/6. The note gives a general upper bound of 1/4.",
        "Sheet", ["bound", "rigid"],
        ["hull_subset", "triangle_box", "hexagon_fraction", "slope_bound", "centroid_step"],
        ["https://arxiv.org/abs/1509.02084", "https://doi.org/10.1016/j.aam.2022.102342"])
    yield row(
        6, "Fair division", "ribbon",
        "A ribbon consists of 2n swatches with nonnegative real weights. Adjacent weights "
        "differ by at most one. Cut at most three seams and allocate the pieces so each "
        "person gets n swatches. Let D_n be the supremum over ribbons of the minimum "
        "absolute difference of the two total weights. Is limsup_{m→∞} D_{2m}/(2m) "
        "equal to 4/45? If not, what is it? Is liminf_{n→∞} D_n/n zero?",
        "How close can two equal-length shares be in weight with just three cuts?",
        "Odd n gives an exact worst case. Restrict the upper-limit question to even n, "
        "where that construction loses its force.",
        "D_n ≤ ⌈n/2⌉ with equality for odd n. The even upper limit lies in [4/45, 1/2].",
        "Ribbon", ["evenLimsupIs", "smallSubsequence"],
        ["horizontal", "vertical", "crossing", "half_bound"],
        ["https://www.math.cmu.edu/~ffrick/geometry-fair-division.pdf",
         "https://arxiv.org/abs/2612.09956"])
    yield row(
        7, "Geometric optimization", "settings",
        "Start with a unit square. At each step cut one rectangle across, parallel to "
        "a side, in fractions r and 1−r, with 1/2 ≤ r < 1. Write d_n for the longest "
        "diagonal when n rectangles remain. Let D=3(1+(1−A)²)=4(A²+B²)=5(A²+(1−B)²) "
        "where 0.69 < A < 0.70 and 0.58 < B < 0.59. Can a fixed menu of at most "
        "three values of r keep n d_n² ≤ D for every integer n ≥ 1 in a single infinite run?",
        "How well can one keep a square divided into small rectangles at every stage?",
        "The first five stages force two settings. A repeating schedule reaches the "
        "same optimum with four settings. Can the last two settings be replaced by one?",
        "The proposed optimal score is D ≈ 3.281071221169. The note rules out two "
        "settings and supplies a four-setting construction with a rational certificate.",
        "Settings", ["threeSuffice"],
        ["step_length", "ratio_identity", "forced", "deadlines", "repeat_score"],
        ["https://rendiconti.dmi.units.it/volumi/39/07.pdf", "https://arxiv.org/abs/2108.05956"])


if __name__ == "__main__":
    for volume, rows in zip(VOLUMES, (one_lap(), cuts()), strict=True):
        out = ROOT / "data" / f"{volume}.jsonl"
        data = "".join(json.dumps(r, ensure_ascii=False) + "\n" for r in rows)
        if sys.argv[1:] == ["--check"]:
            if out.read_bytes() != data.encode("utf-8"):
                raise SystemExit(f"{out.name} changed. Regenerate with python dataset.py")
            print(f"{out.name} agrees with the sources.")
        else:
            out.parent.mkdir(exist_ok=True)
            out.write_bytes(data.encode("utf-8"))
            print(f"Wrote {data.count(chr(10))} questions to {out.name}.")
