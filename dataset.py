"""Build the public JSONL from the questions and their Lean definitions."""
import json
import re
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parent
VOLUMES = ("one-lap", "cuts", "dynamics", "ballots", "branches", "dice", "words")
MODULE_RANGES = ((7, "Cuts"), (11, "Dynamics"), (15, "Ballots"),
                 (19, "Branches"), (23, "Dice"), (27, "Words"))

# From Volume 8 onward, each volume owns its own small editorial file.
ADDITIONS = []
# Volume 100 follows 99 even though its filename sorts before 11.
for file in sorted((ROOT / "volumes").glob("*.json"),
                   key=lambda path: int(path.stem.split("-", 1)[0])):
    v = json.loads(file.read_text(encoding="utf-8"))
    assert v["volume"] == len(VOLUMES) + 1
    start = MODULE_RANGES[-1][0] + 1
    for i, record in enumerate(v["entries"], start):
        assert record["number"] == i
    ADDITIONS.append(v)
    VOLUMES += (v["slug"],)
    MODULE_RANGES += ((v["entries"][-1]["number"], v["library"]),)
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
        library = next(name for last, name in MODULE_RANGES if number <= last)
        prefix = library + "."
        namespace = prefix + module
        source = (ROOT / library / f"{module}.lean").read_text(encoding="utf-8")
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


def dynamics():
    yield row(
        8, "Discrete dynamics", "pixel",
        "Color the infinite square grid black and white. At each tick, every site "
        "simultaneously adopts the majority color among itself and its four edge "
        "neighbors. Observe the origin at times 0, 2, 4, … and count changes between "
        "successive observations. Can some initial coloring give at least seven "
        "changes, allowing arbitrary pauses? What is the largest possible count M?",
        "How many times can one pixel change its mind?",
        "A checkerboard flips forever. Sampling every other tick removes that "
        "oscillation. A periodic example still manages six successive changes.",
        "6 ≤ M ≤ 37. Lean verifies the six changes on the infinite grid. The note "
        "bounds M using a weighted sum of local disagreements.",
        "Pixel", ["seventhChange", "maximumIs"],
        ["vote_bound", "six_changes", "lower_bound"],
        ["https://www.tamuz.caltech.edu/papers/retention.pdf"])
    yield row(
        9, "Pairwise averaging", "cups",
        "One cup holds a liter of water and four are empty. A move replaces the "
        "amounts in two distinct cups by their mean. For every even integer t ≥ 0, "
        "can one cup end exactly 1/(5·2^t) liters from 1/5 after t moves? For every "
        "integer t ≥ 0, can the largest and smallest amounts differ by at most "
        "4/2^t liters after t moves? The schedule may depend on t.",
        "How evenly can five cups share a liter if you only ever balance two at a time?",
        "Exact equality is impossible. Aim for the closest grid point in just one "
        "cup, then equalize the other four in four moves.",
        "The first claim implies the second in Lean. The note gives a spread lower "
        "bound of 4/2^t for t ≥ 7. Examples attain it through t = 19.",
        "Cups", ["oneCup", "allCups"],
        ["conserved", "odd_step", "two_step_obstruction", "balance_four",
         "hit_to_close", "one_implies_all"],
        ["https://arxiv.org/abs/1206.0992"])
    yield row(
        10, "Discrete dynamics", "piles",
        "Divide n ≥ 1 cards into unlabeled piles. For each distinct height take one "
        "card from just one pile of that height, simultaneously. Use the collected "
        "cards to make one new pile and discard empty piles. Is the single pile "
        "the unique start maximizing the number of moves to first reach a fixed "
        "position? Is the maximum the largest triangular number k(k+1)/2 strictly "
        "below n, allowing k = 0?",
        "If equal piles contribute just one card between them, how long can the game last?",
        "A missing height below a taller pile propagates backward. This forces "
        "stabilization and narrows the search for slow starts to nearly full piles.",
        "Tallest pile H gives at most H−1 moves. The note derives the single pile's "
        "exact time. All 215,307 starts with 1 ≤ n ≤ 40 fit both claims.",
        "Piles", ["sharpSchedule"],
        ["mass_pile", "mass_add", "peel", "mass_step", "gap_back", "peel_range",
         "fixed_of_no_gap", "gap_iterate", "fixed_iff_no_gap", "height_bound"],
        ["https://people.math.sc.edu/griggs/cycling.pdf",
         "https://combinatorialpress.com/article/ojac/vol15/192.pdf"])
    yield row(
        11, "Discrete dynamics", "lights",
        "On a ring of n = 2^k lights with k ≥ 2, each light is on at the next tick "
        "exactly when it and its clockwise neighbor currently differ. All update "
        "simultaneously. Score one point per lit bulb at each time 0 through n−1. "
        "Let p be the first n bits of 101101101… wrapped around the ring. Exclude p "
        "and all its rotations. Does the bitwise complement of p maximize the score "
        "among the remaining starts? For k ≥ 5, must every tie with its score be a "
        "rotation of that complement?",
        "How much light can a ring emit before it goes dark?",
        "Splitting the picture by parities of time and position gives a proof for "
        "the unrestricted winner. Ban its rotations and ask who comes second.",
        "The note gives the unrestricted maximum (9n²+5n+(−1)^k)/15. Inverting p "
        "costs (n+2(−1)^k)/3 points. The proposed runner-up and tie rule pass "
        "finite checks through 1,024 lights, using the note's bounds for large rings.",
        "Lights", ["runnerUp", "rigid"],
        ["jump", "dark", "same_tail", "inverse_score", "even_times", "split_score"],
        ["https://www.fq.math.ca/Scanned/33-4/glaser.pdf",
         "https://math.colgate.edu/~integers/s100/s100.pdf"])


