"""Count inventory.tsv leaves covered by the proved fields in coverage.txt."""
from collections import Counter
from pathlib import Path

here = Path(__file__).parent
proved = [l.split("\t")[0] for l in (here / "coverage.txt").read_text(encoding="utf-8").splitlines() if l]
total, done = Counter(), Counter()
for line in (here / "inventory.tsv").read_text(encoding="utf-8").splitlines()[1:]:
    stage, path = line.split("\t")[0], line.split("\t")[4]
    total[stage] += 1
    done[stage] += any(path == p or path.startswith((p + ".", p + "/")) for p in proved)
for stage in total:
    print(f"| {stage} | {done[stage]} / {total[stage]} |")
print(f"{sum(done.values())} of {sum(total.values())} leaves")
