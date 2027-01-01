"""Test the Lean snippets independently and audit the supporting declarations."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import subprocess
import sys
import tempfile
from dataset import MODULE_RANGES, VOLUMES

ROOT = Path(__file__).resolve().parent


def run(*args):
    proc = subprocess.run(args, cwd=ROOT, stdout=subprocess.PIPE,
                          stderr=subprocess.STDOUT, text=True, encoding="utf-8")
    if proc.returncode:
        print(proc.stdout)
        proc.check_returncode()
    return proc.stdout


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--from-id", type=int, default=1,
                        help="Only recheck standalone statements from this number on. All proofs are audited.")
    parser.add_argument("--jobs", type=int, default=1, help="Independent Lean processes to run at once.")
    parser.add_argument("--in-lake", action="store_true", help=argparse.SUPPRESS)
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error("--jobs must be positive")
    if not args.in_lake:
        run(sys.executable, "dataset.py", "--check")
        print(run("lake", "build").strip(), flush=True)
        # Reuse the Lake environment. Every snippet still has its own process,
        # its own imports and a fresh source file.
        subprocess.run(["lake", "env", sys.executable, "-B", "-u", str(Path(__file__).resolve()),
                        "--in-lake", "--from-id", str(args.from_id), "--jobs", str(args.jobs)],
                       cwd=ROOT, check=True)
        return
    rows = [json.loads(line) for volume in VOLUMES for line in
            (ROOT / "data" / f"{volume}.jsonl").read_text(encoding="utf-8").splitlines()]
    assert len({r["id"] for r in rows}) == len(rows)
    with tempfile.TemporaryDirectory(dir=ROOT / ".lake") as tmp:
        file = Path(tmp) / "Check.lean"
        assert 1 <= args.from_id <= len(rows)
        def check_row(row):
            file = Path(tmp) / (row["id"].replace("-", "") + ".lean")
            tests = "".join(f"#check {name}\n" for name in row["lean_targets"])
            file.write_text(row["lean_statement"] + tests, encoding="utf-8")
            return row["id"], run("lean", str(file)).strip()

        with ThreadPoolExecutor(max_workers=args.jobs) as pool:
            for problem, result in pool.map(check_row, rows[args.from_id - 1:]):
                print(problem, result, flush=True)
        names = [name for r in rows for name in r["supporting_lemmas"]]
        assert len(names) == len(set(names))
        imports = ["OneLap"] + [name for _, name in MODULE_RANGES]
        file.write_text("".join(f"import {name}\n" for name in imports) +
                        "".join(f"#print axioms {name}\n" for name in names),
                        encoding="utf-8")
        audit = run("lean", str(file))
        print(audit.strip())
        if "sorryAx" in audit or len(audit.splitlines()) != len(names):
            raise ValueError("Incomplete proof or missing axiom report.")
        allowed = {"propext", "Classical.choice", "Quot.sound"}
        for line in audit.splitlines():
            if "depends on axioms: [" in line:
                used = set(line.split("[", 1)[1].removesuffix("]").split(", "))
                if not used <= allowed:
                    raise ValueError(f"Unexpected axiom dependency. {line}")
            elif "does not depend on any axioms" not in line:
                raise ValueError(f"Unexpected audit output. {line}")


if __name__ == "__main__":
    main()