def ballots():
    yield row(
        12, "Social choice", "dissent",
        "Seat n = 2d+1 candidates on a circle, d ≥ 2. In a finite nonempty electorate "
        "of complete strict rankings, let ε be 2/3 minus the minimum fraction ranking "
        "i ahead of j over all i and the next d candidates j clockwise. On each ballot "
        "count the fewest adjacent swaps needed to obtain a clockwise reading with "
        "step 1 or d, starting anywhere. Let D be the average count and C_n the "
        "supremum of D/(n²ε) over electorates with ε > 0. Does C_n/⌊log₂ n⌋ converge "
        "as n grows through odd integers? If so, what is the limit?",
        "Can every candidate beat the next half of the circle by a two-thirds majority?",
        "Three voters suffice. At the threshold every ballot follows one of two routes. "
        "Ask how far the voters can stray when the required majority slips.",
        "The note gives 1/2 ≤ liminf C_n/⌊log₂ n⌋ ≤ limsup C_n/⌊log₂ n⌋ ≤ 360, "
        "using small circular orders and a family of block swaps.",
        "Dissent", ["converges", "limitIs"],
        ["demo_valid", "demo_votes", "triangle_vote", "triangle_sum", "triangle_bound"],
        ["https://www.accessecon.com/pubs/SCW2008/GeneralPDFSCW2008/SCW2008-08-00084S.pdf"])
    yield row(
        13, "Approval voting", "list",
        "Candidates stand in a line. Each voter approves exactly two neighbors and "
        "is represented when at least one of the two is seated. For each k let M_k "
        "be the maximum number of voters represented by any k candidates. For every "
        "finite profile, can one order all the candidates so the first k names "
        "represent at least ((1+√5)/4) M_k voters simultaneously for every k?",
        "What list would you publish before learning the size of a committee?",
        "Five candidates already force a tradeoff between the first seat and the first "
        "two seats. Approaching a particular ratio of ballot counts gives the ceiling.",
        "The note gives a greedy guarantee of 3/4. Lean proves that no universal "
        "guarantee exceeds (1+√5)/4. The proposed factor passes 5,454 small profiles.",
        "Seats", ["oneList"],
        ["trap_score", "first_seat", "second_seat", "tradeoff", "ratio_identity",
         "upper_bound", "middle_block", "drop_lightest"],
        ["https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ESA.2026.134",
         "https://arxiv.org/abs/1705.06631"])
    yield row(
        14, "Social choice", "runoff",
        "Each voter strictly ranks all n ≥ 5 candidates. Give each ballot to its highest "
        "remaining candidate and eliminate the candidate with fewest votes. Repeat to "
        "one survivor. A tied minimum invalidates a run. Let N(n) be the smallest total "
        "number of voters, including the last voter, for which fixing everyone else's "
        "ballots and varying the last ranking permits at least n−2 distinct winners "
        "in valid runs. Is N(n) = O(n²)? Does 4N(n)/n² tend to 1?",
        "How many different winners can one last ballot produce?",
        "The note gives a construction attaining the maximum of n−2 winners using a "
        "large electorate. Ask how few voters suffice to realize that many outcomes.",
        "N(n) ≥ ⌊(n+1)²/4⌋−1. Examples for n = 5, 6, 7, 8 use 15, 19, 25, 29 voters.",
        "Runoff", ["quadratic", "asymptotic"],
        ["first_spec", "first_stays", "votes_mono", "total", "minimum_rises",
         "stage_bound", "electorate_bound", "branch"],
        ["https://www2.isye.gatech.edu/~jjb/papers/stv.pdf", "https://arxiv.org/abs/2207.08958"])
    yield row(
        15, "Rank aggregation", "ranks",
        "Fix a reference order on an even number n ≥ 4 of contestants. Each judge "
        "submits a complete strict ranking with no contestant in the reference position. "
        "Different judges may submit identical rankings. At most three judges reverse "
        "each pair relative to the reference order. Let F₃(n) be the maximum number "
        "of judges. Is F₃(n)−n = O(log n)? More sharply, is F₃(n) = n+⌊log₂ n⌋?",
        "How far can every judge put every contestant from the majority ranking?",
        "Allowing one dissent per pair gives a logarithmic maximum, and allowing two "
        "gives n. Stack those panels and ask whether three dissenters permit more.",
        "n+⌊log₂ n⌋ ≤ F₃(n) ≤ 3n/2. The lower bound is exact at n = 4, 6, 8.",
        "Ranks", ["logarithmic", "sharp"],
        ["combine", "must_reverse", "charge", "upper_bound", "ends_miss", "pairs_miss",
         "ends_votes", "two_dissenters", "double_miss", "double_panel", "binary", "power_lower"],
        ["https://arxiv.org/abs/1110.5880"])


