# Global Optimality in Witsenhausen's Counterexample at the Canonical Benchmark

[Preprint](research/papers/global-optimality/global-optimality.pdf) ·
[LaTeX source](research/papers/global-optimality/global-optimality.tex) ·
[Abstract](research/extension/ABSTRACT.md) ·
[Proof and build instructions](research/extension/discharge/STATUS.md)

At $k=1/5$, with source variance $25$ and noise variance $1$, there is a
unique optimal pair of Borel policies up to null sets. Its cost rounds to
**0.166922310095540647682618268096** at thirty decimal places. The optimal
class has an odd representative. Every nondecreasing optimal signal is
strictly increasing and has infinitely many jumps in both tails.

The proofs of all three main theorems are formalized and verified end to end
in Lean 4. They cover the continuous Gaussian problem, existence of a
minimizer, comparison with every Borel policy and all required numerical
inequalities. External searches supply candidate data. Lean verifies the
bounds those data must satisfy.

## Reading the proof

The [problem definition](research/extension/lean/Anchor.lean) specifies the
Gaussian cost, admissible policies and equality up to null sets. The
[main Lean file](research/extension/discharge/Discharge.lean) assembles
the proof. Its public theorems belong to `Witsenhausen.Anchor.Discharge`.

| Result | Lean theorem |
| --- | --- |
| Existence, uniqueness up to null sets and odd symmetry | `global_optimality` |
| Exact characterization of every minimizing policy | `stationary_characterization` |
| Certified interval and the first thirty decimal places | `optimal_value` and `optimal_decimals` |
| All discontinuities, height bounds and the asymptotic spacing law | `optimal_jumps` |

The [analytic reduction](research/extension/lean/AnchorStageH.lean) collects
the finite verification tasks. The [checker](research/extension/discharge/Check.lean)
matches the proofs to all 584 premise leaves and audits their axiom dependencies.
The global theorem separately checks that all the witnesses fit together.

## Reproducing the proof

The [proof snapshot](https://github.com/Aram-Valafar/witsenhausen-counterexample/tree/proof-6f3cfc89515e)
contains the exact files from the verification archive for source revision
`6f3cfc89515e` cited in the paper. The current branch adds the paper and
its sources. [The audit log](lean-audit.txt) records the checks on the five
main results and the imported declarations. The only axioms reported are
`propext`, `Classical.choice`, and `Quot.sound`.

Use Linux or WSL with Bash, Python 3, Git, and Lean through elan. The project
pins Lean and Mathlib to 4.24.0. Run the following from the repository root
with a fresh build directory.

```sh
sha256sum -c --quiet SHA256SUMS
bash research/extension/build/setup-wsl.sh
cd ~/wits-build
lake exe cache get
LEAN_NUM_THREADS=1 lake build +Discharge:olean
lake env lean -DwarningAsError=true discharge/Check.lean
python3 discharge/leaves.py
```

The last command summarizes the coverage file and should report
`584 of 584 leaves`. The preceding Lean commands check the proofs.
The [verification notes](research/extension/discharge/STATUS.md) describe
the resource requirements and individual stages. Allow substantial CPU
time, memory, and disk space for a full rebuild.

Keep each binary certificate next to the Lean module that reads it.
These files supply integer inputs to the checks. The Lean kernel verifies
the inequalities needed by the theorems. Start with a new build directory
after changing an input, since Lake does not track these reads.

## Building the paper

The [LaTeX source](research/papers/global-optimality/global-optimality.tex)
includes the figure and bibliography. Run pdfLaTeX until the references
stabilize.

```sh
cd research/papers/global-optimality
pdflatex -no-shell-escape -halt-on-error global-optimality.tex
pdflatex -no-shell-escape -halt-on-error global-optimality.tex
```
