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
    template = (ROOT / "reader.template.html").read_text(encoding="utf-8")
    for token, payload in (("/*DATA*/", rows), ("/*ASSETS*/", assets)):
        assert template.count(token) == 1
        data = json.dumps(payload, ensure_ascii=False, separators=(",", ":"), allow_nan=False)
        template = template.replace(token, data.replace("<", "\\u003c"))
    save("reader.html", template)

    toc = ["| Volume | Subject | Problems |", "| --- | --- | --- |"]
    cat = ["# All questions", "", "Open a title for the worked note. The last column counts the supporting results checked in Lean."]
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
           "Open the HTML in a browser to search by topic or ID. Each question includes a downloadable Lean file and Markdown note. The examples and the seven original interactive volumes work offline. Open the hints when you want to see bounds and possible starting points.", "",
           f"## Latest volume · {recent['name']}", "", recent["blurb"], ""]
    for r in index[-1][-1]:
        pre += [f"### [{r['id']} · {r['title']}]({r['notes_url'].removeprefix(BASE)})", "", r["question"], ""]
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
             "The reader works offline. It contains the questions, Lean files, Markdown notes and interactive examples. Links to external publications need an internet connection.", "",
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