def branches():
    yield row(
        16, "Metric geometry", "station",
        "Put a finite nonempty list of towns t_i with positive populations w_i on "
        "a finite tree with positive edge lengths. Write d for path distance and D "
        "for the greatest distance between two towns. For real p > 1 let x_p minimize "
        "the sum of w_i d(x,t_i)^p over all points x of the tree, including edge "
        "interiors. For every 1 < p₀ < … < pₘ, must the sum of the distances between "
        "successive minimizers be at most D/2?",
        "As the cost of long trips rises, how far does the best station location travel?",
        "A station can double back and enter another branch. Count all movements, "
        "including the return trips, as the exponent increases.",
        "Lean proves the bound for a single move between optimal locations. The note establishes the total "
        "bound on stars with one town per tip. Two towns alone force the factor 1/2.",
        "Station", ["halfTrip"],
        ["small_power", "large_power", "outside", "opposing_slopes", "one_trip",
         "peak_bound", "tripod_balance"],
        ["https://arxiv.org/abs/2310.17435",
         "https://sites.science.oregonstate.edu/~kovchegy/web/papers/skewness.pdf",
         "https://mathworld.wolfram.com/Four-PointCondition.html"])
    yield row(
        17, "Tree metrics", "leg",
        "A finite tree with positive edge lengths has n ≥ 2 leaves and total length W. "
        "Visit each leaf once in a cyclic order, using the unique path between each "
        "successive pair, including the return to the start. Minimize the longest leg. "
        "Among orders attaining that minimum, let L be the least total distance. "
        "Is L ≤ 4W? For n = 2m with m ≥ 2, is L ≤ 4mW/(m+1)?",
        "How much extra distance does a courier pay to make the longest leg as short as possible?",
        "Two hubs can force the courier to cross a bridge on every leg. The limiting "
        "cost suggests a sharp bound that depends on the number of deliveries.",
        "2W ≤ L ≤ 4W⌈log_{3/2} n⌉. The note proves the sharper proposed bound for "
        "two hubs and gives examples approaching it.",
        "Leg", ["four", "finiteBound"],
        ["toll_triangle", "path_bound", "crosses_twice", "lower", "uncross",
         "separate", "long_spoke", "bridge_bound", "example_gap"],
        ["https://hochbaum.ieor.berkeley.edu/html/pub/H-Shmoys-BottleneckProblemsJACM1986.pdf"])
    yield row(
        18, "Metric geometry", "ruler",
        "Draw a complete binary tree of height h ≥ 1 on several number lines. On each "
        "line put the root at zero and each child one unit left or right of its parent. "
        "Marks may coincide and drawings may repeat. Let m(h) be the fewest lines "
        "such that for every pair of distinct leaves their separation equals their "
        "tree distance on at least two lines. Does m(h)/h tend to 3/2? Is "
        "2m(h)−3h bounded above by an absolute constant?",
        "How many rulers do you need to measure every leaf distance after one ruler goes missing?",
        "Requiring two exact witnesses per pair permits one loss. Repeat a drawing "
        "for five levels at a time and compare its cost to a count over all forks.",
        "The limit exists. (3h+1)/2 ≤ m(h) ≤ 8⌊h/5⌋ + 2(h mod 5). In particular "
        "m(3) = 5 and m(5) = 8.",
        "Ruler", ["slope", "boundedExcess"],
        ["survives", "excess_implies_slope", "five_rulers", "above_square", "below_square",
         "halve", "same_direction", "opposite_directions", "fork_charge", "root_reserve",
         "total_bound"],
        ["https://arxiv.org/abs/2608.16288"])
    yield row(
        19, "Metric geometry", "twins",
        "For an integer k ≥ 2, take two finite trees each with positive edge lengths "
        "totaling at most k. Put the same labels on both trees, one point per label "
        "on each tree. Points may be inside edges and may coincide. For any distinct "
        "labels the sum of their two path distances must be at least 2. Let N(k) "
        "be the maximum number of labels, optimizing both trees and placements. "
        "Is N(k) = k²+1? Does N(k)/k² tend to 1?",
        "Can a pair of labels that are neighbors on one map always be kept far apart on the other?",
        "Two stars hold a full grid of pairs of tips plus one label at both hubs. "
        "Unit edges give a matching upper bound. Allow arbitrary positive lengths.",
        "k²+1 ≤ N(k) ≤ 2k². The note proves the lower value is optimal for two "
        "unit-edge trees, even when labels can be placed between vertices.",
        "Twins", ["sharp", "leading"],
        ["star_length", "star_dist", "grid_size", "grid_separated", "unit_bound",
         "box_bound", "tour_bound"],
        ["https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ESA.2017.40"])


