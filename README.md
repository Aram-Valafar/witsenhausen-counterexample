# Witsenhausen's counterexample at the canonical benchmark

Lean proof revision `6f3cfc89515e09d7190b237377ae9a87bb3b880f`

The [main theorem file](research/extension/discharge/Discharge.lean)
specifies the optimal class of Borel policies and proves the value and
jump bounds. [Verification notes](research/extension/discharge/STATUS.md)
describe the numerical checks and resource requirements.

This archive contains the Lean sources, toolchain and dependency pins,
finite integer inputs, the premise inventory and the recorded results
of the final audit. No compiled Lean objects are included. You will need
network access for the pinned dependencies unless they are already cached.
The numerical checks require substantial CPU time and memory.

## Rebuild

Start in this directory on Linux or WSL, with Bash, Python 3 and Lean
available through elan. Use a new build directory for a fresh check.

```sh
sha256sum -c SHA256SUMS
```

```sh
bash research/extension/build/setup-wsl.sh
cd ~/wits-build
lake exe cache get
LEAN_NUM_THREADS=1 lake build +Discharge:olean
lake env lean -DwarningAsError=true discharge/Check.lean
python3 discharge/leaves.py
```

The expected last line is `584 of 584 leaves`. The separate
[final Lean log](lean-audit.txt) records the axioms of the five main
theorems and the field and declaration checks. The public theorem names
belong to `Witsenhausen.Anchor.Discharge`.

The binary files are read by Lean as numerical proposals. Preserve their
locations relative to the modules that read them. Search code is unnecessary
for verification.
