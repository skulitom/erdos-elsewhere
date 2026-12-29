"""Test the Lean snippets independently and audit the supporting declarations."""
import json
from pathlib import Path
import subprocess
import sys
import tempfile
from dataset import VOLUMES

ROOT = Path(__file__).resolve().parent


def run(*args):
    proc = subprocess.run(args, cwd=ROOT, stdout=subprocess.PIPE,
                          stderr=subprocess.STDOUT, text=True, encoding="utf-8")
    if proc.returncode:
        print(proc.stdout)
        proc.check_returncode()
    return proc.stdout


def main():
    run(sys.executable, "dataset.py", "--check")
    print(run("lake", "build").strip())
    rows = [json.loads(line) for volume in VOLUMES for line in
            (ROOT / "data" / f"{volume}.jsonl").read_text(encoding="utf-8").splitlines()]
    assert len({r["id"] for r in rows}) == len(rows)
    with tempfile.TemporaryDirectory(dir=ROOT / ".lake") as tmp:
        file = Path(tmp) / "Check.lean"
        for row in rows:
            tests = "".join(f"#check {name}\n" for name in row["lean_targets"])
            file.write_text(row["lean_statement"] + tests, encoding="utf-8")
            print(row["id"], run("lake", "env", "lean", str(file)).strip(), flush=True)
        names = [name for r in rows for name in r["supporting_lemmas"]]
        file.write_text("import OneLap\nimport Cuts\nimport Dynamics\nimport Ballots\nimport Branches\n" +
                        "".join(f"#print axioms {name}\n" for name in names),
                        encoding="utf-8")
        audit = run("lake", "env", "lean", str(file))
        print(audit.strip())
        if "sorryAx" in audit:
            raise ValueError("A listed lemma depends on an unfinished proof.")


if __name__ == "__main__":
    main()