def dice():
    yield row(
        20, "Order statistics", "lead",
        "Split 1,…,2n between two dice with n equally likely faces each. Roll each die "
        "k times independently. The higher of the two maxima wins. A favorite wins with "
        "probability at least 3/4. Let N_r be the least n for which a fixed pair has "
        "alternating favorites at some r+1 strictly increasing positive integer roll "
        "counts. Do constants C > 0 and q > 1 exist with N_r/(C q^r) tending to 1?",
        "How often can increasing the number of rolls reverse which die is favored?",
        "Count only decisive changes. Vary the number of faces and ask for the precise "
        "growth of the least size that permits r changes.",
        "Lean proves N₂ = 43. An example gives N₃ ≤ 543. The note argues for lower "
        "and upper bounds by constant multiples of q^r with 12.09 < q < 12.10.",
        "Lead", ["geometric"],
        ["size_cons_le", "total", "at_most", "slope", "decreasing", "increasing",
         "envelope", "rearrange", "small_table", "no_comeback", "top_required",
         "two_lower", "two_upper", "two_exact"],
        ["https://people.eecs.berkeley.edu/~yss/Pub/BS-AoS14.pdf"])
    yield row(
        21, "Nontransitive dice", "cycle",
        "Three dice A, B, C have finitely many distinct labels and arbitrary face "
        "probabilities. No two dice share a label. In a match each player rolls twice, "
        "all rolls independent. Both keep the higher roll or both keep the lower roll. "
        "The larger kept value wins. Score the least chance of A beating B, B beating "
        "C or C beating A across both rules. Can the score reach 61%? Can every design "
        "be matched or beaten by labels in ascending order C B A C B A C with respective "
        "probabilities y, x, 1−x, 1−2y, 1−x, x, y for some 0 ≤ x ≤ 1 and 0 ≤ y ≤ 1/2?",
        "Can three dice keep a winning cycle under opposite rules for choosing a roll?",
        "Optimize the weakest of six probabilities. Swapping adjacent labels reduces "
        "the possible orders. A symmetric candidate uses seven groups of labels.",
        "The seven-group family's optimum lies between 0.607212975 and 0.607212977. "
        "The usual cyclic-triple inequality bounds the unrestricted score by (√5−1)/2.",
        "Cycle", ["reaches", "seven"],
        ["valid", "high", "low", "formula", "six", "swap_gain", "example_bound",
         "family_cap", "consequence"],
        ["https://arxiv.org/abs/2012.05198", "https://arxiv.org/abs/1602.00969"])
    yield row(
        22, "Probability and fairness", "team",
        "A and B play for red, C and D for blue. Each has an n-faced die, all faces "
        "equally likely, with labels 1,…,4n used exactly once. Players in a game roll "
        "independently once. Highest wins. Every pair must give each player probability "
        "1/2 to win and every trio must give each player probability 1/3. When all four "
        "play, can red win at least 53% of the time? What is the supremum over all "
        "positive integers n and valid labelings?",
        "How much does passing all small fairness tests say about the full game?",
        "There is a sharp individual ceiling. Ask how close two teammates can come "
        "to their ceilings simultaneously.",
        "25/48 ≤ supremum ≤ 5/9. On six faces the exact maximum is 660/1296. A die "
        "can be reduced to at most ten groups without decreasing the team score.",
        "Team", ["fiftyThree", "sharp"],
        ["below_mono", "below_faces", "cross", "covariance", "difference", "tilted",
         "individual", "team_cap", "six", "large_example"],
        ["https://doi.org/10.1080/00029890.2024.2345576"])
    yield row(
        23, "Extreme values", "tie",
        "Choose a single distribution on the nonnegative integers. For each n, let P_n "
        "be the probability that exactly two of n independent draws share the maximum. "
        "Can the lower limit of P_n as n tends to infinity exceed 20.1%? Does some "
        "geometric distribution, with probability (1−r)r^j at j for 0 < r < 1, have "
        "a lower limit at least as large as that of every distribution?",
        "What die gives a large table a good chance of having exactly two winners?",
        "A bounded die eventually fails. Allow infinitely many scores and optimize the "
        "lower limit to account for oscillations as the table grows.",
        "The best geometric guarantee lies between 0.200600 and 0.200602. Lean proves "
        "a universal upper bound of 0.2036329911.",
        "Tie", ["beats", "geometric"],
        ["constants", "log_test", "loss_slope", "ratio_bound", "column_formula",
         "column_bound", "small_column", "budget_nonneg", "budget_step", "finite_budget",
         "part_nonneg", "row_summable", "total_bound", "total_nonneg", "total_lower",
         "universal"],
        ["https://www.ivfm.uni-hannover.de/fileadmin/stochastik/Publications/Gruebel/rg_On_the_multiplicity_of_the_maximum.pdf"])


