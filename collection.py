"""Build the offline reader and indexes from verified dataset records."""
import json
import re
import runpy
import sys
from dataset import ADDITIONS, BASE, ROOT, VOLUMES

HOME = "https://github.com/skulitom/erdos-elsewhere"
HUB = "https://huggingface.co/datasets/Skulitom/erdos-elsewhere"
RAW = HOME + "/raw/refs/heads/main/"
OLD = ["One Lap", "Cuts", "Repeat", "Ballots", "Branches", "Dice", "Words"]
THEMES = ["Problems on a circle", "Fair division", "Discrete dynamics", "Social choice",
          "Tree geometry", "Probability", "Combinatorics on words"]


def save(path, body):
    data = (body.strip()+"\n").encode("utf-8")
    file = ROOT / path
    if "--check" in sys.argv:
        if file.read_bytes() != data:
            raise SystemExit(f"{path} needs regeneration with python collection.py")
    else:
        file.write_bytes(data)


def main():
    names = OLD + [v["name"] for v in ADDITIONS]
    themes = THEMES + [v["area"] for v in ADDITIONS]
    rows = []
    index = []
    for i, slug in enumerate(VOLUMES, 1):
        group = [json.loads(line) for line in (ROOT / f"data/{slug}.jsonl")
                 .read_text(encoding="utf-8").splitlines()]
        start = len(rows)+1
        stop = start+len(group)-1
        assert [x["id"] for x in group] == [f"EE-{k:03d}" for k in range(start, stop+1)]
        index.append((i, names[i-1], themes[i-1], slug, group))
        if i > 7:
            examples = runpy.run_path(str(ROOT / f"experiments/{slug}.py"))["examples"]()
            assert set(examples) == set(range(start, stop+1))
        for j, row in enumerate(group, start):
            frames = examples[j] if i > 7 else []
            if i > 7:
                assert len(frames) >= 2 and all(a and b and c for a, b, c in frames), row["id"]
            rows.append(dict(row, volume=i, name=names[i-1], slug=slug, frames=frames))

    n = len(rows)
    proofs = sum(len(x["supporting_lemmas"]) for x in rows)
    assert len({r["notes_url"] for r in rows}) == n
    # Embed the original files once. The earlier interactive volumes each
    # cover several questions, while the new diagrams are stored per row.
    assets = {
        "notes": {r["id"]: (ROOT / r["notes_url"].removeprefix(BASE)).read_text(encoding="utf-8")
                  for r in rows},
        "demos": {slug: (ROOT / f"{slug}.html").read_text(encoding="utf-8")
                  for slug in VOLUMES[:len(OLD)]},
    }
    # A link in either note makes the two questions neighbors in the reader.
    by_file = {r["notes_url"].split("/")[-1]: r["id"] for r in rows}
    connections = {r["id"]: set() for r in rows}
    for src, note in assets["notes"].items():
        for path in re.findall(r"\]\((?:\./)?([\w-]+\.md)(?:#[^)]*)?\)", note):
            dest = by_file.get(path)
            if dest and src != dest:
                connections[src].add(dest)
                connections[dest].add(src)
    assets["related"] = {src: sorted(ids) for src, ids in connections.items()}
    template = (ROOT / "reader.template.html").read_text(encoding="utf-8")
    for token, payload in (("/*DATA*/", rows), ("/*ASSETS*/", assets)):
        assert template.count(token) == 1
        data = json.dumps(payload, ensure_ascii=False, separators=(",", ":"), allow_nan=False)
        template = template.replace(token, data.replace("<", "\\u003c"))
    save("reader.html", template)

    toc = ["| Volume | Subject | Problems |", "| --- | --- | --- |"]
    cat = ["# All questions", "", "Open a title for the worked note. The last column counts the supporting results checked in Lean."]
    cat += ["", "## Reading paths", ""]
    for subject, route in [
        ("Returning to the circle", (1, 100, 200, 300, 400, 500, 600)),
        ("Rankings and fair trades", (161, 181, 197)),
        ("Finding a moving target", (165, 173, 198)),
        ("What can one measurement tell you?", (132, 169, 185, 199)),
        ("How many originals fit the evidence?", (207, 217, 230, 245)),
        ("When does a pattern settle?", (231, 253, 254, 274)),
        ("Keeping a shape after an erasure", (205, 289, 292)),
        ("Following a circuit", (235, 249, 265, 281)),
        ("Merging neighbors into a tree", (201, 202, 259, 297)),
        ("Choosing a strategy in a cycle", (269, 287, 295, 298)),
        ("Detours and currents", (186, 261, 263, 299)),
        ("Recognizing an object by its statistics", (320, 344, 383, 387, 391)),
        ("Sorting a knot diagram", (313, 325, 326, 397)),
        ("Choosing the next question", (309, 349, 352, 393, 398)),
        ("When location affects survival", (337, 365, 368, 399)),
        ("Queues and the shape of a walk", (101, 323, 377, 380, 400)),
        ("Motion seen in snapshots", (165, 166, 493, 494, 496)),
        ("Who gets which room on which day?", (421, 423, 481, 483, 497)),
        ("Guessing a hidden letter", (437, 440, 457, 498)),
        ("Indistinguishable words", (457, 459, 489, 490, 492)),
        ("Empty regions and travel distance", (433, 436, 445, 448, 499, 500)),
        ("Removing cells without breaking connections", (453, 455, 456, 485, 487)),
        ("From random cuts to lattice polygons", (501, 502, 561, 563)),
        ("Branching patterns in trees", (513, 515, 565, 568)),
        ("Placing and moving points on a line", (525, 553, 554, 585, 587)),
        ("From signed matrices to cancellation", (506, 537, 589, 591, 592)),
        ("From row and column sums to a shipment", (445, 529, 537, 593, 597)),
        ("Waiting, copying and moving mass", (500, 557, 558, 598, 599, 600)),
        ("Means and approximation on a line", (401, 413, 415, 473, 475)),
    ]:
        links = [f"[{r['id']} · {r['title']}]({r['notes_url'].removeprefix(BASE)})"
                 for r in (rows[number-1] for number in route)]
        cat += [f"- **{subject}** — " + " → ".join(links)]
    for i, name, theme, slug, group in index:
        ids = group[0]["id"] + " to " + group[-1]["id"]
        toc.append(f"| [{i}. {name}](catalog.md#volume-{i}) | {theme} | [{ids}](data/{slug}.jsonl) |")
        cat += ["", f"## Volume {i}", ""]
        if i > 7:
            v = ADDITIONS[i-8]
            cat += [f"**{name}** · {v['blurb']}", "",
                    f"[Lean]({v['library']}) · [Experiments](experiments/{slug}.py) · [Records](data/{slug}.jsonl)"]
        else:
            cat += [f"**{name}** · {theme}", "", f"[Offline demo]({RAW}{slug}.html) · [Records](data/{slug}.jsonl)"]
        cat += ["", "| ID | Question | Field | Lemmas |", "| --- | --- | --- | ---: |"]
        for row in group:
            url = row["notes_url"].removeprefix(BASE)
            assert (ROOT / url).is_file()
            cat.append(f"| {row['id']} | [{row['title']}]({url}) | {row['area']} | {len(row['supporting_lemmas'])} |")
    save("catalog.md", "\n".join(cat))

    readme = (ROOT / "README.md").read_text(encoding="utf-8")
    classic = readme[readme.index("## Volume 7 · Words"):]
    classic = re.sub(r"the \d+ listed lemmas", f"the {proofs} listed lemmas", classic)
    classic = re.sub(r"The \w+ UTF-8 files", f"The {len(names)} UTF-8 files", classic)
    assert "python collection.py --check" in classic
    recent = ADDITIONS[-1]
    pre = ["# Erdős Elsewhere", "",
           f"**{n} questions in {len(names)} volumes.** Each starts with a concrete experiment and asks for a sharp bound, an extremal example or a way to beat one. These AI-assisted proposals draw inspiration from Paul Erdős’s style of posing problems. Novelty and open status remain unverified.", "",
           f"[Download the offline reader]({RAW}reader.html) · [Browse the questions](catalog.md) · [Hugging Face]({HUB}) · [Reproduce the results](#reproduce-the-results)", "",
           "Open the HTML in a browser to search by topic or ID. Download all the records as one JSONL file, or filter first to save a subset. Each question includes a Lean file and Markdown note. The examples and seven original interactive volumes work offline. In EE-600 select a site with the mouse or arrow keys to close its incoming edge and see the new cost. Try a [reading path](catalog.md#reading-paths) to follow an idea across volumes.", "",
           f"## Latest volume · {recent['name']}", "", recent["blurb"], ""]
    for r in index[-1][-1]:
        pre += [f"### [{r['id']} · {r['title']}]({r['notes_url'].removeprefix(BASE)})", "", r["question"], ""]
    pre += ["### Revisiting an earlier question", "",
            "The [EE-400 note](notes/one-cut-on-the-circle.md#a-consequence-for-the-earlier-parking-question) "
            "gives a counterexample to the proposed bound in [EE-200](notes/last-empty-space.md). "
            "The argument is on paper. The [Lean proof](Confluence/Circle.lean) establishes the exact "
            "five-site optimum for the new question.", ""]
    pre += ["## Complete collection", "", *toc, "", "## Original interactive volumes", ""]
    save("README.md", "\n".join(pre)+"\n"+classic)

    hf = (ROOT / "huggingface/README.md").read_text(encoding="utf-8")
    head = hf.split("configs:", 1)[0]
    if "  - discrete-tomography" not in head:
        head += "  - discrete-tomography\n  - combinatorics\n  - extremal-problems\n"
    card = [head.rstrip(), "configs:", "  - config_name: default", "    data_files:",
            "      - split: train", "        path:"]
    card.extend(f"          - data/{slug}.jsonl" for slug in VOLUMES)
    card += ["---", "", "# Erdős Elsewhere", "",
             f"{n} AI-assisted mathematical research questions in {len(names)} volumes. Each entry includes an independently compilable Lean 4 statement, an account of the refinement, preliminary bounds, a worked note and related reading.", "",
             "**Candidate questions inspired by Paul Erdős.** No question is attributed to him. Novelty, difficulty and open status remain unverified.", "",
             f"[Repository]({HOME}) · [All questions]({BASE}catalog.md) · [Download the offline reader]({RAW}reader.html)", "",
             "The reader works offline. It contains the questions, Lean files, Markdown notes and interactive examples. Use the JSONL download button to save the whole split or just the rows matching a search. Links to external publications need an internet connection.", "",
             f"Try [EE-600]({BASE}notes/leveling-maximum.md) in the reader. Select a site to change how mass travels around the circle. The five-site optimum has a [Lean proof]({BASE}Leveling/Maximum.lean). The limiting question is a candidate.", "",
             f"The [EE-400 note]({BASE}notes/one-cut-on-the-circle.md#a-consequence-for-the-earlier-parking-question) revisits the parking bound in [EE-200]({BASE}notes/last-empty-space.md) and gives an informal counterexample. The original question remains in the dataset.", "",
             "| Volume | Subject | Questions |", "| --- | --- | --- |"]
    for i, name, theme, _, group in index:
        notes = " · ".join(f"[{r['id']}]({r['notes_url']})" for r in group)
        card.append(f"| [{i}. {name}]({BASE}catalog.md#volume-{i}) | {theme} | {notes} |")
    footer = hf[hf.index("## Load a question"):]
    footer = re.sub(r"The single public split.*?Use the", f"The single public split contains {n} records in ID order. Use the", footer)
    footer = re.sub(r"- `supporting_lemmas`.*", f"- `supporting_lemmas` lists separate proved declarations. The [catalog]({BASE}catalog.md) links their sources.", footer)
    footer = re.sub(r"All .*? statement snippets were", f"All {n} statement snippets were", footer)
    footer = re.sub(r"The \d+ listed supporting lemmas", f"The {proofs} listed supporting lemmas", footer)
    save("huggingface/README.md", "\n".join(card)+"\n\n"+footer)
    print(f"{len(names)} volumes, {n} records, {proofs} supporting lemmas.")


if __name__ == "__main__":
    main()