def words():
    yield row(
        24, "Subsequences with gaps", "hop",
        "Lay out a positive number of A and B tiles in a row. One tile of an adversary's "
        "choice breaks, leaving its position in place. You must still be able to spell "
        "every message of length k ≥ 1 over A and B by starting on any intact tile and "
        "jumping forward two or three positions at a time, landing only on intact tiles. "
        "Must the row have at least 4k tiles? For k ≥ 3, must every working row of "
        "length 4k alternate within each half?",
        "How short a row can spell every message using jumps of two or three?",
        "Without a failure the exact answer is 3k−1. Allow the adversary to break one "
        "tile, keeping distances fixed. Ask also about the structure of the best rows.",
        "Lean proves 3k ≤ R(k) ≤ 4k for the minimum length R(k). The finite search "
        "gives equality at 4k through k = 6 and two layouts up to exchange for k = 3…6.",
        "Hop", ["sharp", "onlyTwo"],
        ["jump", "span", "latest", "parity", "shift", "blocked", "four", "adversary",
         "three"],
        ["https://arxiv.org/abs/2206.13896"])
    yield row(
        25, "Twins in words", "queue",
        "Read a binary word from left to right, giving each letter to one of two readers "
        "or discarding it. The two copies must finish identical. After each prefix their "
        "lengths may differ by at most d ≥ 1. Let δ_d be the limit as n grows of the "
        "largest minimum fraction discarded over words of length n. Is δ_d = O(1/d)? "
        "Does d δ_d tend to 1?",
        "Can two readers copy almost all of a long text while staying close together?",
        "Fix the lead before taking the limit in word length. With lead four a repeating "
        "46-letter word beats the obstruction from runs of equal odd length.",
        "δ_d tends to zero and δ_d ≥ 1/(d+1) for d ≥ 2. The finite-state calculation "
        "gives δ_d = 1/3, 1/3, 1/4, 5/23 and 2/11 for d = 1 through 5.",
        "Queue", ["reciprocal", "leading"],
        ["balance", "length_bound", "loosen", "concat", "join", "empty", "three",
         "thirds", "guarantee", "open_block", "symmetric", "lead_limit",
         "to_read", "to_run", "two_readers"],
        ["https://arxiv.org/abs/1204.2180"])
    yield row(
        26, "Pattern counts", "nest",
        "Arrange n copies each of A and B, where n ≥ 3. Count increasing quadruples of "
        "positions spelling ABBA and those spelling BAAB. Score the smaller count. "
        "Is the maximum the largest value of (n−j)j²(j−1)/2 over integers 1 ≤ j < n? "
        "Must every winner have the form A^(n−j) B^j A^j B^(n−j) for some such j, "
        "up to exchanging A and B?",
        "How often can two complementary patterns both occur in a balanced binary word?",
        "Four blocks match the leading term obtained from a continuous bound. Ask for "
        "the exact finite optimum and the shape of every maximizer.",
        "The note gives a leading term of 27n⁴/512. Lean checks the four-block formula "
        "and the last algebraic inequalities. Both targets hold through n = 12 by enumeration.",
        "Nest", ["sharp", "unique"],
        ["complement", "exchange", "legal", "skip_run", "single_run", "first_run",
         "double_run", "formula", "example_eight", "two_points", "smaller",
         "weighted", "relax", "asymptotic"],
        ["https://arxiv.org/abs/2306.07870"])
    yield row(
        27, "Palindromic partitions", "mirror",
        "Split a binary word into nonempty consecutive pieces. Pay one coin for each "
        "piece and one for each letter changed so that each piece reads the same "
        "forwards and backwards. Let F(n) be the largest minimum cost over words of "
        "length n. Does F(n)/n tend to 5/22? Is 22F(n)−5n bounded above?",
        "How expensive can it be to make a word into a sequence of palindromes?",
        "Allow a trade between cuts and changes. A 22-letter period improves the "
        "earlier rate 3/14. Ask whether it is asymptotically extremal.",
        "5/22 ≤ lim F(n)/n ≤ 1/4. Lean proves that m ≥ 1 repeats of "
        "AAABAABABBBAAABABBABBB cost exactly 5m+1. Averaging over reflections gives "
        "F(n) ≤ 2+n/4.",
        "Mirror", ["rate", "bounded"],
        ["split_scan", "periodic", "phase", "short", "outer", "peel", "layer", "v_phase",
         "piece", "telescope", "lower", "middle", "exact_price"],
        ["https://arxiv.org/abs/1004.1278"])


def additional(volume):
    for e in volume["entries"]:
        source = (ROOT / volume["library"] / (e["module"]+".lean")).read_text(encoding="utf-8")
        proofs = source.split("-- Supporting lemmas")[1]
        lemmas = re.findall(r"^theorem (\w+) ", proofs, re.M)
        assert lemmas and e["targets"] and e["references"]
        assert not re.search(r"\b(sorry|admit|axiom|native_decide)\b", source)
        yield row(e["number"], e["area"], e["page"], e["question"], e["first_attempt"],
                  e["refinement"], e["bounds"], e["module"], e["targets"], lemmas, e["references"])


if __name__ == "__main__":
    collections = (one_lap(), cuts(), dynamics(), ballots(), branches(), dice(), words(),
                   *(additional(v) for v in ADDITIONS))
    for volume, rows in zip(VOLUMES, collections, strict=True):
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
