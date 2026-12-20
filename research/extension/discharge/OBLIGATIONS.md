# Open numerical premises at the Gaussian anchor

At k=1/5 and σ₀=5, [global_certificate](../lean/AnchorStageH.lean)
reduces the unrestricted result to nine propositions. This appendix fixes
commit `8b1af77c15e8a3bc612cbeabb82e9b5436f5c96b`. The kernel-checked
discharge library covers **314 of 584 occurrences** through 181 fields.
That leaves **244 of 547** occurrences on the uniqueness side and
**26 of 37** on the value side. [Attainment](../lean/STATEMENT.md)
already holds without these inputs. The open count measures occurrences,
including repeated tests. It gives no estimate of proof effort.

**Joint satisfaction remains open.** A single choice of
`D, Q, T, s, R, r, M, t, N` must supply all the premises in the theorem.
In particular the inverse equations in F are exact. Interval overlap does
not establish those equations. The three calibration sheets each require
one set of coordinates, forms and linear prices for the whole conjunction
at a given input. A separate vector for each inequality would be insufficient.
The replay results below are evidence for particular numerical tests.
The [scope of the external checks](../lean/STATEMENT.md#reproduction) still
applies. No row below counts as a Lean discharge at this snapshot.

### Coverage at the snapshot

| Family | Covered | Open | Shared data | Joint status |
|---|---:|---:|---|---|
| [A · CenterCells](#a-center) | 15/61 | 46 | One center table D | Open |
| [B · ExteriorCells](#b-exterior) | 180/220 | 40 | Fixed levels, local challengers | Open |
| [C · ShapeCells](#c-shape) | 18/34 | 16 | One replay Q with the following ceilings | Open |
| [C · ceilings](#c-ceilings) | 0/7 | 7 | The same Q | Open |
| [D · LocationCells](#d-location) | 37/78 | 41 | One table T and input-dependent early sheets | Open |
| [E · CalibrationCells](#e-calibration) | 50/108 | 58 | Fixed and moving boards and one tail cover | Open |
| [F · CoreCells](#f-core) | 0/30 | 30 | One sweep s and price system R | Exact inverse gap |
| [G · LateralCells](#g-lateral) | 3/9 | 6 | Uniform support tests | Open |
| [H · ValueCells](#h-value) | 11/37 | 26 | One fee vector and Gram matrix per size | Open |

### Reading the tables

Each row number links to its **full Lean proposition**, including outer
quantifiers and implication hypotheses. Its evidence code links to the
script, precision, rerun route and limitations. The field path uses
`/∀` for a telescope and `.l` or `.r` for a conjunction. An existential
counts once even when its body contains many conditions. The scope paragraph
above each table applies to every row. The exact binders take precedence.

At this snapshot 97 rows flag an unreported minimum, including 37
projection rows with a strict integer cost bound but no face margin.
Two further rows require exact inverse identities. Other rows include
non-strict identities, subtests and normalized bounds as specified below.

A positive margin points in the direction of success. Inequalities with
`>` or `≥` report conservative lower bounds after allowing for displayed
interval radii. Unqualified numbers are exact table arithmetic. A tight
nonstrict comparison can have zero slack. **Identity** denotes equality,
which has no numerical margin. **NR** flags a missing reproducible
leafwise minimum, including cases where the code checks a sign without
printing the minimum. **GAP** marks a missing exact check. A **test**,
**proxy**, **group**, **normalized**, **scaled** or named margin refers only
to the indicated subtest, family minimum or change of units. In particular,
a positive minimum of a price grid need not be separation from its cutoff.
**Thin** flags absolute figures below 10⁻⁶ in the displayed units or a
small cap with unknown slack. The flag makes no comparison across physical scales. Every entry with only a proxy or group bound
still lacks a separate full-proposition margin.

### How to reproduce the comparisons

Work from the pinned sources. Commands beginning in `research/extension`
use its paths. Keep any new logs and capture directories separate from
the retained evidence. Assertions must be enabled.

* **L** uses Lean 4.24 with the repository's Mathlib revision. In a separate
  [Lake build workspace](../build/setup-wsl.sh) run the commands below.
  The first two regenerate field matches and check the allowed axioms.
  For the expanded propositions use the accompanying
  [Inventory.lean](Inventory.lean) on the snapshot theorem. It binds the
  complete local telescope with `mkForallFVars` before printing each leaf.
  The compact [inventory](inventory.tsv) keeps its original previews.
  Select a path if none of its ancestors (including itself, splitting on
  `.` or `/`) occurs in the snapshot [coverage](coverage.txt).
  Check against the 270 identifiers below. Later proofs can change
  coverage and leave this historical appendix unchanged.

```sh
lake build Discharge
lake env lean discharge/Check.lean
python3 discharge/leaves.py
lake env lean discharge/Inventory.lean
```

* **R** runs the 36 numbered steps of [replay.py](../replay.py) with
  `uv run --offline --python 3.11 replay.py` from the extension directory.
  Compare the named steps to [replay 09](../anchor-replay-09.txt).
  The [isolated protocol](../review/END_TO_END.md) describes the source
  archive, cached packages and independent signed-path capture.
* **M** runs `lake env python3 -B -u "$EXT/review/check_anchor.py"` in the
  Lean project with `EXT` the absolute extension directory. Follow the
  [build prerequisites](../lean/STATEMENT.md#reproduction). The driver
  runs [calibrated_inputs.py](../review/calibrated_inputs.py) and
  [global_inputs.py](../review/global_inputs.py) with the pinned stack.
  Compare [the audit log](../review/anchor-m3b-01.txt), lines 10330–10560.
  It repeats R12–26 and checks retained inputs for the earlier passes.
  Rebuilding the entire signed search requires R and the capture below.
* **I** runs an individual review script under Python 3.11. For example,
  from the extension directory run the following to reproduce the
  [rank results](../review/rank-caps-09a.txt). Use the same environment
  for `value_audit.py` with the absolute replay log as its argument.
  [END_TO_END.md](../review/END_TO_END.md) gives the capture, support
  and path audit commands, including the required fresh capture path.

```sh
export PYTHONPATH="$PWD/local" PYTHONDONTWRITEBYTECODE=1 NUMBA_BOUNDSCHECK=1
export NUMBA_NUM_THREADS=12 OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 MKL_NUM_THREADS=1
uv run --offline --no-project --python 3.11 --with python-flint==0.9.0 \
    --with numpy==2.4.6 --with scipy==1.17.0 --with numba==0.68.1 \
    --with llvmlite==0.50.0 python -B -u review/rank_caps.py
```

Arb precision below is in bits. Integer and rational comparisons use the
printed scales. Floating-point proposals only supply candidate witnesses
where the scripts recheck their signs with interval or integer arithmetic.

## A Center

One `D : CGrid.Table` supplies weights, tariffs, binary prices, tags and both
recurrences. The source and the 13-band rule are fixed. Within D, a tag can
depend on the ordered pair and the opposite tag, but it must work at every
corner. The binary supporting coefficients can depend on the spacing,
and the incident dual triple can depend on its distance. The same triple
must pay positivity, the integral and the strict slope test. The integer
trace does not instantiate D or the continuum support inequalities.

| ID | Field path | Mathematical statement | Check | Smallest documented margin |
|---|---|---|---|---|
| [A01](#a01) | `CenterCells.trial.quadratic` | Bound the unscaled squared displacement of the fixed 13-band policy. | [A0](#check-a0) | thin >1.3458e−26 |
| [A02](#a02) | `CenterCells.trial.moments` | Bound its integrated posterior variance using the same signal. | [A0](#check-a0) | thin >4.7306e−28 |
| [A03](#a03) | `CenterCells.table.mesh.hats/∀` | Each dyadic site weight is below the Gaussian integral of its hat. | [A1](#check-a1) | NR |
| [A04](#a04) | `CenterCells.table.mesh.mass` | Retain at most unit mass on the source grid. | [A1](#check-a1) | 15674/536870912 |
| [A05](#a05) | `CenterCells.table.mesh.base` | The mass credit covers the baseline after both interpolation debits. | [A1](#check-a1) | thin 29/219902325555200 |
| [A06](#a06) | `CenterCells.table.rows/∀.lo` | Tariff windows begin at nonnegative risk. | [A1](#check-a1) | 0 |
| [A07](#a07) | `CenterCells.table.rows/∀.hi` | All windows end by risk 0.305. | [A1](#check-a1) | 0 |
| [A08](#a08) | `CenterCells.table.rows/∀.lt` | Every height window has positive width. | [A1](#check-a1) | 0.005 |
| [A09](#a09) | `CenterCells.table.rows/∀.positive` | The quadratic price is strictly positive. | [A1](#check-a1) | 0.018064 |
| [A10](#a10) | `CenterCells.table.rows/∀.cap` | The price is at most the transport coefficient 0.04. | [A1](#check-a1) | 0.001955 |
| [A11](#a11) | `CenterCells.table.rows/∀.range` | The reach lies between 3 + 1/32 and 6. | [A1](#check-a1) | 0.359375 |
| [A12](#a12) | `CenterCells.table.rows/∀.start` | Each ray reaches cost 0.305 by its radius. | [A1](#check-a1) | 0.17885947265625 |
| [A13](#a13) | `CenterCells.table.rows/∀.slope` | The quadratic slope covers the continuation slope. | [A1](#check-a1) | 0.0753019 |
| [A14](#a14) | `CenterCells.table.rows/∀.minorant/∀` | For every admissible distance and displacement, a zero, cosine or binary bound pays the near price. | [A1](#check-a1) | NR |
| [A15](#a15) | `CenterCells.table.rows/∀.strong/∀` | The same alternatives pay the branch quadratic through distance 0.56. | [A1](#check-a1) | NR |
| [A16](#a16) | `CenterCells.table.rows/∀.branch_pos` | Every branch coefficient is positive. | [A1](#check-a1) | NR |
| [A17](#a17) | `CenterCells.table.cover/∀` | The 29 height windows cover the full risk range. | [A1](#check-a1) | 0 at joins |
| [A18](#a18) | `CenterCells.table.binary/∀` | One curvature and slope per distance support all corner pairs with the interpolation debit. | [A1](#check-a1) | NR |
| [A19](#a19) | `CenterCells.table.start/∀` | Initialize the forward price below the incoming ray after charge. | [A1](#check-a1) | NR |
| [A20](#a20) | `CenterCells.table.finish/∀` | Initialize the backward price below the outgoing ray after charge. | [A1](#check-a1) | NR |
| [A21](#a21) | `CenterCells.table.stepL/∀` | A predecessor tag works for every pair of corners in the forward recurrence. | [A1](#check-a1) | NR |
| [A22](#a22) | `CenterCells.table.stepR/∀` | A successor tag works for every pair of corners in the backward recurrence. | [A1](#check-a1) | NR |
| [A23](#a23) | `CenterCells.table.endL/∀` | For early left endpoints a single tag closes every corner above the target. | [A1](#check-a1) | group >0.00878568 |
| [A24](#a24) | `CenterCells.table.endR/∀` | For late right endpoints a single tag closes every corner above the target. | [A1](#check-a1) | group >0.00878568 |
| [A25](#a25) | `CenterCells.table.pair/∀.least` | Survivors have inner distance at least 187/32. | [A1](#check-a1) | 0 |
| [A26](#a26) | `CenterCells.table.pair/∀.most` | Survivors have outer distance at most 239/32. | [A1](#check-a1) | 0 |
| [A27](#a27) | `CenterCells.table.pair/∀.small` | Both surviving height caps are at most 0.14. | [A1](#check-a1) | 0 |
| [A28](#a28) | `CenterCells.table.pair/∀.nearest` | The closer of the two center trials costs strictly less than 0.59. | [A1](#check-a1) | ≥31/25600 |
| [A29](#a29) | `CenterCells.table.pair/∀.left.thin/∀` | The left height is at most 0.08 in the five-unit window. | [A1](#check-a1) | NR |
| [A30](#a30) | `CenterCells.table.pair/∀.left.lower` | At 2.7 the left trial beats the rival branch. | [A1](#check-a1) | 0.00350005625 |
| [A31](#a31) | `CenterCells.table.pair/∀.left.upper` | By 3.85 the opposite trial beats the left branch. | [A1](#check-a1) | group ≥0.0123261375 |
| [A32](#a32) | `CenterCells.table.pair/∀.left.inner/∀` | In the central range the opposite trial already wins at 3.75 on the left. | [A1](#check-a1) | group ≥0.0123261375 |
| [A33](#a33) | `CenterCells.table.pair/∀.right.thin/∀` | The reflected right height is at most 0.08 in the five-unit window. | [A1](#check-a1) | NR |
| [A34](#a34) | `CenterCells.table.pair/∀.right.lower` | At 2.7 the reflected right trial beats the rival branch. | [A1](#check-a1) | 0.00350005625 |
| [A35](#a35) | `CenterCells.table.pair/∀.right.upper` | By 3.85 the opposite trial beats the reflected right branch. | [A1](#check-a1) | group ≥0.0123261375 |
| [A36](#a36) | `CenterCells.table.pair/∀.right.inner/∀` | In the central range the opposite trial already wins at 3.75 on the reflected right. | [A1](#check-a1) | group ≥0.0123261375 |
| [A37](#a37) | `CenterCells.floor.long/∀` | The binary tie cost exceeds 0.36672788 from spacing 1.98 onward. | [A2](#check-a2) | thin >9.97953e−9 |
| [A38](#a38) | `CenterCells.floor.apart/∀` | Equal-weight binary risk exceeds 0.61 throughout the forbidden gap. | [A1](#check-a1) | ≥819091/104857600 |
| [A39](#a39) | `CenterCells.pairs.away/∀` | Two nonnegative odds prices rule out simultaneous remote actions. | [A1](#check-a1) | ≥70047/104857600 |
| [A40](#a40) | `CenterCells.incident.first/∀` | On the short interval one positive dual denominator and integral bound force the rising slope. | [A3](#check-a3) | >0.00028712718 |
| [A41](#a41) | `CenterCells.incident.second/∀` | On the next interval the same type of dual certificate beats the falling slope. | [A3](#check-a3) | >0.00142675593 |
| [A42](#a42) | `CenterCells.incident.next/∀` | For larger gaps a single weight pays risk and displacement. | [A3](#check-a3) | ≥4748907/104857600 |
| [A43](#a43) | `CenterCells.middle.payment/∀.limits.l` | The crossing cloud begins no farther left than −1. | [A4](#check-a4) | exact 0 |
| [A44](#a44) | `CenterCells.middle.payment/∀.limits.r.l` | The cloud ends no farther right than 1. | [A4](#check-a4) | exact 0 |
| [A45](#a45) | `CenterCells.middle.payment/∀.limits.r.r` | The observation exceeds 1. | [A4](#check-a4) | ≥0.9 |
| [A46](#a46) | `CenterCells.middle.payment/∀.data` | One choice of distance, gap, variance and cutoff pays the one-sided curvature score and all guards. | [A4](#check-a4) | proxy >0.01132940285 |

## B Exterior

The levels and domains are fixed. Each exit is ∀ admissible history, ∃
one label z for both travel and surcharge. There is no global z.
A contact can select its own disjunct. The mixed test uses one triple
`u, m, M` for its supremum integral and strict excess. The projection
tests are uniform implications for all admitted slices. The short and long
tests split at 15/8 in the second case and 11/8 in the other three.
Connecting the interval envelopes to the exact supremum integrals and
proving complete box coverage remain necessary.

| ID | Field path | Mathematical statement | Check | Smallest documented margin |
|---|---|---|---|---|
| [B01](#b01) | `ExteriorCells.first.toFirstProjection.exit/∀` | For each first exit, one replacement label makes travel plus surcharge strictly cheaper than the cone. | [B1](#check-b1) | normalized >0.01915985124 |
| [B02](#b02) | `ExteriorCells.first.toFirstProjection.initial/∀` | The rough first slice must clear spacing 37/8. | [BP](#check-bp) | thin cost ≥1/104857600, face NR |
| [B03](#b03) | `ExteriorCells.first.toFirstProjection.final/∀.l` | The refined risk is below 0.18. | [BP](#check-bp) | thin cost ≥1/104857600, face NR |
| [B04](#b04) | `ExteriorCells.first.toFirstProjection.final/∀.r.l` | The refined spacing exceeds 85/16. | [BP](#check-bp) | thin cost ≥1/104857600, face NR |
| [B05](#b05) | `ExteriorCells.first.toFirstProjection.final/∀.r.r.l` | The outgoing offset lies strictly between 19/8 and 4. | [BP](#check-bp) | thin cost ≥1/104857600, face NR |
| [B06](#b06) | `ExteriorCells.first.toFirstProjection.final/∀.r.r.r.l` | The incoming length is below 31/8. | [BP](#check-bp) | thin cost ≥1/104857600, face NR |
| [B07](#b07) | `ExteriorCells.first.toFirstProjection.final/∀.r.r.r.r` | The first crossing costs less than 0.66. | [BP](#check-bp) | thin cost ≥1/104857600, face NR |
| [B08](#b08) | `ExteriorCells.rank.second.first/∀` | Rule out a second contact at short displacements by the mixed derivative and risk test. | [BR2](#check-br2) | test >0.00013743721 |
| [B09](#b09) | `ExteriorCells.rank.second.last/∀` | Rule out a second contact at longer displacements by risk, a binary price or negative allowance. | [BR2](#check-br2) | test ≥372883/13107200 |
| [B10](#b10) | `ExteriorCells.rank.third.first/∀` | Rule out a third contact at short displacements by the mixed derivative and risk test. | [BR3](#check-br3) | test >0.04772376 |
| [B11](#b11) | `ExteriorCells.rank.third.last/∀` | Rule out a third contact at longer displacements by risk, a binary price or negative allowance. | [BR3](#check-br3) | test ≥261097/4194304 |
| [B12](#b12) | `ExteriorCells.rank.early.first/∀` | Rule out a early fourth contact at short displacements by the mixed derivative and risk test. | [BRE](#check-bre) | test >0.19504646 |
| [B13](#b13) | `ExteriorCells.rank.early.last/∀` | Rule out a early fourth contact at longer displacements by risk, a binary price or negative allowance. | [BRE](#check-bre) | test ≥5313/262144 |
| [B14](#b14) | `ExteriorCells.rank.late.first/∀` | Rule out a late fourth contact at short displacements by the mixed derivative and risk test. | [BRL](#check-brl) | test >0.24164189 |
| [B15](#b15) | `ExteriorCells.rank.late.last/∀` | Rule out a late fourth contact at longer displacements by risk, a binary price or negative allowance. | [BRL](#check-brl) | test ≥190417/4194304 |
| [B16](#b16) | `ExteriorCells.second.level.r/∀` | For each second exit, one replacement label makes travel plus surcharge strictly cheaper than the cone. | [B2](#check-b2) | normalized >0.06579676993 |
| [B17](#b17) | `ExteriorCells.second.projection.initial/∀` | The rough second spacing exceeds 79/16. | [BP](#check-bp) | thin cost ≥1/104857600, face NR |
| [B18](#b18) | `ExteriorCells.second.projection.final/∀.l.length` | The second incoming length lies in its open interval. | [BP](#check-bp) | thin cost ≥1/104857600, face NR |
| [B19](#b19) | `ExteriorCells.second.projection.final/∀.l.spacing` | The second spacing exceeds its stated lower limit. | [BP](#check-bp) | thin cost ≥1/104857600, face NR |
| [B20](#b20) | `ExteriorCells.second.projection.final/∀.l.risk` | The second contact risk is strictly below its cap. | [BP](#check-bp) | thin cost ≥1/104857600, face NR |
| [B21](#b21) | `ExteriorCells.second.projection.final/∀.l.price` | The second price stays strictly below its budget. | [BP](#check-bp) | thin cost ≥1/104857600, face NR |
| [B22](#b22) | `ExteriorCells.second.projection.final/∀.r` | The second outgoing offset is in the specified open interval. | [BP](#check-bp) | thin cost ≥1/104857600, face NR |
| [B23](#b23) | `ExteriorCells.third.level.r/∀` | For each third exit, one replacement label makes travel plus surcharge strictly cheaper than the cone. | [B3](#check-b3) | normalized >0.15188001389 |
| [B24](#b24) | `ExteriorCells.third.projection.initial/∀` | With a compatible predecessor the rough third spacing exceeds 5.25. | [BP](#check-bp) | thin cost ≥1/104857600, face NR |
| [B25](#b25) | `ExteriorCells.third.projection.final/∀.l` | The refined third outgoing offset is between 2.625 and 4.625. | [BP](#check-bp) | thin cost ≥1/104857600, face NR |
| [B26](#b26) | `ExteriorCells.third.projection.final/∀.r.l/∀.length` | The early third incoming length lies in its open interval. | [BP](#check-bp) | thin cost ≥1/104857600, face NR |
| [B27](#b27) | `ExteriorCells.third.projection.final/∀.r.l/∀.spacing` | The early third spacing exceeds its stated lower limit. | [BP](#check-bp) | thin cost ≥1/104857600, face NR |
| [B28](#b28) | `ExteriorCells.third.projection.final/∀.r.l/∀.risk` | The early third contact risk is strictly below its cap. | [BP](#check-bp) | thin cost ≥1/104857600, face NR |
| [B29](#b29) | `ExteriorCells.third.projection.final/∀.r.l/∀.price` | The early third price stays strictly below its budget. | [BP](#check-bp) | thin cost ≥1/104857600, face NR |
| [B30](#b30) | `ExteriorCells.third.projection.final/∀.r.r/∀.length` | The late third incoming length lies in its open interval. | [BP](#check-bp) | thin cost ≥1/104857600, face NR |
| [B31](#b31) | `ExteriorCells.third.projection.final/∀.r.r/∀.spacing` | The late third spacing exceeds its stated lower limit. | [BP](#check-bp) | thin cost ≥1/104857600, face NR |
| [B32](#b32) | `ExteriorCells.third.projection.final/∀.r.r/∀.risk` | The late third contact risk is strictly below its cap. | [BP](#check-bp) | thin cost ≥1/104857600, face NR |
| [B33](#b33) | `ExteriorCells.third.projection.final/∀.r.r/∀.price` | The late third price stays strictly below its budget. | [BP](#check-bp) | thin cost ≥1/104857600, face NR |
| [B34](#b34) | `ExteriorCells.third.projection.sharpen/∀.l.length` | The refined third incoming length lies in its open interval. | [BS](#check-bs) | thin cost ≥1/104857600, face NR |
| [B35](#b35) | `ExteriorCells.third.projection.sharpen/∀.l.spacing` | The refined third spacing exceeds its stated lower limit. | [BS](#check-bs) | thin cost ≥1/104857600, face NR |
| [B36](#b36) | `ExteriorCells.third.projection.sharpen/∀.l.risk` | The refined third contact risk is strictly below its cap. | [BS](#check-bs) | thin cost ≥1/104857600, face NR |
| [B37](#b37) | `ExteriorCells.third.projection.sharpen/∀.l.price` | The refined third price stays strictly below its budget. | [BS](#check-bs) | thin cost ≥1/104857600, face NR |
| [B38](#b38) | `ExteriorCells.third.projection.sharpen/∀.r` | The refined third outgoing offset is in the specified open interval. | [BS](#check-bs) | thin cost ≥1/104857600, face NR |
| [B39](#b39) | `ExteriorCells.fourth.early.r/∀` | For each early fourth exit, one replacement label makes travel plus surcharge strictly cheaper than the cone. | [B4](#check-b4) | normalized >0.08997574433 |
| [B40](#b40) | `ExteriorCells.fourth.late.r/∀` | For each late fourth exit, one replacement label makes travel plus surcharge strictly cheaper than the cone. | [B5](#check-b5) | normalized >0.03449622401 |

## C Shape

Choose one `Q : Shape.Replay` before any pass, bin or edge. Its ledger
and scores must support every row and the seven ceiling occurrences.
Local boxes may vary by trial. A bid chosen at a knot is shared across
neighboring transitions. The external signed search fixes one candidate
data set. The real-rank and interpolation clauses still need to be
verified for that same ledger.

| ID | Field path | Mathematical statement | Check | Smallest documented margin |
|---|---|---|---|---|
| [C01](#c01) | `ShapeCells.ledger.partition.low/∀` | Each left bin endpoint equals the rank at its own index. | [C1](#check-c1) | identity |
| [C02](#c02) | `ShapeCells.ledger.partition.high/∀` | Each right endpoint equals the next rank. | [C1](#check-c1) | identity |
| [C03](#c03) | `ShapeCells.ledger.trials/∀` | One rate box per trial encloses all paired bin actions. | [C1](#check-c1) | NR |
| [C04](#c04) | `ShapeCells.ledger.edge/∀.localCost` | The band charge plus interpolation cost fits the ask and two bonuses. | [C2](#check-c2) | NR |
| [C05](#c05) | `ShapeCells.ledger.edge/∀.origin/∀` | At the left boundary every incoming cost is nonpositive. | [C2](#check-c2) | NR |
| [C06](#c06) | `ShapeCells.ledger.edge/∀.finish/∀` | At the right boundary every outgoing cost is nonpositive. | [C2](#check-c2) | NR |
| [C07](#c07) | `ShapeCells.ledger.edge/∀.score/∀` | Each legal row has a score supported by the two passes and the local cost. | [C2](#check-c2) | NR |
| [C08](#c08) | `ShapeCells.ledger.motion/∀/∀` | The interpolation charge pays the transport change uniformly in the rank split. | [C2](#check-c2) | NR |
| [C09](#c09) | `ShapeCells.ledger.cut/∀.capped.l/∀` | The absolute left bid in every bin is at most one quarter. | [C2](#check-c2) | NR |
| [C10](#c10) | `ShapeCells.ledger.cut/∀.capped.r/∀` | The absolute right bid in every bin is at most one quarter. | [C2](#check-c2) | NR |
| [C11](#c11) | `ShapeCells.ledger.cut/∀.support/∀` | The common bid and impulse support all admissible contrasts after the mass debit. | [C2](#check-c2) | NR |
| [C12](#c12) | `ShapeCells.ledger.cut/∀.forward` | The forward ledger respects every neighboring transition. | [C2](#check-c2) | NR |
| [C13](#c13) | `ShapeCells.ledger.cut/∀.backward` | The backward ledger respects every neighboring transition. | [C2](#check-c2) | NR |
| [C14](#c14) | `ShapeCells.convexity.mixture/∀` | The Gaussian integral of the mixture lower score is positive throughout the wedge. | [CM](#check-cm) | scaled test >0.04000262944 |
| [C15](#c15) | `ShapeCells.convexity.kernel.same.partials/∀` | Every within-cloud prefix integral stays above −0.155. | [CK](#check-ck) | >0.00065624494 |
| [C16](#c16) | `ShapeCells.convexity.kernel.opposite/∀` | One moment minorant on each admitted pair gives positive cross-cloud curvature. | [CK](#check-ck) | test >6.97310e−6 |

## C Ceilings

These are the seven components of `Q.ceilings`. They all refer to the
totals of the Q in C. Both signs, every pass and every layer are required.
The integer minima in the record agree with all six constants. No separate
choice of Q for each pass is permitted.

| ID | Field path | Mathematical statement | Check | Smallest documented margin |
|---|---|---|---|---|
| [U01](#u01) | `ceilings/∀.l` | Every total score attains at least the integer minimum of its pass. | [C4](#check-c4) | 0 at recorded minima |
| [U02](#u02) | `ceilings/∀.r/∀.l.l` | Every score at or below the ceiling respects the live lower bound on the left cut. | [C4](#check-c4) | NR |
| [U03](#u03) | `ceilings/∀.r/∀.l.r` | Every score at or below the ceiling respects the live upper bound on the left cut. | [C4](#check-c4) | NR |
| [U04](#u04) | `ceilings/∀.r/∀.r.l.l` | Every score at or below the ceiling respects the live lower bound on the right cut. | [C4](#check-c4) | NR |
| [U05](#u05) | `ceilings/∀.r/∀.r.l.r` | Every score at or below the ceiling respects the live upper bound on the right cut. | [C4](#check-c4) | NR |
| [U06](#u06) | `ceilings/∀.r/∀.r.r.l` | Every score at or below the ceiling respects the live lower bound on the span. | [C4](#check-c4) | NR |
| [U07](#u07) | `ceilings/∀.r/∀.r.r.r` | Every score at or below the ceiling respects the live upper bound on the span. | [C4](#check-c4) | NR |

## D Location

The early sheet takes an extended configuration satisfying both rank
boxes and the moving constraints. For each such input there must exist
**one** `C, T, A, B` satisfying all five numerical clauses. This local T
is a family of forms. The outer `T : TerminalGrid.Samples` is a separate
object, fixed across the 289 × 205 samples and all 5,569 price cells.
Certificates may vary by cell. The two common kernel rows repeat C and the
five projection rows repeat E. The three location columns already have Lean
proofs at this snapshot.

| ID | Field path | Mathematical statement | Check | Smallest documented margin |
|---|---|---|---|---|
| [D01](#d01) | `LocationCells.kernel.common.same.partials/∀` | Every within-cloud prefix integral stays above −0.155. | [CK](#check-ck) | >0.00065624494 |
| [D02](#d02) | `LocationCells.kernel.common.opposite/∀` | One moment minorant on each admitted pair gives positive cross-cloud curvature. | [CK](#check-ck) | test >6.97310e−6 |
| [D03](#d03) | `LocationCells.kernel.wide.partials/∀` | Every outer within-cloud prefix integral stays above −0.12. | [DK](#check-dk) | >0.00058923283 |
| [D04](#d04) | `LocationCells.kernel.cross/∀` | The outer cross-cloud pair admits a positive moment lower bound. | [DK](#check-dk) | test >0.92410134 |
| [D05](#d05) | `LocationCells.family.sheet/∀.plan.nominal/∀.ordered` | All nominal tiles have positive length. | [D9](#check-d9) | test >6.58924924 |
| [D06](#d06) | `LocationCells.family.sheet/∀.plan.nominal/∀.derivative/∀` | The physical derivative lies in [0, 0.05] throughout every nominal tile. | [D9](#check-d9) | test >0.01434326 |
| [D07](#d07) | `LocationCells.family.sheet/∀.plan.nominal/∀.width` | Each nominal signal range has width at most 0.412. | [D9](#check-d9) | test >0.16494295 |
| [D08](#d08) | `LocationCells.family.sheet/∀.plan.actual/∀` | The actual cut sequence gives positive tile lengths. | [D9](#check-d9) | test >5.875 |
| [D09](#d09) | `LocationCells.family.sheet/∀.plan.adjacent/∀` | Neighboring nominal endpoints coincide. | [D9](#check-d9) | identity |
| [D10](#d10) | `LocationCells.family.sheet/∀.plan.matchCut/∀` | Neighboring actual endpoints coincide. | [D9](#check-d9) | identity |
| [D11](#d11) | `LocationCells.family.sheet/∀.plan.pair/∀.box` | Each linked pair lies in its translated rate box. | [D9](#check-d9) | NR |
| [D12](#d12) | `LocationCells.family.sheet/∀.plan.pair/∀.ratio` | The absolute tilt stays below the link cap. | [D9](#check-d9) | test >0.00308235 |
| [D13](#d13) | `LocationCells.family.sheet/∀.plan.pair/∀.debit` | The binary change fits the link debit. | [D9](#check-d9) | test >0.00010406520 |
| [D14](#d14) | `LocationCells.family.sheet/∀.plan.pair/∀.avgA` | The signed first mean lies within its allowed interval. | [D9](#check-d9) | test >0.00018079398 |
| [D15](#d15) | `LocationCells.family.sheet/∀.plan.pair/∀.avgB` | The signed second mean lies within its allowed interval. | [D9](#check-d9) | test >0.00010529443 |
| [D16](#d16) | `LocationCells.family.sheet/∀.plan.pair/∀.sdA` | The first standard deviation fits its bound. | [D9](#check-d9) | thin variance >6.58674e−7 |
| [D17](#d17) | `LocationCells.family.sheet/∀.plan.pair/∀.sdB` | The second standard deviation fits its bound. | [D9](#check-d9) | thin variance >4.62933e−8 |
| [D18](#d18) | `LocationCells.family.sheet/∀.plan.residual/∀` | The absolute profile residual is bounded at every interior rank. | [D9](#check-d9) | thin test >1.73727e−12 |
| [D19](#d19) | `LocationCells.family.sheet/∀.numeric` | One 7-coordinate early sheet per input satisfies validity, tangent, comparison, floor and stiffness together. | [D9](#check-d9) | thin floor >1.32073712e−17 |
| [D20](#d20) | `LocationCells.family.ends/∀.left` | Identify the nominal left endpoint with the negative reference cut. | [D9](#check-d9) | identity |
| [D21](#d21) | `LocationCells.family.ends/∀.right` | Identify the nominal right endpoint with the reference cut. | [D9](#check-d9) | identity |
| [D22](#d22) | `LocationCells.family.ends/∀.l` | Identify the actual left endpoint with the reflected moving cut. | [D9](#check-d9) | identity |
| [D23](#d23) | `LocationCells.family.ends/∀.r` | Identify the actual right endpoint with the moving cut. | [D9](#check-d9) | identity |
| [D24](#d24) | `LocationCells.family.ends/∀.lower/∀` | The lower endpoint rate pays both the discrepancy and the drag. | [D9](#check-d9) | thin intercept >6.25246e−9 |
| [D25](#d25) | `LocationCells.family.ends/∀.upper/∀` | The upper endpoint rate pays both the discrepancy and the drag. | [D9](#check-d9) | thin intercept >6.25246e−9 |
| [D26](#d26) | `LocationCells.family.mean/∀` | Both target means lie in the stated affine tube around the reference center. | [D9](#check-d9) | thin intercept >5.18575e−9 |
| [D27](#d27) | `LocationCells.prices.table.check.test/∀` | The signed terminal binary score has positive integrated lower bound. | [DT](#check-dt) | test >0.07461651 |
| [D28](#d28) | `LocationCells.prices.table.rows/∀.range` | The 289 knots stay in the allowed ratio range. | [DT](#check-dt) | 0 at endpoints |
| [D29](#d29) | `LocationCells.prices.table.rows/∀.close/∀.l` | The short-distance threshold is nonnegative. | [DT](#check-dt) | >0.80970555 |
| [D30](#d30) | `LocationCells.prices.table.rows/∀.close/∀.r/∀` | Every tabulated price stays below its tilted short-distance support. | [DT](#check-dt) | NR |
| [D31](#d31) | `LocationCells.prices.table.rows/∀.lines/∀` | Each tabulated entry admits a convex combination of two supporting lines. | [DT](#check-dt) | NR |
| [D32](#d32) | `LocationCells.prices.table.rows/∀.far/∀` | Each price is at most 9.5 times its slope. | [DT](#check-dt) | 0 at slope zero |
| [D33](#d33) | `LocationCells.prices.cells/∀` | For each of 5,569 indices one terminal certificate passes with the same global price table. | [DT](#check-dt) | thin floor >8.3390e−23 |
| [D34](#d34) | `LocationCells.crossing.projection.compare/∀.l.length` | The fifth incoming length lies in its open interval. | [DP](#check-dp) | thin cost ≥1/104857600, face NR |
| [D35](#d35) | `LocationCells.crossing.projection.compare/∀.l.spacing` | The fifth spacing exceeds its stated lower limit. | [DP](#check-dp) | thin cost ≥1/104857600, face NR |
| [D36](#d36) | `LocationCells.crossing.projection.compare/∀.l.risk` | The fifth contact risk is strictly below its cap. | [DP](#check-dp) | thin cost ≥1/104857600, face NR |
| [D37](#d37) | `LocationCells.crossing.projection.compare/∀.l.price` | The fifth price stays strictly below its budget. | [DP](#check-dp) | thin cost ≥1/104857600, face NR |
| [D38](#d38) | `LocationCells.crossing.projection.compare/∀.r` | The fifth outgoing offset is in the specified open interval. | [DP](#check-dp) | thin cost ≥1/104857600, face NR |
| [D39](#d39) | `LocationCells.crossing.band.exit.force/∀` | For each sixth exit, one replacement label makes travel plus surcharge strictly cheaper than the cone. | [D5](#check-d5) | normalized >0.04986280912 |
| [D40](#d40) | `LocationCells.crossing.band.tests.first/∀` | Rule out a fifth contact at short displacements by the mixed derivative and risk test. | [DR](#check-dr) | test >0.38467188 |
| [D41](#d41) | `LocationCells.crossing.band.tests.last/∀` | Rule out a fifth contact at longer displacements by risk, a binary price or negative allowance. | [DR](#check-dr) | test ≥441519/2097152 |

## E Calibration

For each admissible six-cut configuration one common sheet must work
inside each zone. The fixed and moving zones have separate existential
quantifiers. Their constants and boards are prescribed. The two hulls and
the two 2,048-vectors are separate existential objects, each shared by
its entire check. The 532 tiles must be chosen **before** the point, then
one containing tile must meet all tests at that point. In the triple test
one vector per index must work at every node and for every observation.
A strip certificate may depend on its index. The available replays address
parts of each construction. Joint satisfaction of each sheet remains open.

| ID | Field path | Mathematical statement | Check | Smallest documented margin |
|---|---|---|---|---|
| [E01](#e01) | `CalibrationCells.tail.projection.compare/∀.l.length` | The fifth incoming length lies in its open interval. | [DP](#check-dp) | thin cost ≥1/104857600, face NR |
| [E02](#e02) | `CalibrationCells.tail.projection.compare/∀.l.spacing` | The fifth spacing exceeds its stated lower limit. | [DP](#check-dp) | thin cost ≥1/104857600, face NR |
| [E03](#e03) | `CalibrationCells.tail.projection.compare/∀.l.risk` | The fifth contact risk is strictly below its cap. | [DP](#check-dp) | thin cost ≥1/104857600, face NR |
| [E04](#e04) | `CalibrationCells.tail.projection.compare/∀.l.price` | The fifth price stays strictly below its budget. | [DP](#check-dp) | thin cost ≥1/104857600, face NR |
| [E05](#e05) | `CalibrationCells.tail.projection.compare/∀.r` | The fifth outgoing offset is in the specified open interval. | [DP](#check-dp) | thin cost ≥1/104857600, face NR |
| [E06](#e06) | `CalibrationCells.tail.launch.derivative/∀` | The launch derivative lower integral is positive after the 0.252 debit. | [EI](#check-ei) | test >0.05991374858 |
| [E07](#e07) | `CalibrationCells.tail.induction.concentration.atom.curvature/∀` | The preceding atom pays its curvature charge for every distant successor. | [EI](#check-ei) | normalized >0.01008322450 |
| [E08](#e08) | `CalibrationCells.tail.induction.concentration.atom.decay/∀` | The preceding atom pays its decay charge. | [EI](#check-ei) | test >0.02793567514 |
| [E09](#e09) | `CalibrationCells.tail.induction.concentration.pair.bounds/∀.limits` | For each geometry a single nonnegative multiplier pair works for all distances at least six. | [EI](#check-ei) | factor >8.40e−6 |
| [E10](#e10) | `CalibrationCells.tail.induction.concentration.pair.solo/∀` | The integrated solo charge dominates the proposed pair kernel. | [EI](#check-ei) | coefficient >0.00170610 |
| [E11](#e11) | `CalibrationCells.tail.induction.concentration.zero` | A single 3,582-hinge hull fits the zero-reserve budget. | [EH](#check-eh) | >2.37557e−5 |
| [E12](#e12) | `CalibrationCells.tail.induction.concentration.reserve` | A single 3,545-hinge hull fits the positive-reserve budget. | [EH](#check-eh) | >1.48405e−6 |
| [E13](#e13) | `CalibrationCells.tail.induction.concentration.first` | One vector of 2,048 prices reduces the width cap from 0.365 to 0.225. | [EH](#check-eh) | >0.00075398420 |
| [E14](#e14) | `CalibrationCells.tail.induction.concentration.second` | A second 2,048-vector reduces the cap from 0.225 to 0.203. | [EH](#check-eh) | >0.00015107381 |
| [E15](#e15) | `CalibrationCells.tail.induction.wide.near.curvature/∀` | The short window pays twice the curvature constant 0.483 throughout its input interval. | [EC](#check-ec) | half-score >0.0004335204 |
| [E16](#e16) | `CalibrationCells.tail.induction.wide.wide/∀` | The reciprocal wide window pays twice 0.48 throughout its wedge. | [EC](#check-ec) | half-score >0.0246753420 |
| [E17](#e17) | `CalibrationCells.tail.induction.rectangles` | One 532-tile array covers every admissible point with all four tests on its selected tile. | [EC](#check-ec) | NR |
| [E18](#e18) | `CalibrationCells.fixed.sheet/∀.plan.nominal/∀.ordered` | All nominal tiles have positive length. | [E11](#check-e11) | test >6.58924924 |
| [E19](#e19) | `CalibrationCells.fixed.sheet/∀.plan.nominal/∀.derivative/∀` | The physical derivative lies in [0, 0.05] throughout every nominal tile. | [E11](#check-e11) | test >0.01438128 |
| [E20](#e20) | `CalibrationCells.fixed.sheet/∀.plan.nominal/∀.width` | Each nominal signal range has width at most 0.412. | [E11](#check-e11) | test >0.16066144 |
| [E21](#e21) | `CalibrationCells.fixed.sheet/∀.plan.actual/∀` | The actual cut sequence gives positive tile lengths. | [E11](#check-e11) | test >6.21421941 |
| [E22](#e22) | `CalibrationCells.fixed.sheet/∀.plan.adjacent/∀` | Neighboring nominal endpoints coincide. | [E11](#check-e11) | identity |
| [E23](#e23) | `CalibrationCells.fixed.sheet/∀.plan.matchCut/∀` | Neighboring actual endpoints coincide. | [E11](#check-e11) | identity |
| [E24](#e24) | `CalibrationCells.fixed.sheet/∀.plan.pair/∀.box` | Each linked pair lies in its translated rate box. | [E11](#check-e11) | NR |
| [E25](#e25) | `CalibrationCells.fixed.sheet/∀.plan.pair/∀.ratio` | The absolute tilt stays below the link cap. | [E11](#check-e11) | test >0.00389506 |
| [E26](#e26) | `CalibrationCells.fixed.sheet/∀.plan.pair/∀.debit` | The binary change fits the link debit. | [E11](#check-e11) | test >0.00035208422 |
| [E27](#e27) | `CalibrationCells.fixed.sheet/∀.plan.pair/∀.avgA` | The signed first mean lies within its allowed interval. | [E11](#check-e11) | test >0.00089333978 |
| [E28](#e28) | `CalibrationCells.fixed.sheet/∀.plan.pair/∀.avgB` | The signed second mean lies within its allowed interval. | [E11](#check-e11) | test >0.00016344930 |
| [E29](#e29) | `CalibrationCells.fixed.sheet/∀.plan.pair/∀.sdA` | The first standard deviation fits its bound. | [E11](#check-e11) | variance >2.18563e−6 |
| [E30](#e30) | `CalibrationCells.fixed.sheet/∀.plan.pair/∀.sdB` | The second standard deviation fits its bound. | [E11](#check-e11) | thin variance >4.78521e−8 |
| [E31](#e31) | `CalibrationCells.fixed.sheet/∀.plan.residual/∀` | The absolute profile residual is bounded at every interior rank. | [E11](#check-e11) | thin test >1.97843e−12 |
| [E32](#e32) | `CalibrationCells.fixed.sheet/∀.numeric` | One 9-coordinate fixed sheet per input satisfies validity, tangent, comparison, floor and stiffness together. | [E11](#check-e11) | thin floor >6.13793093e−18 |
| [E33](#e33) | `CalibrationCells.final.sheet/∀.plan.nominal/∀.ordered` | All nominal tiles have positive length. | [EM](#check-em) | test >6.58924924 |
| [E34](#e34) | `CalibrationCells.final.sheet/∀.plan.nominal/∀.derivative/∀` | The physical derivative lies in [0, 0.05] throughout every nominal tile. | [EM](#check-em) | test >0.01438128 |
| [E35](#e35) | `CalibrationCells.final.sheet/∀.plan.nominal/∀.width` | Each nominal signal range has width at most 0.412. | [EM](#check-em) | test >0.14825400 |
| [E36](#e36) | `CalibrationCells.final.sheet/∀.plan.actual/∀` | The actual cut sequence gives positive tile lengths. | [EM](#check-em) | test >6.57924776 |
| [E37](#e37) | `CalibrationCells.final.sheet/∀.plan.adjacent/∀` | Neighboring nominal endpoints coincide. | [EM](#check-em) | identity |
| [E38](#e38) | `CalibrationCells.final.sheet/∀.plan.matchCut/∀` | Neighboring actual endpoints coincide. | [EM](#check-em) | identity |
| [E39](#e39) | `CalibrationCells.final.sheet/∀.plan.pair/∀.box` | Each linked pair lies in its translated rate box. | [EM](#check-em) | NR |
| [E40](#e40) | `CalibrationCells.final.sheet/∀.plan.pair/∀.ratio` | The absolute tilt stays below the link cap. | [EM](#check-em) | test >0.00357672 |
| [E41](#e41) | `CalibrationCells.final.sheet/∀.plan.pair/∀.debit` | The binary change fits the link debit. | [EM](#check-em) | test >0.00035208422 |
| [E42](#e42) | `CalibrationCells.final.sheet/∀.plan.pair/∀.avgA` | The signed first mean lies within its allowed interval. | [EM](#check-em) | test >0.00089333978 |
| [E43](#e43) | `CalibrationCells.final.sheet/∀.plan.pair/∀.avgB` | The signed second mean lies within its allowed interval. | [EM](#check-em) | test >0.00016344930 |
| [E44](#e44) | `CalibrationCells.final.sheet/∀.plan.pair/∀.sdA` | The first standard deviation fits its bound. | [EM](#check-em) | variance >2.18563e−6 |
| [E45](#e45) | `CalibrationCells.final.sheet/∀.plan.pair/∀.sdB` | The second standard deviation fits its bound. | [EM](#check-em) | thin variance >4.78521e−8 |
| [E46](#e46) | `CalibrationCells.final.sheet/∀.plan.residual/∀` | The absolute profile residual is bounded at every interior rank. | [EM](#check-em) | thin test >1.20504e−14 |
| [E47](#e47) | `CalibrationCells.final.sheet/∀.numeric` | One 9-coordinate moving sheet per input satisfies validity, tangent, comparison, floor and stiffness together. | [EM](#check-em) | thin floor >2.799020e−20 |
| [E48](#e48) | `CalibrationCells.final.ends/∀.left` | Identify the nominal left endpoint with the negative reference cut. | [EM](#check-em) | identity |
| [E49](#e49) | `CalibrationCells.final.ends/∀.right` | Identify the nominal right endpoint with the reference cut. | [EM](#check-em) | identity |
| [E50](#e50) | `CalibrationCells.final.ends/∀.l` | Identify the actual left endpoint with the reflected moving cut. | [EM](#check-em) | identity |
| [E51](#e51) | `CalibrationCells.final.ends/∀.r` | Identify the actual right endpoint with the moving cut. | [EM](#check-em) | identity |
| [E52](#e52) | `CalibrationCells.final.ends/∀.lower/∀` | The lower endpoint rate pays both the discrepancy and the drag. | [EM](#check-em) | thin intercept >1.40598e−8 |
| [E53](#e53) | `CalibrationCells.final.ends/∀.upper/∀` | The upper endpoint rate pays both the discrepancy and the drag. | [EM](#check-em) | thin intercept >1.40598e−8 |
| [E54](#e54) | `CalibrationCells.final.mean/∀` | Both target means lie in the stated affine tube around the reference center. | [EM](#check-em) | thin intercept >5.44427e−10 |
| [E55](#e55) | `CalibrationCells.triples.total/∀` | One price vector per triple supports every observation at all nodes and pays the weighted target. | [ET](#check-et) | thin part >9.22283e−27 |
| [E56](#e56) | `CalibrationCells.strip.binary.left.test/∀` | The earlier binary score has a positive integrated lower bound. | [ES](#check-es) | test >1.97129396 |
| [E57](#e57) | `CalibrationCells.strip.binary.right.test/∀` | The reflected binary score has a positive integrated lower bound. | [ES](#check-es) | test >1.20806187 |
| [E58](#e58) | `CalibrationCells.strip.cells/∀` | For each strip index one triple of numbers passes all cell tests. | [ES](#check-es) | thin floor >9.0862e−29 |

## F Core

There is one `s : Panel.Sweep` with one model, inverse, sequence of
boxes, twelve rates and results, and one `R : Panel.Prices` for the
secant. The same inverse serves every feature and both orientations.
Each end-gap cell can have its own v. The compressed interval calculation
does not furnish the two exact row equations for that common inverse.
This is an evidence gap even if all the rounded upper bounds hold.

| ID | Field path | Mathematical statement | Check | Smallest documented margin |
|---|---|---|---|---|
| [F01](#f01) | `CoreCells.exclusion/∀` | Each of the 489 terminal gap cells admits one price passing its tests. | [F1](#check-f1) | thin >1.06943e−21 |
| [F02](#f02) | `CoreCells.start.tube/∀` | Every permitted offset stays in the translated radius-0.35 action tube. | [F2](#check-f2) | NR |
| [F03](#f03) | `CoreCells.start.base/∀` | The reference stationarity error is at most 10⁻¹⁴ at every base point. | [F2](#check-f2) | thin >4.8539e−15 |
| [F04](#f04) | `CoreCells.start.slope/∀` | The fixed gradient plus transport has absolute secant slope at least 1.1 in the tube. | [F2](#check-f2) | slope >0.007978 |
| [F05](#f05) | `CoreCells.start.price/∀` | The integrated gradient change fits the direct price of its row. | [F2](#check-f2) | NR (rounded comparison) |
| [F06](#f06) | `CoreCells.shrink.axes.scale` | Normalize the first cut tilt to one. | [F3](#check-f3) | identity |
| [F07](#f07) | `CoreCells.shrink.axes.positive/∀` | All valid sites have positive diagonal. | [F3](#check-f3) | NR |
| [F08](#f08) | `CoreCells.shrink.axes.bounded/∀` | The tangent bound covers every valid axis in its row. | [F3](#check-f3) | NR |
| [F09](#f09) | `CoreCells.shrink.axes.nonneg/∀` | Each row tangent cap is nonnegative. | [F3](#check-f3) | NR |
| [F10](#f10) | `CoreCells.shrink.axes.total/∀` | The phase-weighted tangent and row weight fit the net weight. | [F3](#check-f3) | NR |
| [F11](#f11) | `CoreCells.shrink.identities.phase` | The phase row solves the antisymmetric inverse equation exactly. | [F3](#check-f3) | GAP equality |
| [F12](#f12) | `CoreCells.shrink.identities.row/∀` | Every feature row of the same inverse solves the transition equation exactly. | [F3](#check-f3) | GAP equality |
| [F13](#f13) | `CoreCells.shrink.initial` | The initial sweep box equals the specified first box. | [F4](#check-f4) | identity |
| [F14](#f14) | `CoreCells.shrink.steps/∀.rows/∀` | Every step bounds the full single-policy and paired row tests on its incoming box. | [F4](#check-f4) | NR |
| [F15](#f15) | `CoreCells.shrink.steps/∀.prices.phase` | The step inverse phase price fits the output angle. | [F4](#check-f4) | group relative >5.74702e−6 |
| [F16](#f16) | `CoreCells.shrink.steps/∀.prices.cut/∀` | Each step cut radius fits the appropriate output row on both sides. | [F4](#check-f4) | group relative >5.74702e−6 |
| [F17](#f17) | `CoreCells.shrink.steps/∀.prices.profile/∀` | The step profile charge plus the ordinary price fits each diagonal budget. | [F4](#check-f4) | group relative >5.74702e−6 |
| [F18](#f18) | `CoreCells.shrink.steps/∀.phase` | The next angle contains the tighter of the old and computed bounds. | [F4](#check-f4) | NR |
| [F19](#f19) | `CoreCells.shrink.steps/∀.edge` | No transition shrinks the edge budget. | [F4](#check-f4) | NR |
| [F20](#f20) | `CoreCells.shrink.steps/∀.offset/∀` | Every new offset contains the tighter of the two radius bounds. | [F4](#check-f4) | NR |
| [F21](#f21) | `CoreCells.shrink.steps/∀.raw/∀` | The raw radius covers the response corrected by the new angle. | [F4](#check-f4) | NR |
| [F22](#f22) | `CoreCells.shrink.phase` | The terminal angle is strictly below 4.57 × 10⁻⁸. | [F4](#check-f4) | thin >1.40310e−9 |
| [F23](#f23) | `CoreCells.shrink.shapes/∀` | Every final shape row fits the profile radius at its rank. | [F4](#check-f4) | NR |
| [F24](#f24) | `CoreCells.shrink.cuts/∀` | Every final cut row fits its cut radius. | [F4](#check-f4) | NR |
| [F25](#f25) | `CoreCells.shrink.fifth` | The fifth cut has radius strictly below 36 × 10⁻⁶. | [F4](#check-f4) | >4.61498e−6 |
| [F26](#f26) | `CoreCells.shrink.entry` | The sixth entry radius is at most 99 × 10⁻⁶. | [F4](#check-f4) | >3.22979e−6 |
| [F27](#f27) | `CoreCells.secant.tests/∀/∀` | All paired secant rows satisfy the scaled budgets at every admissible size. | [F4](#check-f4) | NR |
| [F28](#f28) | `CoreCells.secant.prices.phase` | The secant inverse phase price fits the output angle. | [F4](#check-f4) | group relative >5.74702e−6 |
| [F29](#f29) | `CoreCells.secant.prices.cut/∀` | Each secant cut radius fits the appropriate output row on both sides. | [F4](#check-f4) | group relative >5.74702e−6 |
| [F30](#f30) | `CoreCells.secant.prices.profile/∀` | The secant profile charge plus the ordinary price fits each diagonal budget. | [F4](#check-f4) | group relative >5.74702e−6 |

## G Lateral

The single and adjacent tests have no free table to fit. Every supported
packet pair must meet the simultaneous bounds for its selected axis,
with the same spacing, crossing and segment parameters. The interval
checks price these ranges. A proof that their envelopes cover every
packet admitted by [Support](../lean/AnchorPriceTests.lean) is outstanding.

| ID | Field path | Mathematical statement | Check | Smallest documented margin |
|---|---|---|---|---|
| [G01](#g01) | `LateralCells.rows.one/∀` | All seven sums of 576 single-band charges fit their ceilings after adding 10⁻⁸. | [G1](#check-g1) | >7.12622e−5 |
| [G02](#g02) | `LateralCells.rows.two.floor/∀` | Every supported adjacent weight lies in [0.64, 1.15]. | [G2](#check-g2) | test >0.01160392 |
| [G03](#g03) | `LateralCells.rows.two.tests/∀.l.weight` | The base packet has weight between 0.65 and 1.01. | [G2](#check-g2) | test >0.00588325 |
| [G04](#g04) | `LateralCells.rows.two.tests/∀.l.omega` | The base packet has offset between −0.004 and 0.44. | [G2](#check-g2) | test >0.0014300849 |
| [G05](#g05) | `LateralCells.rows.two.tests/∀.l.slope` | The base packet has slope between −0.01 and 0.46. | [G2](#check-g2) | test >0.00714106 |
| [G06](#g06) | `LateralCells.rows.two.tests/∀.r` | For each of the three axes the same packet pair meets all derivative and ratio limits. | [G2](#check-g2) | test >0.00196925 |

## H Value

Fix `r : Frozen.Fees 6`, `M : Frozen.Gram 13`, `t : Frozen.Fees 7` and
`N : Frozen.Gram 15` across all layouts. A column array may depend on
the layout, but must satisfy every site and Gram entry together. Each
reserve test needs a single weight certificate. The three zero-reserve
coordinate tests can choose **different** weights for the same M.
The profile test chooses its weights before the rank varies. The seventh
exclusion is a uniform disjunction. The two restricted reference comparisons
and the continuation must use the declared profiles, with their actual
cutoffs. The matrix numbers alone do not give the fee and column proofs.

| ID | Field path | Mathematical statement | Check | Smallest documented margin |
|---|---|---|---|---|
| [H01](#h01) | `ValueCells.first.reference` | The restricted 13-band energy exceeds its reference floor. | [H0](#check-h0) | thin >8.77879e−30 |
| [H02](#h02) | `ValueCells.first.price/∀.width/∀` | Every permitted action has absolute value at most 46. | [H13](#check-h13) | NR |
| [H03](#h03) | `ValueCells.first.price/∀.gradient/∀` | All gradient caps are nonnegative for all valid layouts. | [H13](#check-h13) | thin cap >1.29776e−15 |
| [H04](#h04) | `ValueCells.first.price/∀.quadratic/∀` | The frozen score dominates the squared deviation from the reference profile. | [H13](#check-h13) | NR |
| [H05](#h05) | `ValueCells.first.price/∀.charge/∀` | Each gradient cap times the square root of its interval mass fits its debit. | [H13](#check-h13) | NR |
| [H06](#h06) | `ValueCells.first.price/∀.slopes/∀` | Each cut stiffness is strictly positive. | [H13](#check-h13) | price >3.94570 |
| [H07](#h07) | `ValueCells.first.price/∀.ties/∀` | At every reference cut the absolute fee is at most twice the tie cap. | [H13](#check-h13) | NR |
| [H08](#h08) | `ValueCells.first.price/∀.steep/∀` | Throughout each cut displacement the fee derivative dominates twice the density times stiffness. | [H13](#check-h13) | NR |
| [H09](#h09) | `ValueCells.first.matrix/∀` | For every layout one column array passes all local tests and bounds every Gram entry simultaneously. | [H13](#check-h13) | NR |
| [H10](#h10) | `ValueCells.first.rows` | One positive weight certificate supplies the row reserve and satisfies the strict energy allowance. | [H13](#check-h13) | thin saving >1.52218e−30, reserve >0.00055314451 |
| [H11](#h11) | `ValueCells.coordinates.fifth` | A zero-reserve weighting gives fifth-cut radius below 4.39 × 10⁻⁶. | [HC](#check-hc) | thin radius >1.69537e−9 |
| [H12](#h12) | `ValueCells.coordinates.sixth` | A zero-reserve weighting gives sixth-cut radius below 0.002823. | [HC](#check-hc) | thin radius >8.4360e−7 |
| [H13](#h13) | `ValueCells.coordinates.profile` | One weighting keeps the entire released profile inside (44.57489, 44.60836). | [HC](#check-hc) | radius >4.7679e−6 |
| [H14](#h14) | `ValueCells.excluded.excluded/∀` | Each missed seventh-cut point violates at least one of four padded force or price comparisons. | [H7](#check-h7) | test >1.13708e−6 |
| [H15](#h15) | `ValueCells.second.reference` | The restricted 15-band energy exceeds its reference floor. | [H0](#check-h0) | thin >3.41388e−52 |
| [H16](#h16) | `ValueCells.second.price/∀.width/∀` | Every permitted action has absolute value at most 55. | [H15](#check-h15) | NR |
| [H17](#h17) | `ValueCells.second.price/∀.gradient/∀` | All gradient caps are nonnegative for all valid layouts. | [H15](#check-h15) | thin cap >1.39586e−27 |
| [H18](#h18) | `ValueCells.second.price/∀.quadratic/∀` | The frozen score dominates the squared deviation from the reference profile. | [H15](#check-h15) | NR |
| [H19](#h19) | `ValueCells.second.price/∀.charge/∀` | Each gradient cap times the square root of its interval mass fits its debit. | [H15](#check-h15) | NR |
| [H20](#h20) | `ValueCells.second.price/∀.slopes/∀` | Each cut stiffness is strictly positive. | [H15](#check-h15) | price >3.94570 |
| [H21](#h21) | `ValueCells.second.price/∀.ties/∀` | At every reference cut the absolute fee is at most twice the tie cap. | [H15](#check-h15) | NR |
| [H22](#h22) | `ValueCells.second.price/∀.steep/∀` | Throughout each cut displacement the fee derivative dominates twice the density times stiffness. | [H15](#check-h15) | NR |
| [H23](#h23) | `ValueCells.second.matrix/∀` | For every layout one column array passes all local tests and bounds every Gram entry simultaneously. | [H15](#check-h15) | NR |
| [H24](#h24) | `ValueCells.second.rows` | One positive weight certificate supplies the row reserve and satisfies the strict energy allowance. | [H15](#check-h15) | thin saving >2.15164e−55, reserve >2.76514e−6 |
| [H25](#h25) | `ValueCells.witness.base` | The restricted 15-band witness is at most the reference plus 2 × 10⁻⁵². | [H0](#check-h0) | thin >5.86116e−53 |
| [H26](#h26) | `ValueCells.witness.exterior` | The doubled constant-continuation charge fits the exterior allowance. | [H15](#check-h15) | thin >6.57127e−46 |

## Evidence and replay instructions

### Exit and projection witnesses

The exit scripts propose the following offsets from c for the new signal.
Here v is the **lower endpoint of the cell containing the exit cut**,
not the earlier crossing. At a grid boundary either neighboring closed
estimate may be used when it covers the point. The challenger stays fixed
through the two cost terms for the selected input.

| Check | Cell left endpoint v | Offset z − c |
|---|---|---|
| B1 | j/32, j = 176 to 447 | 7.875 + (v − 7)/16 |
| B2 | j/16, j = 202 to 355 | 7.75 + (v − 12)/10 |
| B3 | j/16, j = 286 to 495 | 8.5 + (v − 18)/16 |
| B4 | j/16, j = 372 to 531 | 6.875 + v/12 |
| B5 | j/16, j = 490 to 598 | 6.875 + v/12 |
| D5 | j/16, j = 644 to 676 | 155/16 |

For BP, BS and DP the common
[integer cost comparison](../structure/asymmetric_successor.py) in
`test_box` accepts a replacement only if `credit > cost`. Its strict
branch therefore has at least one price tick of slack after rounding.
The unit is (5 × 64 × 32)² from [switch_spacing.py](../structure/switch_spacing.py).
This bound applies only when a cost comparison is used. Empty
intersections and geometric exclusions use separate conditions.
It gives no uniform distance to the open faces of the projection.

### Recomputing the sheet margins

D9, E11 and EM use the signed coefficients in
[anchor-tail](../local/calibration-anchor-tail.json),
[eleven-refined](../local/calibration-eleven-refined.json) and
[jump-six](../local/calibration-jump-six.json), respectively.
For exact rational bounds divide each coefficient by its stored unit.
For a Chebyshev series p in the phase variable, let N(p) be the sum
of the absolute coefficients. Enclose p by its constant coefficient
plus or minus the sum of the remaining absolute coefficients. The
normalized phase has absolute value at most one on each zone.

* Subtract consecutive nominal cut series before enclosing their
  difference [L,H]. Include the constant endpoints. For mode coefficient
  series pⱼ of a tile use K = ∑ⱼ≥₂ j² N(pⱼ). The derivative on that
  tile lies between 2(inf p₁ − K)/H and 2(N(p₁) + K)/L since
  the Chebyshev derivative has absolute value at most j² on [−1,1].
  The width is at most 2∑ⱼ≥₁ N(pⱼ). Minimize the distance to the two
  derivative limits and to 0.412 across the tiles. This is the
  coefficient test in [calibration.py](../local/calibration.py) and
  [eleven_bands.py](../local/eleven_bands.py).
* Actual lengths in D9 use the `RankBox` and `Moving` guards. For E11
  enlarge the first four anchor-tail cut ranges by the corresponding
  `earlyWeights.limit` and append the fixed zone's two outer bounds.
  For EM enlarge the first five eleven-refined ranges using
  `fixedWeights.limit` and append the moving end range. Reflect, then
  subtract consecutive endpoints in the unfavorable direction.
* For each pair follow [handoffs.py](../review/handoffs.py) at 192 bits.
  Subtract the upper ratio change from the rational cap. Enlarge each
  printed debit, left, right and variance enclosure by 10⁻⁸ before
  comparison with [the rate boxes](../lean/AnchorCalEdge.lean). Minimize
  over pairs and both ends of each signed mean range. Variance margins
  compare with the **squares** of the deviation limits. For residuals
  subtract the largest absolute upper bound and 10⁻²⁰ from E.
  The shifted box row still needs the joint mass and gap comparison.
* In M, `payments` compares the mean centers with the two intercept
  allowances after 10⁻¹⁹ padding. For the endpoint intercepts subtract
  `lip × offset + risk error + drag` from 2 × 10⁻⁸. The associated
  slope margins exceed 0.00821773 and 0.00436297 for the endpoints,
  and 0.00949166 and 0.00076063 for the means. Intercepts give the
  smaller numbers recorded in the tables.

#### Check A0

**R18, I** · [local/sixth_price.py](../local/sixth_price.py) · feasible, [review/value_audit.py](../review/value_audit.py) · cost, M · check_cells

Arb 240 for the split calculation and 300 for the independent total.
Use the 13-band JSON with constant extensions. R line 670 gives the
movement cost and total. For displacement multiply the movement cost
by 25. For the posterior term subtract its lower endpoint from the
total upper endpoint. The profile and normalization must agree in both.

#### Check A1

**R2** · [structure/center_chain.py](../structure/center_chain.py) · source, minorants, binary_prices, forward, join, cut_bounds, analytic_checks

Arb 160 with integer tables. R lines 25–71 give 29 tariff rows, retained
mass 536855238/2²⁹, baseline 2682622672731/2⁴³ and 973,943 active cells.
For each triple in the log use consecutive heights divided by 1,000,
price divided by 10⁶ and radius equal to reach/128 − 1/32. The baseline
subtracts 1/(100·32²) and 1/(100·64²). The earliest closure is
0.1757086865824249 against 0.166923. Both orientations report lower
and upper differences 3584057600000 and 12621964800000 in units of
1/1024000000000000. The upper test uses 3.75 centrally and 3.85
elsewhere. The 3.85 all-cell comparison also needs monotonicity.
Many recurrence minima are absent from the log.

#### Check A2

**R1** · [local/fixed_branches.py](../local/fixed_branches.py) · binary_cost

Arb 144. The convex lower bound on the tie cost is
0.366727889979533222368 ± 2.16 × 10⁻²³. The domain and the half-spacing
substitution must agree with the long-gap inequality.

#### Check A3

**R2** · [structure/incident_centers.py](../structure/incident_centers.py) · contact, derivative

Arb 160 in the center-chain invocation, with integer binary prices.
The two derivative subdivisions take 32 and 22 accepted cells. The
third bound uses the printed binary excess. The reported scalar gaps
do not check every denominator and tail inequality as Lean expressions.

#### Check A4

**R3, L** · [local/middle_curvature.py](../local/middle_curvature.py) · check_sides, side_box

Arb 144. The 5.125 side test uses 89 leaves and 72,960 integration
cells. Its per-crossing-density lower bound is a proxy for the full
witness conjunction. The three endpoint limits follow directly from
the linear hypotheses.

#### Check B1

**R2** · [structure/incident_centers.py](../structure/incident_centers.py) · force_exit

Arb 160. R line 72. The strict gain is measured in the script’s tail normalization. Recovering the Lean exit needs the positive mass factor, the proposed label and the pointwise pooled or divided envelope for the whole parameter box.

#### Check B2

**R5** · [structure/asymmetric_successor.py](../structure/asymmetric_successor.py) · outer_exit

Arb 144. R line 123. The strict gain is measured in the script’s tail normalization. Recovering the Lean exit needs the positive mass factor, the proposed label and the pointwise pooled or divided envelope for the whole parameter box.

#### Check B3

**R5** · [structure/asymmetric_successor.py](../structure/asymmetric_successor.py) · last_exit

Arb 144. R line 149. The strict gain is measured in the script’s tail normalization. Recovering the Lean exit needs the positive mass factor, the proposed label and the pointwise pooled or divided envelope for the whole parameter box.

#### Check B4

**R6** · [structure/fourth_exterior.py](../structure/fourth_exterior.py) · force_crossing (early)

Arb 144. R line 185. The strict gain is measured in the script’s tail normalization. Recovering the Lean exit needs the positive mass factor, the proposed label and the pointwise pooled or divided envelope for the whole parameter box.

#### Check B5

**R6** · [structure/fourth_exterior.py](../structure/fourth_exterior.py) · force_crossing (late)

Arb 144. R line 204. The strict gain is measured in the script’s tail normalization. Recovering the Lean exit needs the positive mass factor, the proposed label and the pointwise pooled or divided envelope for the whole parameter box.

#### Check D5

**R14** · [structure/fifth_exterior.py](../structure/fifth_exterior.py) · force_sixth

Arb 144. R line 514. The strict gain is measured in the script’s tail normalization. Recovering the Lean exit needs the positive mass factor, the proposed label and the pointwise pooled or divided envelope for the whole parameter box.

#### Check BP

**R5** · [structure/asymmetric_successor.py](../structure/asymmetric_successor.py) · project

Arb 144 with integer boxes. Each excluded region records the
number of boxes and strict exclusions. The counts give no minimum
distance to an open face. Preserve predecessor constraints and cover
both branches at the shared boundary 23.

#### Check BS

**R6** · [structure/fourth_exterior.py](../structure/fourth_exterior.py) · project calls

Arb 144 and integer boxes. The sharpening run imposes additional
predecessor and crossing ranges. Counts alone give no strict minimum.

#### Check DP

**R14, M** · [structure/fifth_exterior.py](../structure/fifth_exterior.py) · fifth_jump

Arb 144 and integer boxes. Five exclusions cover the fifth
projection. The same proposition occurs in D and E. R lines 508–512
give counts. No minimum slack is printed.

#### Check BR2

**R5** · [structure/asymmetric_successor.py](../structure/asymmetric_successor.py) · mixed_contact

Arb 144 with integer binary bounds. The short test uses three
multiplier pairs, 100 cells and an omitted tail below 10⁻⁹.
For 15/8 to 21/8 the binary grid gives 372883/13107200.
This level is outside the four-case rank replay.

#### Check BR3

**I** · [review/rank_caps.py](../review/rank_caps.py) · posterior, derivative, risk (W)

Proposals from [local/third_switch.py](../local/third_switch.py). Arb 192 and integer lower sums check 68,441 posterior signs with slack >0.00042577, derivative excess >0.04772376 and risk excess 261097/4194304. Posterior slack is separate from the displacement margins. The remaining unrestricted ray must be covered as well.

#### Check BRE

**I** · [review/rank_caps.py](../review/rank_caps.py) · posterior, derivative, risk (early Y)

Proposals from [local/third_switch.py](../local/third_switch.py). Arb 192 and integer lower sums check 68,441 posterior signs with slack >0.00045683, derivative excess >0.19504646 and risk excess 102785/4194304 and 5313/262144. Posterior slack is separate from the displacement margins. The remaining unrestricted ray must be covered as well.

#### Check BRL

**I** · [review/rank_caps.py](../review/rank_caps.py) · posterior, derivative, risk (late Y)

Proposals from [local/third_switch.py](../local/third_switch.py). Arb 192 and integer lower sums check 68,441 posterior signs with slack >0.00047569, derivative excess >0.24164189 and risk excess 713449/4194304 and 190417/4194304. Posterior slack is separate from the displacement margins. The remaining unrestricted ray must be covered as well.

#### Check DR

**I** · [review/rank_caps.py](../review/rank_caps.py) · posterior, derivative, risk (H)

Proposals from [local/third_switch.py](../local/third_switch.py). Arb 192 and integer lower sums check 68,441 posterior signs with slack >0.00048123, derivative excess >0.38467188 and risk excess 570953/2097152 and 441519/2097152. Posterior slack is separate from the displacement margins. The remaining unrestricted ray must be covered as well.

#### Check C1

**R9–11, M** · [local/shape_prices.py](../local/shape_prices.py), [review/rank_paths.py](../review/rank_paths.py), [review/direct_supports.py](../review/direct_supports.py), [review/check_anchor.py](../review/check_anchor.py) · check_cells

Arb 128, 136 and 128/176 respectively, plus integer witnesses.
M compares 1,025 ranks, five ratio grades, all 143,279 signed trial
rows and the knot hash. R11 independently samples seven supports.
Agreement of encodings does not establish every continuous rate box.

#### Check C2

**R9–11, I** · [local/shape_prices.py](../local/shape_prices.py), [review/stage_c.py](../review/stage_c.py) · capture and supports, [review/path_audit.py](../review/path_audit.py)

Arb 128 for prices, 128/160 for capture and support checks and
176 for the path audit, with integer transition arithmetic. Use the
[second path audit](../review/path-audit-09b.txt) and
[support checks](../review/supports-09b.txt). Preserve the common
rounded arrays, sign convention and 2⁴⁵ units. The rank interpolation
debit, continuum support and all ledger inequalities require a translation
of the finite computation.

#### Check C4

**R9, I, M** · [review/path_audit.py](../review/path_audit.py), [review/check_anchor.py](../review/check_anchor.py) · check_cells, [lean/AnchorSearch.lean](../lean/AnchorSearch.lean)

The six integer minima are 5873029586453, 5873061198176,
5872989834581, 5873020074000, 5873056384873 and 5873056551183.
The ceiling is 5873056668346. Pass 2 clears it by 4,529,830 integer
units. Signed row counts are 6, 0, 7, 7, 9, 9. M compares the admitted
extrema. R9 and the independent path audit supply the searches.

#### Check CM

**R36** · [review/mixture_score.py](../review/mixture_score.py) · ray

Arb 128. The 45,600 panels give a scaled lower bound after tails.
[The change of variables](../review/MIXTURE_SCORE.md) must preserve
positivity for the unscaled Lean integral. The printed minimum uses the scaled units.

#### Check CK

**R7–8, R35** · [local/binary_contraction.py](../local/binary_contraction.py), [local/neighbor_curvature.py](../local/neighbor_curvature.py) · same_group, [review/kernel_moments.py](../review/kernel_moments.py)

Arb 144 and 160. The worst prefix is −0.154343755056 ± 3.12 × 10⁻¹³.
The least adjacent-gap test is at 41/8 and ratio 50. The common D
rows have the same propositions as the two C kernel rows. The auxiliary
moment and support premises are part of the existential statement.

#### Check DK

**R18, R35** · [local/sixth_price.py](../local/sixth_price.py) · setup, [review/kernel_moments.py](../review/kernel_moments.py)

Arb 144 and 160. Outer width 0.412, gap 7 and ratio 15,000.
The prefix is −0.119410767166 ± 3.35 × 10⁻¹³. The adjacent-gap
comparison is a component of the cross test.

#### Check D9

**R12, M, L** · [local/terminal_price.py](../local/terminal_price.py), [local/calibration.py](../local/calibration.py), [review/calibrated_inputs.py](../review/calibrated_inputs.py) · payments, matrices, corners_and_triples

The anchor-tail sheet uses nine tiles, moving ends, residual 2 × 10⁻¹².
The calibration code uses Arb 144 with an internal 136-bit stage.
M checks payments and matrix comparisons at 192 bits. Its 256 phase
cells have strict diagonal slack >0.00301518 and maximum reported ratio
<0.261115. The price margin in the table applies to the floor only.
The [board definitions](../lean/AnchorCalFrame.lean) and
[checks](../lean/AnchorCalChecks.lean) fix the endpoints. Exact endpoint
identities are algebraic. The full rate boxes, tangent and comparison
for one common coordinate system require a separate argument.

#### Check E11

**R17, M, L** · [local/eleven_bands.py](../local/eleven_bands.py), [local/calibration.py](../local/calibration.py), [review/calibrated_inputs.py](../review/calibrated_inputs.py) · payments, matrices, corners_and_triples

The eleven-refined sheet uses eleven tiles, fixed ends ±39.125, residual 2 × 10⁻¹².
The calibration code uses Arb 144 with an internal 136-bit stage.
M checks payments and matrix comparisons at 192 bits. Its 256 phase
cells have strict diagonal slack >0.02333818 and maximum reported ratio
<0.320872. The price margin in the table applies to the floor only.
The [board definitions](../lean/AnchorCalFrame.lean) and
[checks](../lean/AnchorCalChecks.lean) fix the endpoints. Exact endpoint
identities are algebraic. The full rate boxes, tangent and comparison
for one common coordinate system require a separate argument.

#### Check EM

**R18, M, L** · [local/sixth_price.py](../local/sixth_price.py), [local/calibration.py](../local/calibration.py), [review/calibrated_inputs.py](../review/calibrated_inputs.py) · payments, matrices, corners_and_triples

The jump-six sheet uses eleven tiles, moving ends, residual 3 × 10⁻¹⁴.
The calibration code uses Arb 144 with an internal 136-bit stage.
M checks payments and matrix comparisons at 192 bits. Its 256 phase
cells have strict diagonal slack >0.02377426 and maximum reported ratio
<0.049624. The price margin in the table applies to the floor only.
The [board definitions](../lean/AnchorCalFrame.lean) and
[checks](../lean/AnchorCalChecks.lean) fix the endpoints. Exact endpoint
identities are algebraic. The full rate boxes, tangent and comparison
for one common coordinate system require a separate argument.

#### Check DT

**R12–13, M** · [local/terminal_price.py](../local/terminal_price.py), [local/terminal_tube.py](../local/terminal_tube.py), [review/calibrated_inputs.py](../review/calibrated_inputs.py) · terminal_grid

The 144-bit grid rebuild prices 289 × 205 entries and 5,568 cells
plus the singleton at 32.5. Live ticks run from 4091 to 4995. Its
minimum objective is compared to 7.52048126659 × 10⁻¹¹. The knot
endpoints and the zero-slope price give equality in their nonstrict
tests. The threshold is smallest at 43/8 and the largest knot 24576.
The global table and all interpolating pairs have to agree.

#### Check EI

**R15–16** · [local/tail_insertion.py](../local/tail_insertion.py) · endpoint_derivative, curvature, pair_floor, [local/tail_chain.py](../local/tail_chain.py) · decay

Arb 144. Subtract 0.252 from the launch bound. Curvature is
normalized by the crossing density and the distance at 2. For the pair
factors compare (1−exp(−4.8))(1−6exp(−4.8)) with 0.94 and
(1−exp(−10.8))(1−3exp(−10.8)) with 0.99991. The solo coefficient uses
0.94²(1+erf(1/√2))/4 against 0.37. The factor comparisons alone
do not produce the universally valid multipliers or the integral bound.

#### Check EH

**R15, M** · [review/calibrated_inputs.py](../review/calibrated_inputs.py) · hull, concentration

Arb 192 with rational slopes, knots and integer heights at scale
10³⁰. M checks 4,097 node allocations per hull and two arrays of 2,048
bins. Subtract the recorded costs from 0.08·0.173² and 0.035·0.365².
The vectors and allocations must satisfy all conditions of their
respective hull or pass.

#### Check EC

**R15–16, M** · [local/tail_insertion.py](../local/tail_insertion.py), [local/tail_chain.py](../local/tail_chain.py), [review/reciprocal.py](../review/reciprocal.py), [review/calibrated_inputs.py](../review/calibrated_inputs.py) · reciprocal_cover

Arb 144 on the main route and 200 in the independent reciprocal
review. The two curvature comparisons use half-scores. M counts 532
tiles, 47 empty regions, eight at q = 0, 4,351 displacement tests and
12,986 positive coordinate witnesses. A count does not quantify the
trigger slack or establish the cover in Lean.

#### Check ET

**R18, M** · [review/localization_audit.py](../review/localization_audit.py), [review/calibrated_inputs.py](../review/calibrated_inputs.py) · corners_and_triples

Arb 192. Seven profiles and five sums on 3,840 panels cover the
aggregate target 3.7978161976 × 10⁻¹⁸. The part margin is the least
outward difference between each printed triple and the corresponding
entry of PART. It does not measure individual node slack.

#### Check ES

**R18, M** · [local/sixth_price.py](../local/sixth_price.py) · binary_estimates, [review/calibrated_inputs.py](../review/calibrated_inputs.py) · sixth_grid

Arb 144. Binary configurations use 57/8 and 7.08 in opposite
orientations. The shifted price grid uses 51 × 155 short bins,
52,224 cells and live numerators 660477–662428. The printed minimum
takes its floor comparison against 2.35106808171 × 10⁻¹⁶. Other
conditions in a strip certificate can have smaller slack.

#### Check F1

**M** · [review/global_inputs.py](../review/global_inputs.py) · end_prices

Arb 192. M records the smallest dyadic witness slack over 489
cells and a digest of all prices at line 10430. A different v per
index is permissible.

#### Check F2

**R19, M** · [local/stationary_core.py](../local/stationary_core.py) · frozen, start, [review/global_inputs.py](../review/global_inputs.py) · compare_core

Arb 160. M lines 10459–10469 give six reference residuals and slopes.
The largest printed residual is 5.1460 × 10⁻¹⁵ ± 5.45 × 10⁻²⁰.
The slope margin compares the smallest enclosure to 1.1. At equal
arguments the absolute secant inequality itself can be tight. The
direct prices are rounded in print.

#### Check F3

**R19, M** · [local/response_inverse.py](../local/response_inverse.py), [review/global_inputs.py](../review/global_inputs.py) · MatrixPrices, compare_core

Arb 160 with rational comparisons. M uses 171 active columns per
orientation and reports a midpoint multiplier of 8.28245886873 × 10⁻⁷
± 8.34 × 10⁻¹⁹. This is **not an inverse residual**. The required exact
equations are vector equalities. A proof needs existence of the exact
rows together with bounds on those rows.

#### Check F4

**R19, M** · [local/stationary_core.py](../local/stationary_core.py), [review/global_inputs.py](../review/global_inputs.py) · run_passes, compare_core

Arb 160. On the rounded starting box, observation rate 64 misses
0.88836069177 by 1.17841395 × 10⁻⁷. Rate 96 yields a largest row
0.853844024563848 and spare >0.03451666 with the same target.
The group bound covers 13 matrix tests. The final angle, fifth and entry
margins use pass 12 at rate 96. The rowwise continuum estimates, the
exact inverse and simultaneous propagation still require proof.

#### Check G1

**R23, M** · [local/within_band.py](../local/within_band.py), [review/global_inputs.py](../review/global_inputs.py) · within_prices

Arb 144 and 192. The margin includes the 10⁻⁸ added to each of
the seven sums. M line 10509 prints the maximum bills and least slack.

#### Check G2

**R22, M** · [local/adjacent_price.py](../local/adjacent_price.py), [review/global_inputs.py](../review/global_inputs.py) · adjacent_prices, [review/tail_audit.py](../review/tail_audit.py)

Arb 128 in R22, 144 in the comparison of 13 intervals. Use J at
general u and J0 at the origin. The limiting signed bound is omega
above −0.004. For the axis tests use the crossing, log-spacing and
profile columns in their stated units, including the factor D in
the last column. The limiting axis comparison is omega c below 0.003.

#### Check H0

**I, M** · [review/value_audit.py](../review/value_audit.py) · cost, [review/global_inputs.py](../review/global_inputs.py) · energy

Arb 300 and 192. [The independent totals](../review/value-09b.txt)
use restricted cutoffs 47.55 and 57.55. Subtract the actual decimals in
[AnchorValue](../lean/AnchorValue.lean), including the ±2 × 10⁻⁵²
allowance at size 15. Full-line constant extensions have different
costs. Distinguish the restricted integral from a rounded grid cost.

#### Check H13

**R26, M** · [local/frozen_receiver.py](../local/frozen_receiver.py), [review/global_inputs.py](../review/global_inputs.py) · energy, gram_weights

Arb 192 with rational comparisons, 23,040 observation sites.
The size-13 data and weights digest starts with `e5a995baed91cfb`.
The row comparisons use the minimum reserve and the upper endpoint
of the saving integral or sum. The fee, column and full-layout
inequalities need a common construction. The doubled continuation
uses the M upper endpoint for the final tail, not the difference of
two rounded full costs.

#### Check H15

**R26, M** · [local/frozen_receiver.py](../local/frozen_receiver.py), [review/global_inputs.py](../review/global_inputs.py) · energy, gram_weights

Arb 192 with rational comparisons, 43,776 observation sites.
The size-15 data and weights digest starts with `9c27f807884e60`.
The row comparisons use the minimum reserve and the upper endpoint
of the saving integral or sum. The fee, column and full-layout
inequalities need a common construction. The doubled continuation
uses the M upper endpoint for the final tail, not the difference of
two rounded full costs.

#### Check HC

**M** · [review/global_inputs.py](../review/global_inputs.py) · coordinate_caps

Arb 192. M prints the two normalized radii and the profile limits.
Subtract 4.38830462372462 × 10⁻⁶ and 0.00282215639203819 with their
outward radii from the two caps. Take the smaller gap to 44.57489
and 44.60836 for the profile. These are distances in normalized
coordinates, before multiplication by the stiffness and density.

#### Check H7

**M** · [review/global_inputs.py](../review/global_inputs.py) · seventh, violations

Arb 192 on the 1/512 grid with the outward incoming decimals.
The 13,588 boxes cover 8,388,608 elementary cells. The 6,118 survivors
have hull [4758,4882] × [25269,25361] in grid units, exactly the closed
rectangle in [missed](../lean/AnchorSeventhExclusion.lean). The seven
rejection counts are 0, 19, 4, 163, 144, 169 and 185. The last four are
the force and price disjunctions. The first three use geometry. The
separate mesh in value_audit.py cannot be substituted for this test.

To reproduce the minimum, for each accepted strict test in `violations`
take the lower endpoint of the larger operand minus the upper endpoint
of the smaller, after both paddings. Use the **first** true comparison
in the source order. At 192 bits the four respective minima exceed
1.13708, 2.58127, 6.36841 and 2.96123 in units of 10⁻⁶. The first
minimum is on [4784,4785] × [25334,25335]. This includes rejected
cells inside the hull, so it also bounds the selected tests outside
the hull. The counts and the closed hull agree with M.

## Full guarded propositions

The following are Lean pretty-printer outputs with whitespace normalized.
The data parameters are those of `Witsenhausen.Anchor.global_certificate`.
An outer parameter can be hidden by a binder of the same name. In
particular `s✝` in F denotes the sweep when the local site is named s.
The names and notation are displayed in the inventory's printing context.
Each block represents the complete proposition of one occurrence.

#### A01

`CenterCells.trial.quadratic`

`∫⁻ (x : ℝ), ENNReal.ofReal ((Witsenhausen.Anchor.Trial.fixed x - x) ^ 2) ∂Witsenhausen.Anchor.source ≤ ENNReal.ofReal (25 * 0.134835410349775135695915354)`

#### A02

`CenterCells.trial.moments`

`∫⁻ (y : ℝ), ENNReal.ofReal (Witsenhausen.Anchor.Trial.moment 2 y - Witsenhausen.Anchor.Trial.moment 1 y ^ 2 / Witsenhausen.Anchor.Trial.moment 0 y) ≤ ENNReal.ofReal 32086899745765511986717410e-27`

#### A03

`CenterCells.table.mesh.hats/∀`

`∀ j ∈ Witsenhausen.Anchor.Mesh.sites, Witsenhausen.Anchor.Mesh.weight D.w j ≤ ∫ (u : ℝ), Witsenhausen.Anchor.Mesh.hat j u ∂Witsenhausen.Anchor.source`

#### A04

`CenterCells.table.mesh.mass`

`∑ j ∈ Witsenhausen.Anchor.Mesh.sites, Witsenhausen.Anchor.Mesh.weight D.w j ≤ 1`

#### A05

`CenterCells.table.mesh.base`

`Witsenhausen.Anchor.baseline ≤ 0.305 * ∑ j ∈ Witsenhausen.Anchor.Mesh.sites, Witsenhausen.Anchor.Mesh.weight D.w j - Witsenhausen.Anchor.Mesh.centerDebit - Witsenhausen.Anchor.Mesh.sourceDebit`

#### A06

`CenterCells.table.rows/∀.lo`

`∀ (j : Fin 29), 0 ≤ (D.row j).lo`

#### A07

`CenterCells.table.rows/∀.hi`

`∀ (j : Fin 29), (D.row j).hi ≤ 0.305`

#### A08

`CenterCells.table.rows/∀.lt`

`∀ (j : Fin 29), (D.row j).lo < (D.row j).hi`

#### A09

`CenterCells.table.rows/∀.positive`

`∀ (j : Fin 29), 0 < (D.row j).q`

#### A10

`CenterCells.table.rows/∀.cap`

`∀ (j : Fin 29), (D.row j).q ≤ 4e-2`

#### A11

`CenterCells.table.rows/∀.range`

`∀ (j : Fin 29), (D.row j).reach ∈ Set.Icc (3 + 1 / 32) 6`

#### A12

`CenterCells.table.rows/∀.start`

`∀ (j : Fin 29), 0.305 ≤ (D.row j).lo + (D.row j).q * (D.row j).radius ^ 2`

#### A13

`CenterCells.table.rows/∀.slope`

`∀ (j : Fin 29), (4e-2 - (D.row j).q) * 2.1 ≤ 2 * (D.row j).q * (D.row j).radius`

#### A14

`CenterCells.table.rows/∀.minorant/∀`

`∀ (j : Fin 29), ∀ h ∈ Set.Icc (D.row j).lo (D.row j).hi, ∀ d ∈ Set.Icc 0 (D.row j).reach, ∀ (y : ℝ), 0 ≤ y → (D.row j).near h y - (y - d) ^ 2 / 25 ≤ 0 ∨ (∃ (k : ℝ), 1 < k ∧ k * d ≤ Real.pi ∧ (D.row j).near h y - (y - d) ^ 2 / 25 ≤ Witsenhausen.Anchor.crest k + (h - Witsenhausen.Anchor.crest k) * Real.cos (k * d)) ∨ ∃ (w : ℝ), 0 ≤ w ∧ (D.row j).near h y - (y - d) ^ 2 / 25 + w * h ≤ min (Witsenhausen.Anchor.cross d 1 w) (Witsenhausen.Anchor.cross d w 1)`

#### A15

`CenterCells.table.rows/∀.strong/∀`

`∀ (j : Fin 29), ∀ h ∈ Set.Icc (D.row j).lo (D.row j).hi, ∀ d ∈ Set.Icc 0 0.56, ∀ (y : ℝ), 0 ≤ y → h + (D.row j).branch * y ^ 2 - (y - d) ^ 2 / 25 ≤ 0 ∨ (∃ (k : ℝ), 1 < k ∧ k * d ≤ Real.pi ∧ h + (D.row j).branch * y ^ 2 - (y - d) ^ 2 / 25 ≤ Witsenhausen.Anchor.crest k + (h - Witsenhausen.Anchor.crest k) * Real.cos (k * d)) ∨ ∃ (w : ℝ), 0 ≤ w ∧ h + (D.row j).branch * y ^ 2 - (y - d) ^ 2 / 25 + w * h ≤ min (Witsenhausen.Anchor.cross d 1 w) (Witsenhausen.Anchor.cross d w 1)`

#### A16

`CenterCells.table.rows/∀.branch_pos`

`∀ (j : Fin 29), 0 < (D.row j).branch`

#### A17

`CenterCells.table.cover/∀`

`∀ h ∈ Set.Icc 0 0.305, ∃ (j : Fin 29), h ∈ Set.Icc (D.row j).lo (D.row j).hi`

#### A18

`CenterCells.table.binary/∀`

`∀ (i j : Witsenhausen.Anchor.CGrid.Cell), i.follows j → ∀ (p q : Witsenhausen.Anchor.CGrid.Tag), ∀ d ∈ Set.Icc (j.left - i.right) (j.right - i.left), ∃ (K : ℝ) (l : ℝ), 0 ≤ K ∧ ∀ (x y : Witsenhausen.Anchor.Corner), D.Q i j p q x y + K * (1 / 32) ^ 2 / 4 ≤ Witsenhausen.Anchor.cross d (D.p i p) (D.p j q) + l * (j.pos y - i.pos x - d) + K / 2 * (j.pos y - i.pos x - d) ^ 2`

#### A19

`CenterCells.table.start/∀`

`∀ (i : Witsenhausen.Anchor.CGrid.Cell) (p : Witsenhausen.Anchor.CGrid.Tag) (x : Witsenhausen.Anchor.Corner), D.L i p x ≤ D.inRay i x - D.p i p * D.h i x`

#### A20

`CenterCells.table.finish/∀`

`∀ (i : Witsenhausen.Anchor.CGrid.Cell) (p : Witsenhausen.Anchor.CGrid.Tag) (x : Witsenhausen.Anchor.Corner), D.R i p x ≤ D.outRay i x - D.p i p * D.h i x`

#### A21

`CenterCells.table.stepL/∀`

`∀ (i j : Witsenhausen.Anchor.CGrid.Cell), i.follows j → ∀ (q : Witsenhausen.Anchor.CGrid.Tag), ∃ (p : Witsenhausen.Anchor.CGrid.Tag), ∀ (x y : Witsenhausen.Anchor.Corner), D.L j q y ≤ D.L i p x + D.link i j x y + D.Q i j p q x y - D.p j q * D.h j y`

#### A22

`CenterCells.table.stepR/∀`

`∀ (i j : Witsenhausen.Anchor.CGrid.Cell), i.follows j → ∀ (p : Witsenhausen.Anchor.CGrid.Tag), ∃ (q : Witsenhausen.Anchor.CGrid.Tag), ∀ (y x : Witsenhausen.Anchor.Corner), D.R i p x ≤ D.R j q y + D.link i j x y + D.Q i j p q x y - D.p i p * D.h i x`

#### A23

`CenterCells.table.endL/∀`

`∀ (i : Witsenhausen.Anchor.CGrid.Cell), i.left < 2.5 → ∃ (p : Witsenhausen.Anchor.CGrid.Tag), ∀ (x : Witsenhausen.Anchor.Corner), 0.166923 - Witsenhausen.Anchor.baseline ≤ D.L i p x + D.outRay i x`

#### A24

`CenterCells.table.endR/∀`

`∀ (i : Witsenhausen.Anchor.CGrid.Cell), -2.5 < i.right → ∃ (p : Witsenhausen.Anchor.CGrid.Tag), ∀ (x : Witsenhausen.Anchor.Corner), 0.166923 - Witsenhausen.Anchor.baseline ≤ D.R i p x + D.inRay i x`

#### A25

`CenterCells.table.pair/∀.least`

`∀ (i j : Witsenhausen.Anchor.CGrid.Cell), i.follows j → i.left < 2.5 → -2.5 < j.right → Witsenhausen.Anchor.CGrid.Passes D i j → 187 / 32 ≤ j.left - i.right`

#### A26

`CenterCells.table.pair/∀.most`

`∀ (i j : Witsenhausen.Anchor.CGrid.Cell), i.follows j → i.left < 2.5 → -2.5 < j.right → Witsenhausen.Anchor.CGrid.Passes D i j → j.right - i.left ≤ 239 / 32`

#### A27

`CenterCells.table.pair/∀.small`

`∀ (i j : Witsenhausen.Anchor.CGrid.Cell), i.follows j → i.left < 2.5 → -2.5 < j.right → Witsenhausen.Anchor.CGrid.Passes D i j → max (D.row i.j).hi (D.row j.j).hi ≤ 0.14`

#### A28

`CenterCells.table.pair/∀.nearest`

`∀ (i j : Witsenhausen.Anchor.CGrid.Cell), i.follows j → i.left < 2.5 → -2.5 < j.right → Witsenhausen.Anchor.CGrid.Passes D i j → max (D.row i.j).hi (D.row j.j).hi + (j.right - i.left) ^ 2 / 100 < 0.59`

#### A29

`CenterCells.table.pair/∀.left.thin/∀`

`∀ (i j : Witsenhausen.Anchor.CGrid.Cell), i.follows j → i.left < 2.5 → -2.5 < j.right → Witsenhausen.Anchor.CGrid.Passes D i j → -5 ≤ i.left → (D.row i.j).hi ≤ 8e-2`

#### A30

`CenterCells.table.pair/∀.left.lower`

`∀ (i j : Witsenhausen.Anchor.CGrid.Cell), i.follows j → i.left < 2.5 → -2.5 < j.right → Witsenhausen.Anchor.CGrid.Passes D i j → (D.row i.j).hi + 2.7 ^ 2 / 25 < (D.row j.j).lo + (D.row j.j).branch * (j.left - i.right - 2.7) ^ 2`

#### A31

`CenterCells.table.pair/∀.left.upper`

`∀ (i j : Witsenhausen.Anchor.CGrid.Cell), i.follows j → i.left < 2.5 → -2.5 < j.right → Witsenhausen.Anchor.CGrid.Passes D i j → (D.row j.j).hi + (j.right - i.left - 3.85) ^ 2 / 25 < (D.row i.j).lo + (D.row i.j).branch * 3.85 ^ 2`

#### A32

`CenterCells.table.pair/∀.left.inner/∀`

`∀ (i j : Witsenhausen.Anchor.CGrid.Cell), i.follows j → i.left < 2.5 → -2.5 < j.right → Witsenhausen.Anchor.CGrid.Passes D i j → -2.5 ≤ i.left → i.left < 1.25 → (D.row j.j).hi + (j.right - i.left - 3.75) ^ 2 / 25 < (D.row i.j).lo + (D.row i.j).branch * 3.75 ^ 2`

#### A33

`CenterCells.table.pair/∀.right.thin/∀`

`∀ (i j : Witsenhausen.Anchor.CGrid.Cell), i.follows j → i.left < 2.5 → -2.5 < j.right → Witsenhausen.Anchor.CGrid.Passes D i j → -5 ≤ -j.right → (D.row j.j).hi ≤ 8e-2`

#### A34

`CenterCells.table.pair/∀.right.lower`

`∀ (i j : Witsenhausen.Anchor.CGrid.Cell), i.follows j → i.left < 2.5 → -2.5 < j.right → Witsenhausen.Anchor.CGrid.Passes D i j → (D.row j.j).hi + 2.7 ^ 2 / 25 < (D.row i.j).lo + (D.row i.j).branch * (j.left - i.right - 2.7) ^ 2`

#### A35

`CenterCells.table.pair/∀.right.upper`

`∀ (i j : Witsenhausen.Anchor.CGrid.Cell), i.follows j → i.left < 2.5 → -2.5 < j.right → Witsenhausen.Anchor.CGrid.Passes D i j → (D.row i.j).hi + (j.right - i.left - 3.85) ^ 2 / 25 < (D.row j.j).lo + (D.row j.j).branch * 3.85 ^ 2`

#### A36

`CenterCells.table.pair/∀.right.inner/∀`

`∀ (i j : Witsenhausen.Anchor.CGrid.Cell), i.follows j → i.left < 2.5 → -2.5 < j.right → Witsenhausen.Anchor.CGrid.Passes D i j → -2.5 ≤ -j.right → -j.right < 1.25 → (D.row i.j).hi + (j.right - i.left - 3.75) ^ 2 / 25 < (D.row j.j).lo + (D.row j.j).branch * 3.75 ^ 2`

#### A37

`CenterCells.floor.long/∀`

`∀ (d : ℝ), 1.98 ≤ d → 0.36672788 < d ^ 2 / 100 + Witsenhausen.Anchor.cross d 1 1 / 2`

#### A38

`CenterCells.floor.apart/∀`

`∀ (d : ℝ), 11 / 8 ≤ d → d ≤ 61 / 16 → 2 * 0.305 < Witsenhausen.Anchor.cross d 1 1`

#### A39

`CenterCells.pairs.away/∀`

`∀ (d e : ℝ), 11 / 8 ≤ d → 11 / 8 ≤ e → d + e ≤ 239 / 32 → ∃ (w : ℝ) (v : ℝ), 0 ≤ w ∧ 0 ≤ v ∧ 0.59 + 0.14 * (w + v) < Witsenhausen.Anchor.cross d w 1 + Witsenhausen.Anchor.cross e 1 v`

#### A40

`CenterCells.incident.first/∀`

`∀ (d : ℝ), 3 / 8 ≤ d → d ≤ 9 / 16 → ∃ (a : ℝ) (b : ℝ) (M : ℝ), 0 ≤ a ∧ 0 ≤ M ∧ (∀ (z : ℝ), 0 < Witsenhausen.Anchor.dualA d a b z) ∧ ∫⁻ (z : ℝ), ENNReal.ofReal (Witsenhausen.Anchor.dualRatio d a b z) ∂Witsenhausen.Anchor.noise ≤ ENNReal.ofReal M ∧ 8e-2 * (22 * d / 3) < 2 * d - a * 0.145 - M`

#### A41

`CenterCells.incident.second/∀`

`∀ (d : ℝ), 9 / 16 ≤ d → d ≤ 3 / 2 → ∃ (a : ℝ) (b : ℝ) (M : ℝ), 0 ≤ a ∧ 0 ≤ M ∧ (∀ (z : ℝ), 0 < Witsenhausen.Anchor.dualA d a b z) ∧ ∫⁻ (z : ℝ), ENNReal.ofReal (Witsenhausen.Anchor.dualRatio d a b z) ∂Witsenhausen.Anchor.noise ≤ ENNReal.ofReal M ∧ 8e-2 * (37 / 8 - d) < 2 * d - a * 0.145 - M`

#### A42

`CenterCells.incident.next/∀`

`∀ (d : ℝ), 3 / 2 ≤ d → d ≤ 13 / 4 → ∃ (w : ℝ), 0 ≤ w ∧ 0.145 * w + 0.145 + d * (2 * (37 / 8) - d) / 25 < Witsenhausen.Anchor.cross d w 1`

#### A43

`CenterCells.middle.payment/∀.limits.l`

`∀ (l r d e R t a : ℝ), l ≤ 0 → 0 ≤ r → r - l ≤ 1 → 5.125 ≤ d - r → d ≤ 8.625 → 5.125 ≤ e → R ∈ Set.Icc 0 2 → 1.9 ≤ t → t ≤ d → a ∈ Set.Icc l r → Witsenhausen.Anchor.phi (t - d - 0.5) ≤ 9 * Witsenhausen.Anchor.phi (t - a) → -1 ≤ l`

#### A44

`CenterCells.middle.payment/∀.limits.r.l`

`∀ (l r d e R t a : ℝ), l ≤ 0 → 0 ≤ r → r - l ≤ 1 → 5.125 ≤ d - r → d ≤ 8.625 → 5.125 ≤ e → R ∈ Set.Icc 0 2 → 1.9 ≤ t → t ≤ d → a ∈ Set.Icc l r → Witsenhausen.Anchor.phi (t - d - 0.5) ≤ 9 * Witsenhausen.Anchor.phi (t - a) → r ≤ 1`

#### A45

`CenterCells.middle.payment/∀.limits.r.r`

`∀ (l r d e R t a : ℝ), l ≤ 0 → 0 ≤ r → r - l ≤ 1 → 5.125 ≤ d - r → d ≤ 8.625 → 5.125 ≤ e → R ∈ Set.Icc 0 2 → 1.9 ≤ t → t ≤ d → a ∈ Set.Icc l r → Witsenhausen.Anchor.phi (t - d - 0.5) ≤ 9 * Witsenhausen.Anchor.phi (t - a) → 1 < t`

#### A46

`CenterCells.middle.payment/∀.data`

`∀ (l r d e R t a : ℝ), l ≤ 0 → 0 ≤ r → r - l ≤ 1 → 5.125 ≤ d - r → d ≤ 8.625 → 5.125 ≤ e → R ∈ Set.Icc 0 2 → 1.9 ≤ t → t ≤ d → a ∈ Set.Icc l r → Witsenhausen.Anchor.phi (t - d - 0.5) ≤ 9 * Witsenhausen.Anchor.phi (t - a) → ∃ (D : ℝ) (G : ℝ) (V : ℝ) (cut : ℝ), r ≤ D ∧ D ≤ d ∧ 0 < D - a ∧ G ≤ d - r ∧ (r - l) ^ 2 / 4 ≤ V ∧ 0 ≤ cut ∧ 1 < t - cut ∧ 1 + Real.exp (-(cut * (D - a))) ≤ cut * (D - a) ∧ Witsenhausen.Anchor.Cloud.Opposite e l R D t ∧ (∀ (z : ℝ), t ≤ z → 1 ≤ Witsenhausen.Anchor.Cloud.lowerMean a D G (z - t) ∧ 2 * z ≤ (z ^ 2 - 1) * Witsenhausen.Anchor.Cloud.lowerMean a D G (z - t)) ∧ Witsenhausen.Anchor.paid 0 (Witsenhausen.Anchor.Cloud.sideScore t a D G V cut)`

#### B01

`ExteriorCells.first.toFirstProjection.exit/∀`

`∀ (c : ℝ), c + 37 / 8 ∈ Set.Icc 5.5 14 → ∃ (z : ℝ), have i := { cut := c + 37 / 8, first := z, last := z }; Witsenhausen.Anchor.travel (Set.Ioi (c + 37 / 8)) i.send + ∫⁻ (y : ℝ), Witsenhausen.Anchor.surcharge i (Witsenhausen.Anchor.pooled (c + 37 / 8) (c + 9 / 16)) y < Witsenhausen.Anchor.coneCost (c + 37 / 8) (0.88 * (37 / 8) ^ 2 / 25)`

#### B02

`ExteriorCells.first.toFirstProjection.initial/∀`

`∀ (q : Witsenhausen.Anchor.Slice), Witsenhausen.Anchor.FirstRough q → 13 / 4 < q.u - q.c → 37 / 8 < q.u - q.c`

#### B03

`ExteriorCells.first.toFirstProjection.final/∀.l`

`∀ (q : Witsenhausen.Anchor.Slice), Witsenhausen.Anchor.FirstFine q → 37 / 8 < q.u - q.c → q.h < 0.18`

#### B04

`ExteriorCells.first.toFirstProjection.final/∀.r.l`

`∀ (q : Witsenhausen.Anchor.Slice), Witsenhausen.Anchor.FirstFine q → 37 / 8 < q.u - q.c → 85 / 16 < q.u - q.c`

#### B05

`ExteriorCells.first.toFirstProjection.final/∀.r.r.l`

`∀ (q : Witsenhausen.Anchor.Slice), Witsenhausen.Anchor.FirstFine q → 37 / 8 < q.u - q.c → q.u - q.b ∈ Set.Ioo (19 / 8) 4`

#### B06

`ExteriorCells.first.toFirstProjection.final/∀.r.r.r.l`

`∀ (q : Witsenhausen.Anchor.Slice), Witsenhausen.Anchor.FirstFine q → 37 / 8 < q.u - q.c → q.b - q.c < 31 / 8`

#### B07

`ExteriorCells.first.toFirstProjection.final/∀.r.r.r.r`

`∀ (q : Witsenhausen.Anchor.Slice), Witsenhausen.Anchor.FirstFine q → 37 / 8 < q.u - q.c → q.price < 0.66`

#### B08

`ExteriorCells.rank.second.first/∀`

`∀ (a b c d : ℝ), a ∈ Set.Icc Witsenhausen.Anchor.Level.second.minimum Witsenhausen.Anchor.Level.second.maximum → c - a ∈ Set.Ioo Witsenhausen.Anchor.Level.second.offset Witsenhausen.Anchor.Level.second.top → b - c ∈ Set.Ioo 0 Witsenhausen.Anchor.Level.second.length → d ∈ Set.Icc Witsenhausen.Anchor.Level.second.height (15 / 8) → Witsenhausen.Anchor.Level.second.Excludes a b d (b - c) ∨ (∃ (w : ℝ), 0 ≤ w ∧ w * Witsenhausen.Anchor.Level.second.risk + (Witsenhausen.Anchor.Level.second.risk + d * (2 * (b - c) - d) / 25) < Witsenhausen.Anchor.cross d w 1) ∨ Witsenhausen.Anchor.Level.second.risk + d * (2 * (b - c) - d) / 25 < 0`

#### B09

`ExteriorCells.rank.second.last/∀`

`∀ (a b c d : ℝ), a ∈ Set.Icc Witsenhausen.Anchor.Level.second.minimum Witsenhausen.Anchor.Level.second.maximum → c - a ∈ Set.Ioo Witsenhausen.Anchor.Level.second.offset Witsenhausen.Anchor.Level.second.top → b - c ∈ Set.Ioo 2.16 Witsenhausen.Anchor.Level.second.length → 15 / 8 < d → d ≤ 21 / 8 ∨ b - c ≤ 2.16 → Witsenhausen.Anchor.Level.second.Excludes a b d (b - c) ∨ (∃ (w : ℝ), 0 ≤ w ∧ w * Witsenhausen.Anchor.Level.second.risk + (Witsenhausen.Anchor.Level.second.risk + d * (2 * (b - c) - d) / 25) < Witsenhausen.Anchor.cross d w 1) ∨ Witsenhausen.Anchor.Level.second.risk + d * (2 * (b - c) - d) / 25 < 0`

#### B10

`ExteriorCells.rank.third.first/∀`

`∀ (a b c d : ℝ), a ∈ Set.Icc Witsenhausen.Anchor.Level.third.minimum Witsenhausen.Anchor.Level.third.maximum → c - a ∈ Set.Ioo Witsenhausen.Anchor.Level.third.offset Witsenhausen.Anchor.Level.third.top → b - c ∈ Set.Ioo 0 Witsenhausen.Anchor.Level.third.length → d ∈ Set.Icc Witsenhausen.Anchor.Level.third.height (11 / 8) → Witsenhausen.Anchor.Level.third.Excludes a b d (b - c) ∨ (∃ (w : ℝ), 0 ≤ w ∧ w * Witsenhausen.Anchor.Level.third.risk + (Witsenhausen.Anchor.Level.third.risk + d * (2 * (b - c) - d) / 25) < Witsenhausen.Anchor.cross d w 1) ∨ Witsenhausen.Anchor.Level.third.risk + d * (2 * (b - c) - d) / 25 < 0`

#### B11

`ExteriorCells.rank.third.last/∀`

`∀ (a b c d : ℝ), a ∈ Set.Icc Witsenhausen.Anchor.Level.third.minimum Witsenhausen.Anchor.Level.third.maximum → c - a ∈ Set.Ioo Witsenhausen.Anchor.Level.third.offset Witsenhausen.Anchor.Level.third.top → b - c ∈ Set.Ioo 1.915 Witsenhausen.Anchor.Level.third.length → 11 / 8 < d → d ≤ 71 / 16 ∨ b - c ≤ 1.915 → Witsenhausen.Anchor.Level.third.Excludes a b d (b - c) ∨ (∃ (w : ℝ), 0 ≤ w ∧ w * Witsenhausen.Anchor.Level.third.risk + (Witsenhausen.Anchor.Level.third.risk + d * (2 * (b - c) - d) / 25) < Witsenhausen.Anchor.cross d w 1) ∨ Witsenhausen.Anchor.Level.third.risk + d * (2 * (b - c) - d) / 25 < 0`

#### B12

`ExteriorCells.rank.early.first/∀`

`∀ (a b c d : ℝ), a ∈ Set.Icc Witsenhausen.Anchor.Level.early.minimum Witsenhausen.Anchor.Level.early.maximum → c - a ∈ Set.Ioo Witsenhausen.Anchor.Level.early.offset Witsenhausen.Anchor.Level.early.top → b - c ∈ Set.Ioo 0 Witsenhausen.Anchor.Level.early.length → d ∈ Set.Icc Witsenhausen.Anchor.Level.early.height (11 / 8) → Witsenhausen.Anchor.Level.early.Excludes a b d (b - c) ∨ (∃ (w : ℝ), 0 ≤ w ∧ w * Witsenhausen.Anchor.Level.early.risk + (Witsenhausen.Anchor.Level.early.risk + d * (2 * (b - c) - d) / 25) < Witsenhausen.Anchor.cross d w 1) ∨ Witsenhausen.Anchor.Level.early.risk + d * (2 * (b - c) - d) / 25 < 0`

#### B13

`ExteriorCells.rank.early.last/∀`

`∀ (a b c d : ℝ), a ∈ Set.Icc Witsenhausen.Anchor.Level.early.minimum Witsenhausen.Anchor.Level.early.maximum → c - a ∈ Set.Ioo Witsenhausen.Anchor.Level.early.offset Witsenhausen.Anchor.Level.early.top → b - c ∈ Set.Ioo (30 / 16) Witsenhausen.Anchor.Level.early.length → 11 / 8 < d → d ≤ 163 / 32 ∨ b - c ≤ 43 / 16 → Witsenhausen.Anchor.Level.early.Excludes a b d (b - c) ∨ (∃ (w : ℝ), 0 ≤ w ∧ w * Witsenhausen.Anchor.Level.early.risk + (Witsenhausen.Anchor.Level.early.risk + d * (2 * (b - c) - d) / 25) < Witsenhausen.Anchor.cross d w 1) ∨ Witsenhausen.Anchor.Level.early.risk + d * (2 * (b - c) - d) / 25 < 0`

#### B14

`ExteriorCells.rank.late.first/∀`

`∀ (a b c d : ℝ), a ∈ Set.Icc Witsenhausen.Anchor.Level.late.minimum Witsenhausen.Anchor.Level.late.maximum → c - a ∈ Set.Ioo Witsenhausen.Anchor.Level.late.offset Witsenhausen.Anchor.Level.late.top → b - c ∈ Set.Ioo 0 Witsenhausen.Anchor.Level.late.length → d ∈ Set.Icc Witsenhausen.Anchor.Level.late.height (11 / 8) → Witsenhausen.Anchor.Level.late.Excludes a b d (b - c) ∨ (∃ (w : ℝ), 0 ≤ w ∧ w * Witsenhausen.Anchor.Level.late.risk + (Witsenhausen.Anchor.Level.late.risk + d * (2 * (b - c) - d) / 25) < Witsenhausen.Anchor.cross d w 1) ∨ Witsenhausen.Anchor.Level.late.risk + d * (2 * (b - c) - d) / 25 < 0`

#### B15

`ExteriorCells.rank.late.last/∀`

`∀ (a b c d : ℝ), a ∈ Set.Icc Witsenhausen.Anchor.Level.late.minimum Witsenhausen.Anchor.Level.late.maximum → c - a ∈ Set.Ioo Witsenhausen.Anchor.Level.late.offset Witsenhausen.Anchor.Level.late.top → b - c ∈ Set.Ioo (31 / 16) Witsenhausen.Anchor.Level.late.length → 11 / 8 < d → d ≤ 5.75 ∨ b - c ≤ 3 → Witsenhausen.Anchor.Level.late.Excludes a b d (b - c) ∨ (∃ (w : ℝ), 0 ≤ w ∧ w * Witsenhausen.Anchor.Level.late.risk + (Witsenhausen.Anchor.Level.late.risk + d * (2 * (b - c) - d) / 25) < Witsenhausen.Anchor.cross d w 1) ∨ Witsenhausen.Anchor.Level.late.risk + d * (2 * (b - c) - d) / 25 < 0`

#### B16

`ExteriorCells.second.level.r/∀`

`∀ (a c : ℝ), a ∈ Set.Icc Witsenhausen.Anchor.Level.second.minimum Witsenhausen.Anchor.Level.second.maximum → c - a ∈ Set.Ioo Witsenhausen.Anchor.Level.second.offset Witsenhausen.Anchor.Level.second.top → ∃ (z : ℝ), have i := { cut := c + Witsenhausen.Anchor.Level.second.length, first := z, last := z }; Witsenhausen.Anchor.travel (Set.Ioi (c + Witsenhausen.Anchor.Level.second.length)) i.send + ∫⁻ (y : ℝ), Witsenhausen.Anchor.surcharge i (Witsenhausen.Anchor.divided a (c + Witsenhausen.Anchor.Level.second.length) (c - Witsenhausen.Anchor.Level.second.gap) c (c + Witsenhausen.Anchor.Level.second.height)) y < Witsenhausen.Anchor.coneCost (c + Witsenhausen.Anchor.Level.second.length) ((Witsenhausen.Anchor.Level.second.length - Witsenhausen.Anchor.Level.second.height) ^ 2 / 25)`

#### B17

`ExteriorCells.second.projection.initial/∀`

`∀ (q : Witsenhausen.Anchor.Slice), Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.second q none 2.16 (21 / 8) (7 / 8) 0.47 0.42 0 (7 / 8) → 79 / 16 < q.u - q.c`

#### B18

`ExteriorCells.second.projection.final/∀.l.length`

`∀ (q : Witsenhausen.Anchor.Slice), Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.second q none 2.16 (79 / 16) 0.386 (1 / 8) 21e-3 417e-4 (90 / 512) → q.b - q.c ∈ Set.Ioo (41 / 16) 4.25`

#### B19

`ExteriorCells.second.projection.final/∀.l.spacing`

`∀ (q : Witsenhausen.Anchor.Slice), Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.second q none 2.16 (79 / 16) 0.386 (1 / 8) 21e-3 417e-4 (90 / 512) → 5.5 < q.u - q.c`

#### B20

`ExteriorCells.second.projection.final/∀.l.risk`

`∀ (q : Witsenhausen.Anchor.Slice), Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.second q none 2.16 (79 / 16) 0.386 (1 / 8) 21e-3 417e-4 (90 / 512) → q.h < 0.22`

#### B21

`ExteriorCells.second.projection.final/∀.l.price`

`∀ (q : Witsenhausen.Anchor.Slice), Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.second q none 2.16 (79 / 16) 0.386 (1 / 8) 21e-3 417e-4 (90 / 512) → q.price < 0.73`

#### B22

`ExteriorCells.second.projection.final/∀.r`

`∀ (q : Witsenhausen.Anchor.Slice), Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.second q none 2.16 (79 / 16) 0.386 (1 / 8) 21e-3 417e-4 (90 / 512) → q.u - q.b ∈ Set.Ioo 2.5 4.1875`

#### B23

`ExteriorCells.third.level.r/∀`

`∀ (a c : ℝ), a ∈ Set.Icc Witsenhausen.Anchor.Level.third.minimum Witsenhausen.Anchor.Level.third.maximum → c - a ∈ Set.Ioo Witsenhausen.Anchor.Level.third.offset Witsenhausen.Anchor.Level.third.top → ∃ (z : ℝ), have i := { cut := c + Witsenhausen.Anchor.Level.third.length, first := z, last := z }; Witsenhausen.Anchor.travel (Set.Ioi (c + Witsenhausen.Anchor.Level.third.length)) i.send + ∫⁻ (y : ℝ), Witsenhausen.Anchor.surcharge i (Witsenhausen.Anchor.divided a (c + Witsenhausen.Anchor.Level.third.length) (c - Witsenhausen.Anchor.Level.third.gap) c (c + Witsenhausen.Anchor.Level.third.height)) y < Witsenhausen.Anchor.coneCost (c + Witsenhausen.Anchor.Level.third.length) ((Witsenhausen.Anchor.Level.third.length - Witsenhausen.Anchor.Level.third.height) ^ 2 / 25)`

#### B24

`ExteriorCells.third.projection.initial/∀`

`∀ (q : Witsenhausen.Anchor.Slice) (t d : ℝ), Witsenhausen.Anchor.Earlier q.a q.c t d → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.third q (some (t, d)) 1.915 (71 / 16) 0.688 0.32 0.165 0 (353 / 512) → 5.25 < q.u - q.c`

#### B25

`ExteriorCells.third.projection.final/∀.l`

`∀ (q : Witsenhausen.Anchor.Slice) (t d : ℝ), Witsenhausen.Anchor.Earlier q.a q.c t d → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.third q (some (t, d)) 1.915 5.25 0.395 (5 / 64) 107e-4 407e-4 (92 / 512) → q.u - q.b ∈ Set.Ioo 2.625 4.625`

#### B26

`ExteriorCells.third.projection.final/∀.r.l/∀.length`

`∀ (q : Witsenhausen.Anchor.Slice) (t d : ℝ), Witsenhausen.Anchor.Earlier q.a q.c t d → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.third q (some (t, d)) 1.915 5.25 0.395 (5 / 64) 107e-4 407e-4 (92 / 512) → q.b ≤ 23 → q.b - q.c ∈ Set.Ioo 2.6875 4.375`

#### B27

`ExteriorCells.third.projection.final/∀.r.l/∀.spacing`

`∀ (q : Witsenhausen.Anchor.Slice) (t d : ℝ), Witsenhausen.Anchor.Earlier q.a q.c t d → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.third q (some (t, d)) 1.915 5.25 0.395 (5 / 64) 107e-4 407e-4 (92 / 512) → q.b ≤ 23 → 5.75 < q.u - q.c`

#### B28

`ExteriorCells.third.projection.final/∀.r.l/∀.risk`

`∀ (q : Witsenhausen.Anchor.Slice) (t d : ℝ), Witsenhausen.Anchor.Earlier q.a q.c t d → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.third q (some (t, d)) 1.915 5.25 0.395 (5 / 64) 107e-4 407e-4 (92 / 512) → q.b ≤ 23 → q.h < 0.22`

#### B29

`ExteriorCells.third.projection.final/∀.r.l/∀.price`

`∀ (q : Witsenhausen.Anchor.Slice) (t d : ℝ), Witsenhausen.Anchor.Earlier q.a q.c t d → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.third q (some (t, d)) 1.915 5.25 0.395 (5 / 64) 107e-4 407e-4 (92 / 512) → q.b ≤ 23 → q.price < 0.78`

#### B30

`ExteriorCells.third.projection.final/∀.r.r/∀.length`

`∀ (q : Witsenhausen.Anchor.Slice) (t d : ℝ), Witsenhausen.Anchor.Earlier q.a q.c t d → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.third q (some (t, d)) 1.915 5.25 0.395 (5 / 64) 107e-4 407e-4 (92 / 512) → 23 ≤ q.b → q.b - q.c ∈ Set.Ioo 2.5 4.75`

#### B31

`ExteriorCells.third.projection.final/∀.r.r/∀.spacing`

`∀ (q : Witsenhausen.Anchor.Slice) (t d : ℝ), Witsenhausen.Anchor.Earlier q.a q.c t d → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.third q (some (t, d)) 1.915 5.25 0.395 (5 / 64) 107e-4 407e-4 (92 / 512) → 23 ≤ q.b → 5.5 < q.u - q.c`

#### B32

`ExteriorCells.third.projection.final/∀.r.r/∀.risk`

`∀ (q : Witsenhausen.Anchor.Slice) (t d : ℝ), Witsenhausen.Anchor.Earlier q.a q.c t d → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.third q (some (t, d)) 1.915 5.25 0.395 (5 / 64) 107e-4 407e-4 (92 / 512) → 23 ≤ q.b → q.h < 0.30`

#### B33

`ExteriorCells.third.projection.final/∀.r.r/∀.price`

`∀ (q : Witsenhausen.Anchor.Slice) (t d : ℝ), Witsenhausen.Anchor.Earlier q.a q.c t d → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.third q (some (t, d)) 1.915 5.25 0.395 (5 / 64) 107e-4 407e-4 (92 / 512) → 23 ≤ q.b → q.price < 0.90`

#### B34

`ExteriorCells.third.projection.sharpen/∀.l.length`

`∀ (q : Witsenhausen.Anchor.Slice) (t d : ℝ), Witsenhausen.Anchor.Earlier q.a q.c t d → q.b ∈ Set.Icc 22.3125 27.5 → q.a ∈ Set.Icc 14.875 19.1875 → q.a - t ≤ 7.5 → q.b - q.c < 4.75 → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.third q (some (t, d)) 2.5 5.5 0.362 (4 / 64) 7e-3 405e-4 (91 / 512) → q.b - q.c ∈ Set.Ioo 2.5 4.4375`

#### B35

`ExteriorCells.third.projection.sharpen/∀.l.spacing`

`∀ (q : Witsenhausen.Anchor.Slice) (t d : ℝ), Witsenhausen.Anchor.Earlier q.a q.c t d → q.b ∈ Set.Icc 22.3125 27.5 → q.a ∈ Set.Icc 14.875 19.1875 → q.a - t ≤ 7.5 → q.b - q.c < 4.75 → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.third q (some (t, d)) 2.5 5.5 0.362 (4 / 64) 7e-3 405e-4 (91 / 512) → 6.25 < q.u - q.c`

#### B36

`ExteriorCells.third.projection.sharpen/∀.l.risk`

`∀ (q : Witsenhausen.Anchor.Slice) (t d : ℝ), Witsenhausen.Anchor.Earlier q.a q.c t d → q.b ∈ Set.Icc 22.3125 27.5 → q.a ∈ Set.Icc 14.875 19.1875 → q.a - t ≤ 7.5 → q.b - q.c < 4.75 → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.third q (some (t, d)) 2.5 5.5 0.362 (4 / 64) 7e-3 405e-4 (91 / 512) → q.h < 0.21`

#### B37

`ExteriorCells.third.projection.sharpen/∀.l.price`

`∀ (q : Witsenhausen.Anchor.Slice) (t d : ℝ), Witsenhausen.Anchor.Earlier q.a q.c t d → q.b ∈ Set.Icc 22.3125 27.5 → q.a ∈ Set.Icc 14.875 19.1875 → q.a - t ≤ 7.5 → q.b - q.c < 4.75 → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.third q (some (t, d)) 2.5 5.5 0.362 (4 / 64) 7e-3 405e-4 (91 / 512) → q.price < 0.85`

#### B38

`ExteriorCells.third.projection.sharpen/∀.r`

`∀ (q : Witsenhausen.Anchor.Slice) (t d : ℝ), Witsenhausen.Anchor.Earlier q.a q.c t d → q.b ∈ Set.Icc 22.3125 27.5 → q.a ∈ Set.Icc 14.875 19.1875 → q.a - t ≤ 7.5 → q.b - q.c < 4.75 → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.third q (some (t, d)) 2.5 5.5 0.362 (4 / 64) 7e-3 405e-4 (91 / 512) → q.u - q.b ∈ Set.Ioo 2.875 4.4375`

#### B39

`ExteriorCells.fourth.early.r/∀`

`∀ (a c : ℝ), a ∈ Set.Icc Witsenhausen.Anchor.Level.early.minimum Witsenhausen.Anchor.Level.early.maximum → c - a ∈ Set.Ioo Witsenhausen.Anchor.Level.early.offset Witsenhausen.Anchor.Level.early.top → ∃ (z : ℝ), have i := { cut := c + Witsenhausen.Anchor.Level.early.length, first := z, last := z }; Witsenhausen.Anchor.travel (Set.Ioi (c + Witsenhausen.Anchor.Level.early.length)) i.send + ∫⁻ (y : ℝ), Witsenhausen.Anchor.surcharge i (Witsenhausen.Anchor.divided a (c + Witsenhausen.Anchor.Level.early.length) (c - Witsenhausen.Anchor.Level.early.gap) c (c + Witsenhausen.Anchor.Level.early.height)) y < Witsenhausen.Anchor.coneCost (c + Witsenhausen.Anchor.Level.early.length) ((Witsenhausen.Anchor.Level.early.length - Witsenhausen.Anchor.Level.early.height) ^ 2 / 25)`

#### B40

`ExteriorCells.fourth.late.r/∀`

`∀ (a c : ℝ), a ∈ Set.Icc Witsenhausen.Anchor.Level.late.minimum Witsenhausen.Anchor.Level.late.maximum → c - a ∈ Set.Ioo Witsenhausen.Anchor.Level.late.offset Witsenhausen.Anchor.Level.late.top → ∃ (z : ℝ), have i := { cut := c + Witsenhausen.Anchor.Level.late.length, first := z, last := z }; Witsenhausen.Anchor.travel (Set.Ioi (c + Witsenhausen.Anchor.Level.late.length)) i.send + ∫⁻ (y : ℝ), Witsenhausen.Anchor.surcharge i (Witsenhausen.Anchor.divided a (c + Witsenhausen.Anchor.Level.late.length) (c - Witsenhausen.Anchor.Level.late.gap) c (c + Witsenhausen.Anchor.Level.late.height)) y < Witsenhausen.Anchor.coneCost (c + Witsenhausen.Anchor.Level.late.length) ((Witsenhausen.Anchor.Level.late.length - Witsenhausen.Anchor.Level.late.height) ^ 2 / 25)`

#### C01

`ShapeCells.ledger.partition.low/∀`

`∀ (j : Witsenhausen.Anchor.Shape.Bin), Q.ledger.mesh.l j = Witsenhausen.Anchor.Shape.rank ↑j`

#### C02

`ShapeCells.ledger.partition.high/∀`

`∀ (j : Witsenhausen.Anchor.Shape.Bin), Q.ledger.mesh.r j = Witsenhausen.Anchor.Shape.rank (↑j + 1)`

#### C03

`ShapeCells.ledger.trials/∀`

`∀ (j : Witsenhausen.Anchor.Shape.TrialIndex), ∃ (l : ℝ) (r : ℝ) (u : ℝ) (v : ℝ), Witsenhausen.Anchor.Cloud.Rates (Q.ledger.book.share j) (1 - Q.ledger.book.share j) l r u v ∧ (∀ (i : Witsenhausen.Anchor.Shape.Bin), Q.ledger.book.a j i ∈ Set.Icc l r) ∧ ∀ (i : Witsenhausen.Anchor.Shape.Bin), Q.ledger.book.b j i ∈ Set.Icc u v`

#### C04

`ShapeCells.ledger.edge/∀.localCost`

`∀ (g : Witsenhausen.Anchor.Pass) (t : Witsenhausen.Anchor.Shape.Tag) (a b : ℝ), t.admits g a b → ∀ (i j : Bool), Q.ledger.band g t ((t.X g a).tick i) ((t.Y g b).tick j) + t.due g ((t.X g a).tick i) ((t.Y g b).tick j) ≤ Q.ledger.ask g t ((t.X g a).tick i) ((t.Y g b).tick j) + Witsenhausen.Anchor.Shape.leftBonus g t a + Witsenhausen.Anchor.Shape.rightBonus g t b`

#### C05

`ShapeCells.ledger.edge/∀.origin/∀`

`∀ (g : Witsenhausen.Anchor.Pass) (t : Witsenhausen.Anchor.Shape.Tag) (a b : ℝ), t.admits g a b → ∀ (i j : Bool), t.atLeft = true → (Q.ledger.row g t ((t.X g a).tick i) ((t.Y g b).tick j)).front ≤ 0`

#### C06

`ShapeCells.ledger.edge/∀.finish/∀`

`∀ (g : Witsenhausen.Anchor.Pass) (t : Witsenhausen.Anchor.Shape.Tag) (a b : ℝ), t.admits g a b → ∀ (i j : Bool), t.atRight = true → (Q.ledger.row g t ((t.X g a).tick i) ((t.Y g b).tick j)).back ≤ 0`

#### C07

`ShapeCells.ledger.edge/∀.score/∀`

`∀ (g : Witsenhausen.Anchor.Pass) (t : Witsenhausen.Anchor.Shape.Tag) (a b : ℝ), t.admits g a b → ∀ (i j l : Bool), l = t.neg ∨ t.layer = Witsenhausen.Anchor.Layer.central → g.uses t.layer → ∃ (z : ℤ), Q.scores g t.layer (Witsenhausen.Anchor.Shape.outX l ((t.X g a).tick i) ((t.Y g b).tick j)) (Witsenhausen.Anchor.Shape.outY l ((t.X g a).tick i) ((t.Y g b).tick j)) = some z ∧ 2 * z ≤ (Q.ledger.row g t ((t.X g a).tick i) ((t.Y g b).tick j)).front + (Q.ledger.row g t ((t.X g a).tick i) ((t.Y g b).tick j)).raw + (Q.ledger.row g t ((t.X g a).tick i) ((t.Y g b).tick j)).back`

#### C08

`ShapeCells.ledger.motion/∀/∀`

`∀ (g : Witsenhausen.Anchor.Pass) (t : Witsenhausen.Anchor.Shape.Tag) (a b l r : ℝ), t.admits g a b → Witsenhausen.Anchor.Shape.Supports t a b l r → ∀ q ∈ Set.Icc 0 1, 4e-2 * (t.X g a).change₂ (t.Y g b) a b - 8e-2 * ((r - l) * ∫ (t_1 : ℝ) in Set.Ici q, (t.X g a).change₁ (t.Y g b) a b t_1 ∂Witsenhausen.Anchor.Shape.uniform + l * ∫ (t_1 : ℝ), (t.X g a).change₁ (t.Y g b) a b t_1 ∂Witsenhausen.Anchor.Shape.uniform) ≤ (t.X g a).two (t.Y g b) (t.due g)`

#### C09

`ShapeCells.ledger.cut/∀.capped.l/∀`

`∀ (g : Witsenhausen.Anchor.Pass) (t u : Witsenhausen.Anchor.Shape.Tag) (a b c : ℝ) (h : Witsenhausen.Anchor.Shape.Grade), Witsenhausen.Anchor.Shape.Neighbors g t u → t.admits g a b → u.admits g b c → Witsenhausen.Anchor.Shape.Grade.Both (Witsenhausen.Anchor.Shape.mass a b) (Witsenhausen.Anchor.Shape.mass b c) h.ratio → ∀ (i j k : Bool) (i : Witsenhausen.Anchor.Shape.Bin), |(Q.ledger.bid g ((t.Y g b).tick j)).left i| ≤ 0.25`

#### C10

`ShapeCells.ledger.cut/∀.capped.r/∀`

`∀ (g : Witsenhausen.Anchor.Pass) (t u : Witsenhausen.Anchor.Shape.Tag) (a b c : ℝ) (h : Witsenhausen.Anchor.Shape.Grade), Witsenhausen.Anchor.Shape.Neighbors g t u → t.admits g a b → u.admits g b c → Witsenhausen.Anchor.Shape.Grade.Both (Witsenhausen.Anchor.Shape.mass a b) (Witsenhausen.Anchor.Shape.mass b c) h.ratio → ∀ (i j k : Bool) (i : Witsenhausen.Anchor.Shape.Bin), |(Q.ledger.bid g ((t.Y g b).tick j)).right i| ≤ 0.25`

#### C11

`ShapeCells.ledger.cut/∀.support/∀`

`∀ (g : Witsenhausen.Anchor.Pass) (t u : Witsenhausen.Anchor.Shape.Tag) (a b c : ℝ) (h : Witsenhausen.Anchor.Shape.Grade), Witsenhausen.Anchor.Shape.Neighbors g t u → t.admits g a b → u.admits g b c → Witsenhausen.Anchor.Shape.Grade.Both (Witsenhausen.Anchor.Shape.mass a b) (Witsenhausen.Anchor.Shape.mass b c) h.ratio → ∀ (i j k : Bool), ∀ d ∈ Set.Icc 5 10, ∃ (i_1 : Witsenhausen.Anchor.Shape.TrialIndex) (j_1 : Witsenhausen.Anchor.Shape.TrialIndex) (p : ℝ) (q : ℝ), Witsenhausen.Anchor.Shape.Grade.Both (Q.ledger.book.share i_1) (1 - Q.ledger.book.share i_1) h.allowance ∧ Witsenhausen.Anchor.Shape.Grade.Both (Q.ledger.book.share j_1) (1 - Q.ledger.book.share j_1) h.allowance ∧ 0 ≤ p ∧ 0 ≤ q ∧ p * Q.ledger.book.share i_1 + q * Q.ledger.book.share j_1 ≤ Witsenhausen.Anchor.Shape.Draw.weight ((t.X g a).tick i) ((t.Y g b).tick j) ∧ p * (1 - Q.ledger.book.share i_1) + q * (1 - Q.ledger.book.share j_1) ≤ Witsenhausen.Anchor.Shape.Draw.weight ((t.Y g b).tick j) ((u.Y g c).tick k) ∧ Q.ledger.bond g t u ((t.X g a).tick i) ((t.Y g b).tick j) ((u.Y g c).tick k) ≤ p * Q.ledger.book.value Q.ledger.mesh.m i_1 (Q.ledger.bid g ((t.Y g b).tick j)).left (Q.ledger.bid g ((t.Y g b).tick j)).right d + q * Q.ledger.book.value Q.ledger.mesh.m j_1 (Q.ledger.bid g ((t.Y g b).tick j)).left (Q.ledger.bid g ((t.Y g b).tick j)).right d + (Q.ledger.bid g ((t.Y g b).tick j)).impulse * d - 0.25 * (Witsenhausen.Anchor.Shape.Draw.weight ((t.X g a).tick i) ((t.Y g b).tick j) + Witsenhausen.Anchor.Shape.Draw.weight ((t.Y g b).tick j) ((u.Y g c).tick k) - p - q)`

#### C12

`ShapeCells.ledger.cut/∀.forward`

`∀ (g : Witsenhausen.Anchor.Pass) (t u : Witsenhausen.Anchor.Shape.Tag) (a b c : ℝ) (h : Witsenhausen.Anchor.Shape.Grade), Witsenhausen.Anchor.Shape.Neighbors g t u → t.admits g a b → u.admits g b c → Witsenhausen.Anchor.Shape.Grade.Both (Witsenhausen.Anchor.Shape.mass a b) (Witsenhausen.Anchor.Shape.mass b c) h.ratio → ∀ (i j k : Bool), (Q.ledger.row g u ((t.Y g b).tick j) ((u.Y g c).tick k)).front ≤ (Q.ledger.row g t ((t.X g a).tick i) ((t.Y g b).tick j)).front + (Q.ledger.row g t ((t.X g a).tick i) ((t.Y g b).tick j)).raw + 2 * Q.ledger.joint g t u ((t.X g a).tick i) ((t.Y g b).tick j) ((u.Y g c).tick k)`

#### C13

`ShapeCells.ledger.cut/∀.backward`

`∀ (g : Witsenhausen.Anchor.Pass) (t u : Witsenhausen.Anchor.Shape.Tag) (a b c : ℝ) (h : Witsenhausen.Anchor.Shape.Grade), Witsenhausen.Anchor.Shape.Neighbors g t u → t.admits g a b → u.admits g b c → Witsenhausen.Anchor.Shape.Grade.Both (Witsenhausen.Anchor.Shape.mass a b) (Witsenhausen.Anchor.Shape.mass b c) h.ratio → ∀ (i j k : Bool), (Q.ledger.row g t ((t.X g a).tick i) ((t.Y g b).tick j)).back ≤ 2 * Q.ledger.joint g t u ((t.X g a).tick i) ((t.Y g b).tick j) ((u.Y g c).tick k) + (Q.ledger.row g u ((t.Y g b).tick j) ((u.Y g c).tick k)).raw + (Q.ledger.row g u ((t.Y g b).tick j) ((u.Y g c).tick k)).back`

#### C14

`ShapeCells.convexity.mixture/∀`

`∀ d ∈ Set.Icc 5.125 10, ∀ t ∈ Set.Icc 1.57 (d + 0.362 - 1.57), 0 < ∫ (z : ℝ), Witsenhausen.Anchor.mixFloor d t z ∂Witsenhausen.Anchor.noise`

#### C15

`ShapeCells.convexity.kernel.same.partials/∀`

`∀ t ∈ Set.Icc 1.57 6.125, ∀ d ∈ Set.Icc 5.125 10, ∀ x ∈ Set.Icc 0 8, -0.155 ≤ ∫ (y : ℝ) in Set.Icc 0 x, Witsenhausen.Anchor.Cloud.upperW y * Witsenhausen.Anchor.Cloud.pane t d y ∂Witsenhausen.Anchor.noise`

#### C16

`ShapeCells.convexity.kernel.opposite/∀`

`∀ (m n l r u v b : ℝ), 0 < m → 0 < n → Witsenhausen.Anchor.Cloud.Zone m n l r u v → m ≤ 8000 * n → n ≤ 8000 * m → -b ∈ Set.Icc l r → b ∈ Set.Icc u v → ∃ (T : ℝ) (L : ℝ) (H : ℝ) (c : ℝ) (d : ℝ), 0 < c ∧ 0 < d ∧ Witsenhausen.Anchor.Cloud.SignCell m n l r u v T ∧ (∀ x ∈ Set.Icc l r ∪ Set.Icc u v, x ^ 2 ∈ Set.Icc (L ^ 2) (H ^ 2)) ∧ (∀ (y U : ℝ), U ∈ Set.Icc (L ^ 2) (H ^ 2) → c - d * y ^ 2 ≤ Witsenhausen.Anchor.Cloud.moment b y U) ∧ 0 < ∫ (y : ℝ) in Set.Ici 0, Witsenhausen.Anchor.Cloud.envelope T L H c d y ∂Witsenhausen.Anchor.noise`

#### U01

`ceilings/∀.l`

`∀ (g : Witsenhausen.Anchor.Pass) (k : Witsenhausen.Anchor.Layer), ∀ v ∈ Q.totals g k, g.minimum ≤ v.2`

#### U02

`ceilings/∀.r/∀.l.l`

`∀ (g : Witsenhausen.Anchor.Pass) (k : Witsenhausen.Anchor.Layer), ∀ v ∈ Q.totals g k, v.2 ≤ Witsenhausen.Anchor.ceiling → (g.live k).left.lo ≤ v.1.1`

#### U03

`ceilings/∀.r/∀.l.r`

`∀ (g : Witsenhausen.Anchor.Pass) (k : Witsenhausen.Anchor.Layer), ∀ v ∈ Q.totals g k, v.2 ≤ Witsenhausen.Anchor.ceiling → v.1.1 ≤ (g.live k).left.hi`

#### U04

`ceilings/∀.r/∀.r.l.l`

`∀ (g : Witsenhausen.Anchor.Pass) (k : Witsenhausen.Anchor.Layer), ∀ v ∈ Q.totals g k, v.2 ≤ Witsenhausen.Anchor.ceiling → (g.live k).right.lo ≤ v.1.2`

#### U05

`ceilings/∀.r/∀.r.l.r`

`∀ (g : Witsenhausen.Anchor.Pass) (k : Witsenhausen.Anchor.Layer), ∀ v ∈ Q.totals g k, v.2 ≤ Witsenhausen.Anchor.ceiling → v.1.2 ≤ (g.live k).right.hi`

#### U06

`ceilings/∀.r/∀.r.r.l`

`∀ (g : Witsenhausen.Anchor.Pass) (k : Witsenhausen.Anchor.Layer), ∀ v ∈ Q.totals g k, v.2 ≤ Witsenhausen.Anchor.ceiling → (g.live k).span.lo ≤ v.1.2 - v.1.1`

#### U07

`ceilings/∀.r/∀.r.r.r`

`∀ (g : Witsenhausen.Anchor.Pass) (k : Witsenhausen.Anchor.Layer), ∀ v ∈ Q.totals g k, v.2 ≤ Witsenhausen.Anchor.ceiling → v.1.2 - v.1.1 ≤ (g.live k).span.hi`

#### D01

`LocationCells.kernel.common.same.partials/∀`

`∀ t ∈ Set.Icc 1.57 6.125, ∀ d ∈ Set.Icc 5.125 10, ∀ x ∈ Set.Icc 0 8, -0.155 ≤ ∫ (y : ℝ) in Set.Icc 0 x, Witsenhausen.Anchor.Cloud.upperW y * Witsenhausen.Anchor.Cloud.pane t d y ∂Witsenhausen.Anchor.noise`

#### D02

`LocationCells.kernel.common.opposite/∀`

`∀ (m n l r u v b : ℝ), 0 < m → 0 < n → Witsenhausen.Anchor.Cloud.Zone m n l r u v → m ≤ 8000 * n → n ≤ 8000 * m → -b ∈ Set.Icc l r → b ∈ Set.Icc u v → ∃ (T : ℝ) (L : ℝ) (H : ℝ) (c : ℝ) (d : ℝ), 0 < c ∧ 0 < d ∧ Witsenhausen.Anchor.Cloud.SignCell m n l r u v T ∧ (∀ x ∈ Set.Icc l r ∪ Set.Icc u v, x ^ 2 ∈ Set.Icc (L ^ 2) (H ^ 2)) ∧ (∀ (y U : ℝ), U ∈ Set.Icc (L ^ 2) (H ^ 2) → c - d * y ^ 2 ≤ Witsenhausen.Anchor.Cloud.moment b y U) ∧ 0 < ∫ (y : ℝ) in Set.Ici 0, Witsenhausen.Anchor.Cloud.envelope T L H c d y ∂Witsenhausen.Anchor.noise`

#### D03

`LocationCells.kernel.wide.partials/∀`

`∀ t ∈ Set.Icc 1.98 6.125, ∀ d ∈ Set.Icc 7 10, ∀ x ∈ Set.Icc 0 8, -0.12 ≤ ∫ (y : ℝ) in Set.Icc 0 x, Witsenhausen.Anchor.Cloud.Outer.upperW y * Witsenhausen.Anchor.Cloud.Outer.pane t d y ∂Witsenhausen.Anchor.noise`

#### D04

`LocationCells.kernel.cross/∀`

`∀ (m n l r u v b : ℝ), 0 < m → 0 < n → Witsenhausen.Anchor.Cloud.Outer.Box m n l r u v → -b ∈ Set.Icc l r → b ∈ Set.Icc u v → ∃ (T : ℝ) (L : ℝ) (H : ℝ) (c : ℝ) (d : ℝ), 0 < c ∧ 0 < d ∧ Witsenhausen.Anchor.Cloud.SignCell m n l r u v T ∧ (∀ x ∈ Set.Icc l r ∪ Set.Icc u v, x ^ 2 ∈ Set.Icc (L ^ 2) (H ^ 2)) ∧ (∀ (y U : ℝ), U ∈ Set.Icc (L ^ 2) (H ^ 2) → c - d * y ^ 2 ≤ Witsenhausen.Anchor.Cloud.moment b y U) ∧ 0 < ∫ (y : ℝ) in Set.Ici 0, Witsenhausen.Anchor.Cloud.envelope T L H c d y ∂Witsenhausen.Anchor.noise`

#### D05

`LocationCells.family.sheet/∀.plan.nominal/∀.ordered`

`∀ (e : Witsenhausen.Anchor.Extended), (∀ (l : Bool), Witsenhausen.Anchor.RankBox e l) → Witsenhausen.Anchor.Moving e → ∀ (i : Fin (8 + 1)), ((Witsenhausen.Anchor.Cal.early e).tile i).P.a < ((Witsenhausen.Anchor.Cal.early e).tile i).P.b`

#### D06

`LocationCells.family.sheet/∀.plan.nominal/∀.derivative/∀`

`∀ (e : Witsenhausen.Anchor.Extended), (∀ (l : Bool), Witsenhausen.Anchor.RankBox e l) → Witsenhausen.Anchor.Moving e → ∀ (i : Fin (8 + 1)), ∀ x ∈ Set.Icc ((Witsenhausen.Anchor.Cal.early e).tile i).P.a ((Witsenhausen.Anchor.Cal.early e).tile i).P.b, deriv ((Witsenhausen.Anchor.Cal.early e).tile i).P.physical x ∈ Set.Icc 0 5e-2`

#### D07

`LocationCells.family.sheet/∀.plan.nominal/∀.width`

`∀ (e : Witsenhausen.Anchor.Extended), (∀ (l : Bool), Witsenhausen.Anchor.RankBox e l) → Witsenhausen.Anchor.Moving e → ∀ (i : Fin (8 + 1)), ((Witsenhausen.Anchor.Cal.early e).tile i).P.high - ((Witsenhausen.Anchor.Cal.early e).tile i).P.low ≤ 0.412`

#### D08

`LocationCells.family.sheet/∀.plan.actual/∀`

`∀ (e : Witsenhausen.Anchor.Extended), (∀ (l : Bool), Witsenhausen.Anchor.RankBox e l) → Witsenhausen.Anchor.Moving e → ∀ (i : Fin (8 + 1)), ((Witsenhausen.Anchor.Cal.early e).tile i).c < ((Witsenhausen.Anchor.Cal.early e).tile i).e`

#### D09

`LocationCells.family.sheet/∀.plan.adjacent/∀`

`∀ (e : Witsenhausen.Anchor.Extended), (∀ (l : Bool), Witsenhausen.Anchor.RankBox e l) → Witsenhausen.Anchor.Moving e → ∀ (j : Fin 8), ((Witsenhausen.Anchor.Cal.early e).tile j.castSucc).P.b = ((Witsenhausen.Anchor.Cal.early e).tile j.succ).P.a`

#### D10

`LocationCells.family.sheet/∀.plan.matchCut/∀`

`∀ (e : Witsenhausen.Anchor.Extended), (∀ (l : Bool), Witsenhausen.Anchor.RankBox e l) → Witsenhausen.Anchor.Moving e → ∀ (j : Fin 8), ((Witsenhausen.Anchor.Cal.early e).tile j.castSucc).e = ((Witsenhausen.Anchor.Cal.early e).tile j.succ).c`

#### D11

`LocationCells.family.sheet/∀.plan.pair/∀.box`

`∀ (e : Witsenhausen.Anchor.Extended), (∀ (l : Bool), Witsenhausen.Anchor.RankBox e l) → Witsenhausen.Anchor.Moving e → ∀ (j : Fin 8), if ((Witsenhausen.Anchor.Cal.early e).link j).rev = true then Witsenhausen.Anchor.Cal.Range ((Witsenhausen.Anchor.Cal.early e).link j).last ((Witsenhausen.Anchor.Cal.early e).link j).B.m ((Witsenhausen.Anchor.Cal.early e).link j).A.m (((Witsenhausen.Anchor.Cal.early e).link j).B.P.low + -((Witsenhausen.Anchor.Cal.early e).link j).c * ((Witsenhausen.Anchor.Cal.early e).link j).t) (((Witsenhausen.Anchor.Cal.early e).link j).B.P.high + -((Witsenhausen.Anchor.Cal.early e).link j).c * ((Witsenhausen.Anchor.Cal.early e).link j).t) (((Witsenhausen.Anchor.Cal.early e).link j).A.P.low + ((Witsenhausen.Anchor.Cal.early e).link j).c * ((Witsenhausen.Anchor.Cal.early e).link j).t) (((Witsenhausen.Anchor.Cal.early e).link j).A.P.high + ((Witsenhausen.Anchor.Cal.early e).link j).c * ((Witsenhausen.Anchor.Cal.early e).link j).t) else Witsenhausen.Anchor.Cal.Range ((Witsenhausen.Anchor.Cal.early e).link j).last ((Witsenhausen.Anchor.Cal.early e).link j).A.m ((Witsenhausen.Anchor.Cal.early e).link j).B.m (((Witsenhausen.Anchor.Cal.early e).link j).A.P.low + ((Witsenhausen.Anchor.Cal.early e).link j).c * ((Witsenhausen.Anchor.Cal.early e).link j).t) (((Witsenhausen.Anchor.Cal.early e).link j).A.P.high + ((Witsenhausen.Anchor.Cal.early e).link j).c * ((Witsenhausen.Anchor.Cal.early e).link j).t) (((Witsenhausen.Anchor.Cal.early e).link j).B.P.low + -((Witsenhausen.Anchor.Cal.early e).link j).c * ((Witsenhausen.Anchor.Cal.early e).link j).t) (((Witsenhausen.Anchor.Cal.early e).link j).B.P.high + -((Witsenhausen.Anchor.Cal.early e).link j).c * ((Witsenhausen.Anchor.Cal.early e).link j).t)`

#### D12

`LocationCells.family.sheet/∀.plan.pair/∀.ratio`

`∀ (e : Witsenhausen.Anchor.Extended), (∀ (l : Bool), Witsenhausen.Anchor.RankBox e l) → Witsenhausen.Anchor.Moving e → ∀ (j : Fin 8), |((Witsenhausen.Anchor.Cal.early e).link j).t| ≤ ((Witsenhausen.Anchor.Cal.early e).link j).rates.cap`

#### D13

`LocationCells.family.sheet/∀.plan.pair/∀.debit`

`∀ (e : Witsenhausen.Anchor.Extended), (∀ (l : Bool), Witsenhausen.Anchor.RankBox e l) → Witsenhausen.Anchor.Moving e → ∀ (j : Fin 8), Witsenhausen.Anchor.Cal.debit ((Witsenhausen.Anchor.Cal.early e).link j).M ((Witsenhausen.Anchor.Cal.early e).link j).c ((Witsenhausen.Anchor.Cal.early e).link j).A.P.signal ((Witsenhausen.Anchor.Cal.early e).link j).B.P.signal ((Witsenhausen.Anchor.Cal.early e).link j).t ≤ ((Witsenhausen.Anchor.Cal.early e).link j).rates.K`

#### D14

`LocationCells.family.sheet/∀.plan.pair/∀.avgA`

`∀ (e : Witsenhausen.Anchor.Extended), (∀ (l : Bool), Witsenhausen.Anchor.RankBox e l) → Witsenhausen.Anchor.Moving e → ∀ (j : Fin 8), ((Witsenhausen.Anchor.Cal.early e).link j).sign * Witsenhausen.Anchor.Cal.avg ((Witsenhausen.Anchor.Cal.early e).link j).hA ∈ Set.Icc ((Witsenhausen.Anchor.Cal.early e).link j).rates.lowA ((Witsenhausen.Anchor.Cal.early e).link j).rates.highA`

#### D15

`LocationCells.family.sheet/∀.plan.pair/∀.avgB`

`∀ (e : Witsenhausen.Anchor.Extended), (∀ (l : Bool), Witsenhausen.Anchor.RankBox e l) → Witsenhausen.Anchor.Moving e → ∀ (j : Fin 8), ((Witsenhausen.Anchor.Cal.early e).link j).sign * Witsenhausen.Anchor.Cal.avg ((Witsenhausen.Anchor.Cal.early e).link j).hB ∈ Set.Icc ((Witsenhausen.Anchor.Cal.early e).link j).rates.lowB ((Witsenhausen.Anchor.Cal.early e).link j).rates.highB`

#### D16

`LocationCells.family.sheet/∀.plan.pair/∀.sdA`

`∀ (e : Witsenhausen.Anchor.Extended), (∀ (l : Bool), Witsenhausen.Anchor.RankBox e l) → Witsenhausen.Anchor.Moving e → ∀ (j : Fin 8), Witsenhausen.Anchor.Cal.sd ((Witsenhausen.Anchor.Cal.early e).link j).hA ≤ ((Witsenhausen.Anchor.Cal.early e).link j).rates.devA`

#### D17

`LocationCells.family.sheet/∀.plan.pair/∀.sdB`

`∀ (e : Witsenhausen.Anchor.Extended), (∀ (l : Bool), Witsenhausen.Anchor.RankBox e l) → Witsenhausen.Anchor.Moving e → ∀ (j : Fin 8), Witsenhausen.Anchor.Cal.sd ((Witsenhausen.Anchor.Cal.early e).link j).hB ≤ ((Witsenhausen.Anchor.Cal.early e).link j).rates.devB`

#### D18

`LocationCells.family.sheet/∀.plan.residual/∀`

`∀ (e : Witsenhausen.Anchor.Extended), (∀ (l : Bool), Witsenhausen.Anchor.RankBox e l) → Witsenhausen.Anchor.Moving e → ∀ (i : Fin (8 + 1)), ∀ t ∈ Set.Ioo 0 1, |(Witsenhausen.Anchor.Cal.early e).error i t| ≤ 2e-12`

#### D19

`LocationCells.family.sheet/∀.numeric`

`∀ (e : Witsenhausen.Anchor.Extended), (∀ (l : Bool), Witsenhausen.Anchor.RankBox e l) → Witsenhausen.Anchor.Moving e → ∃ (C : (Witsenhausen.Anchor.Cal.early e).Coordinates 7) (T : Fin (8 + 1) → Witsenhausen.Anchor.Cal.Form 7) (A : Witsenhausen.Anchor.Cal.Vec 7) (B : Witsenhausen.Anchor.Cal.Vec 7), C.Valid ∧ C.Tangent 2e-12 A B ∧ C.Comparison true T (Witsenhausen.Anchor.Cal.Board.endCost Witsenhausen.Anchor.Cal.Endpoint.early e.moving) ∧ Witsenhausen.Anchor.Cal.earlyFloor + 1058e-10 * Witsenhausen.Anchor.midpoint e.toFirst ^ 2 ≤ ∑ i : Fin (8 + 1), (Witsenhausen.Anchor.Cal.early e).principal 2e-12 i - C.priceOfLinear A B ∧ Witsenhausen.Anchor.Cal.earlyWeights.Stiff (Witsenhausen.Anchor.Cal.earlyDelta e) (Witsenhausen.Anchor.Cal.energy C.Q C.x)`

#### D20

`LocationCells.family.ends/∀.left`

`∀ (e : Witsenhausen.Anchor.Extended), (∀ (l : Bool), Witsenhausen.Anchor.RankBox e l) → Witsenhausen.Anchor.Moving e → ((Witsenhausen.Anchor.Cal.early e).tile 0).P.a = -Witsenhausen.Anchor.Cal.Endpoint.early.x`

#### D21

`LocationCells.family.ends/∀.right`

`∀ (e : Witsenhausen.Anchor.Extended), (∀ (l : Bool), Witsenhausen.Anchor.RankBox e l) → Witsenhausen.Anchor.Moving e → ((Witsenhausen.Anchor.Cal.early e).tile (Fin.last 8)).P.b = Witsenhausen.Anchor.Cal.Endpoint.early.x`

#### D22

`LocationCells.family.ends/∀.l`

`∀ (e : Witsenhausen.Anchor.Extended), (∀ (l : Bool), Witsenhausen.Anchor.RankBox e l) → Witsenhausen.Anchor.Moving e → ((Witsenhausen.Anchor.Cal.early e).tile 0).c = -e.moving true`

#### D23

`LocationCells.family.ends/∀.r`

`∀ (e : Witsenhausen.Anchor.Extended), (∀ (l : Bool), Witsenhausen.Anchor.RankBox e l) → Witsenhausen.Anchor.Moving e → ((Witsenhausen.Anchor.Cal.early e).tile (Fin.last 8)).e = e.moving false`

#### D24

`LocationCells.family.ends/∀.lower/∀`

`∀ (e : Witsenhausen.Anchor.Extended), (∀ (l : Bool), Witsenhausen.Anchor.RankBox e l) → Witsenhausen.Anchor.Moving e → ∀ z ∈ Set.uIcc Witsenhausen.Anchor.Cal.Endpoint.early.x (e.moving true), |(z - -((Witsenhausen.Anchor.Cal.early e).tile 0).P.signal 0) ^ 2 / 25 + (Witsenhausen.Anchor.Cal.early e).risk 0 0 - ((z - Witsenhausen.Anchor.Cal.Endpoint.early.b) ^ 2 / 25 + Witsenhausen.Anchor.Cal.Endpoint.early.risk)| + (Witsenhausen.Anchor.Cal.early e).drag 2e-12 0 ≤ Witsenhausen.Anchor.Cal.Endpoint.early.rate (Witsenhausen.Anchor.midpoint e.toFirst)`

#### D25

`LocationCells.family.ends/∀.upper/∀`

`∀ (e : Witsenhausen.Anchor.Extended), (∀ (l : Bool), Witsenhausen.Anchor.RankBox e l) → Witsenhausen.Anchor.Moving e → ∀ z ∈ Set.uIcc Witsenhausen.Anchor.Cal.Endpoint.early.x (e.moving false), |(z - ((Witsenhausen.Anchor.Cal.early e).tile (Fin.last 8)).P.signal 1) ^ 2 / 25 + (Witsenhausen.Anchor.Cal.early e).risk (Fin.last 8) 1 - ((z - Witsenhausen.Anchor.Cal.Endpoint.early.b) ^ 2 / 25 + Witsenhausen.Anchor.Cal.Endpoint.early.risk)| + (Witsenhausen.Anchor.Cal.early e).drag 2e-12 (Fin.last 8) ≤ Witsenhausen.Anchor.Cal.Endpoint.early.rate (Witsenhausen.Anchor.midpoint e.toFirst)`

#### D26

`LocationCells.family.mean/∀`

`∀ (e : Witsenhausen.Anchor.Extended), |Witsenhausen.Anchor.midpoint e.toFirst| < 3 / 16 → ∀ (l : Bool), |(Witsenhausen.Anchor.Cal.early e).target l - 27.82573513| ≤ 1e-8 + 1.19 * |Witsenhausen.Anchor.midpoint e.toFirst|`

#### D27

`LocationCells.prices.table.check.test/∀`

`∀ (M l r u v t a : ℝ), 0 < M → l ≤ r → u ≤ v → Witsenhausen.Anchor.Binary.Fits Witsenhausen.Anchor.Binary.terminal M l r u v → Witsenhausen.Anchor.Binary.Pivot M l r u v t a → ∫⁻ (z : ℝ), ⨆ (x : { x : ℝ // Witsenhausen.Anchor.Binary.score l r u v t a z x }), ENNReal.ofReal (-↑x) ∂Witsenhausen.Anchor.noise < ∫⁻ (z : ℝ), ⨅ (x : { x : ℝ // Witsenhausen.Anchor.Binary.score l r u v t a z x }), ENNReal.ofReal ↑x ∂Witsenhausen.Anchor.noise`

#### D28

`LocationCells.prices.table.rows/∀.range`

`∀ (i : Fin 289), Witsenhausen.Anchor.TerminalGrid.knot i ∈ Set.Icc 384 24576`

#### D29

`LocationCells.prices.table.rows/∀.close/∀.l`

`∀ (i : Fin 289), ∀ d ∈ Set.Icc (43 / 8) 6, 0 ≤ Witsenhausen.Anchor.Binary.threshold 0.362 (Witsenhausen.Anchor.TerminalGrid.knot i) d`

#### D30

`LocationCells.prices.table.rows/∀.close/∀.r/∀`

`∀ (i : Fin 289), ∀ d ∈ Set.Icc (43 / 8) 6, ∀ (j : Fin 205), T i j ≤ Witsenhausen.Anchor.Binary.short 0.362 (Witsenhausen.Anchor.TerminalGrid.knot i) d + Witsenhausen.Anchor.TerminalGrid.slope j * d`

#### D31

`LocationCells.prices.table.rows/∀.lines/∀`

`∀ (i : Fin 289) (j : Fin 205), ∃ (S : Witsenhausen.Anchor.TerminalGrid.Line) (T_1 : Witsenhausen.Anchor.TerminalGrid.Line), S.agrees (Witsenhausen.Anchor.TerminalGrid.knot i) ∧ T_1.agrees (Witsenhausen.Anchor.TerminalGrid.knot i) ∧ ∃ t ∈ Set.Icc 0 1, Witsenhausen.Anchor.TerminalGrid.slope j = (1 - t) * S.rate + t * T_1.rate ∧ T i j ≤ (1 - t) * S.height + t * T_1.height`

#### D32

`LocationCells.prices.table.rows/∀.far/∀`

`∀ (i : Fin 289) (j : Fin 205), T i j ≤ 9.5 * Witsenhausen.Anchor.TerminalGrid.slope j`

#### D33

`LocationCells.prices.cells/∀`

`∀ (i : Fin 5569), ∃ (C : Witsenhausen.Anchor.TerminalGrid.Cell), Witsenhausen.Anchor.TerminalGrid.Check T i C`

#### D34

`LocationCells.crossing.projection.compare/∀.l.length`

`∀ (q : Witsenhausen.Anchor.Slice), q.b ∈ Set.Ioo 31.75 32.25 → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.outgoing q none (61 / 16) 5.75 0.362 (3 / 64) 36e-4 4081e-5 (89 / 512) → q.b - q.c ∈ Set.Ioo (61 / 16) (73 / 16)`

#### D35

`LocationCells.crossing.projection.compare/∀.l.spacing`

`∀ (q : Witsenhausen.Anchor.Slice), q.b ∈ Set.Ioo 31.75 32.25 → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.outgoing q none (61 / 16) 5.75 0.362 (3 / 64) 36e-4 4081e-5 (89 / 512) → 7.5 < q.u - q.c`

#### D36

`LocationCells.crossing.projection.compare/∀.l.risk`

`∀ (q : Witsenhausen.Anchor.Slice), q.b ∈ Set.Ioo 31.75 32.25 → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.outgoing q none (61 / 16) 5.75 0.362 (3 / 64) 36e-4 4081e-5 (89 / 512) → q.h < 0.22`

#### D37

`LocationCells.crossing.projection.compare/∀.l.price`

`∀ (q : Witsenhausen.Anchor.Slice), q.b ∈ Set.Ioo 31.75 32.25 → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.outgoing q none (61 / 16) 5.75 0.362 (3 / 64) 36e-4 4081e-5 (89 / 512) → q.price < 0.92`

#### D38

`LocationCells.crossing.projection.compare/∀.r`

`∀ (q : Witsenhausen.Anchor.Slice), q.b ∈ Set.Ioo 31.75 32.25 → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.outgoing q none (61 / 16) 5.75 0.362 (3 / 64) 36e-4 4081e-5 (89 / 512) → q.u - q.b ∈ Set.Ioo (53 / 16) (73 / 16)`

#### D39

`LocationCells.crossing.band.exit.force/∀`

`∀ (a c : ℝ), a ∈ Set.Icc 31.75 32.25 → c - a ∈ Set.Ioo (53 / 16) (73 / 16) → ∃ (z : ℝ), have i := { cut := c + 5.5, first := z, last := z }; Witsenhausen.Anchor.travel (Set.Ioi (c + 5.5)) i.send + ∫⁻ (y : ℝ), Witsenhausen.Anchor.surcharge i (Witsenhausen.Anchor.shortHistory a (c + 5.5) c) y < Witsenhausen.Anchor.coneCost (c + 5.5) ((5.5 - 0.68) ^ 2 / 25)`

#### D40

`LocationCells.crossing.band.tests.first/∀`

`∀ (a b c d : ℝ), a ∈ Set.Icc Witsenhausen.Anchor.Level.fifth.minimum Witsenhausen.Anchor.Level.fifth.maximum → c - a ∈ Set.Ioo Witsenhausen.Anchor.Level.fifth.offset Witsenhausen.Anchor.Level.fifth.top → b - c ∈ Set.Ioo 0 Witsenhausen.Anchor.Level.fifth.length → d ∈ Set.Icc Witsenhausen.Anchor.Level.fifth.height (11 / 8) → Witsenhausen.Anchor.Level.fifth.Excludes a b d (b - c) ∨ (∃ (w : ℝ), 0 ≤ w ∧ w * Witsenhausen.Anchor.Level.fifth.risk + (Witsenhausen.Anchor.Level.fifth.risk + d * (2 * (b - c) - d) / 25) < Witsenhausen.Anchor.cross d w 1) ∨ Witsenhausen.Anchor.Level.fifth.risk + d * (2 * (b - c) - d) / 25 < 0`

#### D41

`LocationCells.crossing.band.tests.last/∀`

`∀ (a b c d : ℝ), a ∈ Set.Icc Witsenhausen.Anchor.Level.fifth.minimum Witsenhausen.Anchor.Level.fifth.maximum → c - a ∈ Set.Ioo Witsenhausen.Anchor.Level.fifth.offset Witsenhausen.Anchor.Level.fifth.top → b - c ∈ Set.Ioo (29 / 16) Witsenhausen.Anchor.Level.fifth.length → 11 / 8 < d → d ≤ 6.5 ∨ b - c ≤ 3 → Witsenhausen.Anchor.Level.fifth.Excludes a b d (b - c) ∨ (∃ (w : ℝ), 0 ≤ w ∧ w * Witsenhausen.Anchor.Level.fifth.risk + (Witsenhausen.Anchor.Level.fifth.risk + d * (2 * (b - c) - d) / 25) < Witsenhausen.Anchor.cross d w 1) ∨ Witsenhausen.Anchor.Level.fifth.risk + d * (2 * (b - c) - d) / 25 < 0`

#### E01

`CalibrationCells.tail.projection.compare/∀.l.length`

`∀ (q : Witsenhausen.Anchor.Slice), q.b ∈ Set.Ioo 31.75 32.25 → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.outgoing q none (61 / 16) 5.75 0.362 (3 / 64) 36e-4 4081e-5 (89 / 512) → q.b - q.c ∈ Set.Ioo (61 / 16) (73 / 16)`

#### E02

`CalibrationCells.tail.projection.compare/∀.l.spacing`

`∀ (q : Witsenhausen.Anchor.Slice), q.b ∈ Set.Ioo 31.75 32.25 → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.outgoing q none (61 / 16) 5.75 0.362 (3 / 64) 36e-4 4081e-5 (89 / 512) → 7.5 < q.u - q.c`

#### E03

`CalibrationCells.tail.projection.compare/∀.l.risk`

`∀ (q : Witsenhausen.Anchor.Slice), q.b ∈ Set.Ioo 31.75 32.25 → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.outgoing q none (61 / 16) 5.75 0.362 (3 / 64) 36e-4 4081e-5 (89 / 512) → q.h < 0.22`

#### E04

`CalibrationCells.tail.projection.compare/∀.l.price`

`∀ (q : Witsenhausen.Anchor.Slice), q.b ∈ Set.Ioo 31.75 32.25 → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.outgoing q none (61 / 16) 5.75 0.362 (3 / 64) 36e-4 4081e-5 (89 / 512) → q.price < 0.92`

#### E05

`CalibrationCells.tail.projection.compare/∀.r`

`∀ (q : Witsenhausen.Anchor.Slice), q.b ∈ Set.Ioo 31.75 32.25 → Witsenhausen.Anchor.Projection Witsenhausen.Anchor.Level.outgoing q none (61 / 16) 5.75 0.362 (3 / 64) 36e-4 4081e-5 (89 / 512) → q.u - q.b ∈ Set.Ioo (53 / 16) (73 / 16)`

#### E06

`CalibrationCells.tail.launch.derivative/∀`

`∀ (Y T C : ℝ), Y ∈ Set.Ioo 31.75 32.25 → T ∈ Set.Ioo 39.125 42.3125 → C - Y ∈ Set.Ioo (53 / 16) (73 / 16) → T - C ∈ Set.Ioo 3.87895 5.5 → ∫⁻ (z : ℝ), ⨆ (x : { x : ℝ // (fun (z e : ℝ) => ∃ (d : ℝ), Witsenhausen.Anchor.Excess.LaunchPoint Y T C z d ∧ e = z * d ^ 2 - 2 * d - 0.252) z x }), ENNReal.ofReal (-↑x) ∂Witsenhausen.Anchor.noise < ∫⁻ (z : ℝ), ⨅ (x : { x : ℝ // (fun (z e : ℝ) => ∃ (d : ℝ), Witsenhausen.Anchor.Excess.LaunchPoint Y T C z d ∧ e = z * d ^ 2 - 2 * d - 0.252) z x }), ENNReal.ofReal ↑x ∂Witsenhausen.Anchor.noise`

#### E07

`CalibrationCells.tail.induction.concentration.atom.curvature/∀`

`∀ (L c d₂ : ℝ), 6 ≤ L → c ∈ Set.Icc 1.8 (0.6 * L) → L ≤ d₂ → ∫⁻ (z : ℝ), ⨆ (x : { x : ℝ // Witsenhausen.Anchor.Past.Charge L c d₂ z x }), ENNReal.ofReal (-↑x) ∂Witsenhausen.Anchor.noise < ∫⁻ (z : ℝ), ⨅ (x : { x : ℝ // Witsenhausen.Anchor.Past.Charge L c d₂ z x }), ENNReal.ofReal ↑x ∂Witsenhausen.Anchor.noise`

#### E08

`CalibrationCells.tail.induction.concentration.atom.decay/∀`

`∀ (L c : ℝ), 6 ≤ L → c ∈ Set.Icc 1.8 (0.6 * L) → ∫⁻ (z : ℝ), ⨆ (x : { x : ℝ // Witsenhausen.Anchor.Past.Decay L c z x }), ENNReal.ofReal (-↑x) ∂Witsenhausen.Anchor.noise < ∫⁻ (z : ℝ), ⨅ (x : { x : ℝ // Witsenhausen.Anchor.Past.Decay L c z x }), ENNReal.ofReal ↑x ∂Witsenhausen.Anchor.noise`

#### E09

`CalibrationCells.tail.induction.concentration.pair.bounds/∀.limits`

`∀ (r w x : ℝ), 0 ≤ r → r / 2 - 1 ≤ w → x ∈ Set.Icc 0 r → ∃ (k : ℝ) (v : ℝ), 0 ≤ k ∧ 0 ≤ v ∧ k ≤ 1 ∧ 0 ≤ 1 - v * max (x - w) 0 ∧ Witsenhausen.Anchor.Past.rate r w ≤ (1 - k) * (1 - v * max (x - w) 0) ∧ ∀ (d : ℝ), 6 ≤ d → Witsenhausen.Anchor.phi 1.8 * Witsenhausen.Anchor.phi (w + d) ≤ k * Witsenhausen.Anchor.phi (w - x) * Witsenhausen.Anchor.phi (d - 1.8) ∧ Witsenhausen.Anchor.phi 1.8 * ((x + d) * Witsenhausen.Anchor.phi (w + d)) ≤ v * Witsenhausen.Anchor.phi (w - x) * Witsenhausen.Anchor.phi (d - 1.8)`

#### E10

`CalibrationCells.tail.induction.concentration.pair.solo/∀`

`∀ (r : ℝ), 0 ≤ r → ENNReal.ofReal (Witsenhausen.Anchor.Past.K r) ≤ ∫⁻ (w : ℝ), ENNReal.ofReal (Witsenhausen.Anchor.Past.solo r w)`

#### E11

`CalibrationCells.tail.induction.concentration.zero`

`∃ (f : Witsenhausen.Anchor.Excess.Hull 3582), f.Check 0 (8e-2 * 0.173 ^ 2)`

#### E12

`CalibrationCells.tail.induction.concentration.reserve`

`∃ (f : Witsenhausen.Anchor.Excess.Hull 3545), f.Check 175e-4 (35e-3 * 0.365 ^ 2)`

#### E13

`CalibrationCells.tail.induction.concentration.first`

`∃ (t : Fin 2048 → ℝ), Witsenhausen.Anchor.Excess.Pass 0.365 0.4765625 0.44 0.225 t`

#### E14

`CalibrationCells.tail.induction.concentration.second`

`∃ (t : Fin 2048 → ℝ), Witsenhausen.Anchor.Excess.Pass 0.225 0.375 0.48 0.203 t`

#### E15

`CalibrationCells.tail.induction.wide.near.curvature/∀`

`∀ x ∈ Set.Icc (-0.375) 1, ∫⁻ (z : ℝ), ⨆ (x_1 : { x_1 : ℝ // (fun (z u : ℝ) => ∃ (e : ℝ), Witsenhausen.Anchor.Excess.Window x z e ∧ u = Witsenhausen.Anchor.Excess.expression z e - 2 * 0.483) z x_1 }), ENNReal.ofReal (-↑x_1) ∂Witsenhausen.Anchor.noise < ∫⁻ (z : ℝ), ⨅ (x_1 : { x_1 : ℝ // (fun (z u : ℝ) => ∃ (e : ℝ), Witsenhausen.Anchor.Excess.Window x z e ∧ u = Witsenhausen.Anchor.Excess.expression z e - 2 * 0.483) z x_1 }), ENNReal.ofReal ↑x_1 ∂Witsenhausen.Anchor.noise`

#### E16

`CalibrationCells.tail.induction.wide.wide/∀`

`∀ q ∈ Set.Ioc 0 (1 / 39), ∀ r ∈ Set.Icc q (12e-3 + 0.875 * q), ∫⁻ (z : ℝ), ⨆ (x : { x : ℝ // (fun (z v : ℝ) => ∃ (e : ℝ), Witsenhausen.Anchor.Excess.wideTest (1 / q) (r / q) z e ∧ v = Witsenhausen.Anchor.Excess.expression z e - 2 * 0.48) z x }), ENNReal.ofReal (-↑x) ∂Witsenhausen.Anchor.noise < ∫⁻ (z : ℝ), ⨅ (x : { x : ℝ // (fun (z v : ℝ) => ∃ (e : ℝ), Witsenhausen.Anchor.Excess.wideTest (1 / q) (r / q) z e ∧ v = Witsenhausen.Anchor.Excess.expression z e - 2 * 0.48) z x }), ENNReal.ofReal ↑x ∂Witsenhausen.Anchor.noise`

#### E17

`CalibrationCells.tail.induction.rectangles`

`∃ (tiles : Fin 532 → Witsenhausen.Anchor.Excess.Tile), ∀ (q t : ℝ), Witsenhausen.Anchor.Excess.Domain q t → ∃ (i : Fin 532), (tiles i).Contains q t ∧ (tiles i).Check ∧ Witsenhausen.Anchor.Excess.Displacements (tiles i) ∧ Witsenhausen.Anchor.Excess.Triggers (tiles i)`

#### E18

`CalibrationCells.fixed.sheet/∀.plan.nominal/∀.ordered`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.fixedZone q → ∀ (i : Fin (10 + 1)), ((Witsenhausen.Anchor.Cal.fixedBoard q).tile i).P.a < ((Witsenhausen.Anchor.Cal.fixedBoard q).tile i).P.b`

#### E19

`CalibrationCells.fixed.sheet/∀.plan.nominal/∀.derivative/∀`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.fixedZone q → ∀ (i : Fin (10 + 1)), ∀ x ∈ Set.Icc ((Witsenhausen.Anchor.Cal.fixedBoard q).tile i).P.a ((Witsenhausen.Anchor.Cal.fixedBoard q).tile i).P.b, deriv ((Witsenhausen.Anchor.Cal.fixedBoard q).tile i).P.physical x ∈ Set.Icc 0 5e-2`

#### E20

`CalibrationCells.fixed.sheet/∀.plan.nominal/∀.width`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.fixedZone q → ∀ (i : Fin (10 + 1)), ((Witsenhausen.Anchor.Cal.fixedBoard q).tile i).P.high - ((Witsenhausen.Anchor.Cal.fixedBoard q).tile i).P.low ≤ 0.412`

#### E21

`CalibrationCells.fixed.sheet/∀.plan.actual/∀`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.fixedZone q → ∀ (i : Fin (10 + 1)), ((Witsenhausen.Anchor.Cal.fixedBoard q).tile i).c < ((Witsenhausen.Anchor.Cal.fixedBoard q).tile i).e`

#### E22

`CalibrationCells.fixed.sheet/∀.plan.adjacent/∀`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.fixedZone q → ∀ (j : Fin 10), ((Witsenhausen.Anchor.Cal.fixedBoard q).tile j.castSucc).P.b = ((Witsenhausen.Anchor.Cal.fixedBoard q).tile j.succ).P.a`

#### E23

`CalibrationCells.fixed.sheet/∀.plan.matchCut/∀`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.fixedZone q → ∀ (j : Fin 10), ((Witsenhausen.Anchor.Cal.fixedBoard q).tile j.castSucc).e = ((Witsenhausen.Anchor.Cal.fixedBoard q).tile j.succ).c`

#### E24

`CalibrationCells.fixed.sheet/∀.plan.pair/∀.box`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.fixedZone q → ∀ (j : Fin 10), if ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).rev = true then Witsenhausen.Anchor.Cal.Range ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).last ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).B.m ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).A.m (((Witsenhausen.Anchor.Cal.fixedBoard q).link j).B.P.low + -((Witsenhausen.Anchor.Cal.fixedBoard q).link j).c * ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).t) (((Witsenhausen.Anchor.Cal.fixedBoard q).link j).B.P.high + -((Witsenhausen.Anchor.Cal.fixedBoard q).link j).c * ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).t) (((Witsenhausen.Anchor.Cal.fixedBoard q).link j).A.P.low + ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).c * ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).t) (((Witsenhausen.Anchor.Cal.fixedBoard q).link j).A.P.high + ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).c * ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).t) else Witsenhausen.Anchor.Cal.Range ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).last ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).A.m ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).B.m (((Witsenhausen.Anchor.Cal.fixedBoard q).link j).A.P.low + ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).c * ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).t) (((Witsenhausen.Anchor.Cal.fixedBoard q).link j).A.P.high + ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).c * ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).t) (((Witsenhausen.Anchor.Cal.fixedBoard q).link j).B.P.low + -((Witsenhausen.Anchor.Cal.fixedBoard q).link j).c * ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).t) (((Witsenhausen.Anchor.Cal.fixedBoard q).link j).B.P.high + -((Witsenhausen.Anchor.Cal.fixedBoard q).link j).c * ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).t)`

#### E25

`CalibrationCells.fixed.sheet/∀.plan.pair/∀.ratio`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.fixedZone q → ∀ (j : Fin 10), |((Witsenhausen.Anchor.Cal.fixedBoard q).link j).t| ≤ ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).rates.cap`

#### E26

`CalibrationCells.fixed.sheet/∀.plan.pair/∀.debit`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.fixedZone q → ∀ (j : Fin 10), Witsenhausen.Anchor.Cal.debit ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).M ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).c ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).A.P.signal ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).B.P.signal ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).t ≤ ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).rates.K`

#### E27

`CalibrationCells.fixed.sheet/∀.plan.pair/∀.avgA`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.fixedZone q → ∀ (j : Fin 10), ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).sign * Witsenhausen.Anchor.Cal.avg ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).hA ∈ Set.Icc ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).rates.lowA ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).rates.highA`

#### E28

`CalibrationCells.fixed.sheet/∀.plan.pair/∀.avgB`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.fixedZone q → ∀ (j : Fin 10), ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).sign * Witsenhausen.Anchor.Cal.avg ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).hB ∈ Set.Icc ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).rates.lowB ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).rates.highB`

#### E29

`CalibrationCells.fixed.sheet/∀.plan.pair/∀.sdA`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.fixedZone q → ∀ (j : Fin 10), Witsenhausen.Anchor.Cal.sd ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).hA ≤ ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).rates.devA`

#### E30

`CalibrationCells.fixed.sheet/∀.plan.pair/∀.sdB`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.fixedZone q → ∀ (j : Fin 10), Witsenhausen.Anchor.Cal.sd ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).hB ≤ ((Witsenhausen.Anchor.Cal.fixedBoard q).link j).rates.devB`

#### E31

`CalibrationCells.fixed.sheet/∀.plan.residual/∀`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.fixedZone q → ∀ (i : Fin (10 + 1)), ∀ t ∈ Set.Ioo 0 1, |(Witsenhausen.Anchor.Cal.fixedBoard q).error i t| ≤ 2e-12`

#### E32

`CalibrationCells.fixed.sheet/∀.numeric`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.fixedZone q → ∃ (C : (Witsenhausen.Anchor.Cal.fixedBoard q).Coordinates 9) (T : Fin (10 + 1) → Witsenhausen.Anchor.Cal.Form 9) (A : Witsenhausen.Anchor.Cal.Vec 9) (B : Witsenhausen.Anchor.Cal.Vec 9), C.Valid ∧ C.Tangent 2e-12 A B ∧ C.Comparison false T 0 ∧ Witsenhausen.Anchor.Cal.fixedFloor + 106e-9 * Witsenhausen.Anchor.midpoint q.toFirst ^ 2 ≤ ∑ i : Fin (10 + 1), (Witsenhausen.Anchor.Cal.fixedBoard q).principal 2e-12 i - C.priceOfLinear A B ∧ Witsenhausen.Anchor.Cal.fixedWeights.Stiff (Witsenhausen.Anchor.Cal.fixedDelta q) (Witsenhausen.Anchor.Cal.energy C.Q C.x)`

#### E33

`CalibrationCells.final.sheet/∀.plan.nominal/∀.ordered`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.finalZone q → ∀ (i : Fin (10 + 1)), ((Witsenhausen.Anchor.Cal.movingBoard q).tile i).P.a < ((Witsenhausen.Anchor.Cal.movingBoard q).tile i).P.b`

#### E34

`CalibrationCells.final.sheet/∀.plan.nominal/∀.derivative/∀`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.finalZone q → ∀ (i : Fin (10 + 1)), ∀ x ∈ Set.Icc ((Witsenhausen.Anchor.Cal.movingBoard q).tile i).P.a ((Witsenhausen.Anchor.Cal.movingBoard q).tile i).P.b, deriv ((Witsenhausen.Anchor.Cal.movingBoard q).tile i).P.physical x ∈ Set.Icc 0 5e-2`

#### E35

`CalibrationCells.final.sheet/∀.plan.nominal/∀.width`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.finalZone q → ∀ (i : Fin (10 + 1)), ((Witsenhausen.Anchor.Cal.movingBoard q).tile i).P.high - ((Witsenhausen.Anchor.Cal.movingBoard q).tile i).P.low ≤ 0.412`

#### E36

`CalibrationCells.final.sheet/∀.plan.actual/∀`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.finalZone q → ∀ (i : Fin (10 + 1)), ((Witsenhausen.Anchor.Cal.movingBoard q).tile i).c < ((Witsenhausen.Anchor.Cal.movingBoard q).tile i).e`

#### E37

`CalibrationCells.final.sheet/∀.plan.adjacent/∀`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.finalZone q → ∀ (j : Fin 10), ((Witsenhausen.Anchor.Cal.movingBoard q).tile j.castSucc).P.b = ((Witsenhausen.Anchor.Cal.movingBoard q).tile j.succ).P.a`

#### E38

`CalibrationCells.final.sheet/∀.plan.matchCut/∀`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.finalZone q → ∀ (j : Fin 10), ((Witsenhausen.Anchor.Cal.movingBoard q).tile j.castSucc).e = ((Witsenhausen.Anchor.Cal.movingBoard q).tile j.succ).c`

#### E39

`CalibrationCells.final.sheet/∀.plan.pair/∀.box`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.finalZone q → ∀ (j : Fin 10), if ((Witsenhausen.Anchor.Cal.movingBoard q).link j).rev = true then Witsenhausen.Anchor.Cal.Range ((Witsenhausen.Anchor.Cal.movingBoard q).link j).last ((Witsenhausen.Anchor.Cal.movingBoard q).link j).B.m ((Witsenhausen.Anchor.Cal.movingBoard q).link j).A.m (((Witsenhausen.Anchor.Cal.movingBoard q).link j).B.P.low + -((Witsenhausen.Anchor.Cal.movingBoard q).link j).c * ((Witsenhausen.Anchor.Cal.movingBoard q).link j).t) (((Witsenhausen.Anchor.Cal.movingBoard q).link j).B.P.high + -((Witsenhausen.Anchor.Cal.movingBoard q).link j).c * ((Witsenhausen.Anchor.Cal.movingBoard q).link j).t) (((Witsenhausen.Anchor.Cal.movingBoard q).link j).A.P.low + ((Witsenhausen.Anchor.Cal.movingBoard q).link j).c * ((Witsenhausen.Anchor.Cal.movingBoard q).link j).t) (((Witsenhausen.Anchor.Cal.movingBoard q).link j).A.P.high + ((Witsenhausen.Anchor.Cal.movingBoard q).link j).c * ((Witsenhausen.Anchor.Cal.movingBoard q).link j).t) else Witsenhausen.Anchor.Cal.Range ((Witsenhausen.Anchor.Cal.movingBoard q).link j).last ((Witsenhausen.Anchor.Cal.movingBoard q).link j).A.m ((Witsenhausen.Anchor.Cal.movingBoard q).link j).B.m (((Witsenhausen.Anchor.Cal.movingBoard q).link j).A.P.low + ((Witsenhausen.Anchor.Cal.movingBoard q).link j).c * ((Witsenhausen.Anchor.Cal.movingBoard q).link j).t) (((Witsenhausen.Anchor.Cal.movingBoard q).link j).A.P.high + ((Witsenhausen.Anchor.Cal.movingBoard q).link j).c * ((Witsenhausen.Anchor.Cal.movingBoard q).link j).t) (((Witsenhausen.Anchor.Cal.movingBoard q).link j).B.P.low + -((Witsenhausen.Anchor.Cal.movingBoard q).link j).c * ((Witsenhausen.Anchor.Cal.movingBoard q).link j).t) (((Witsenhausen.Anchor.Cal.movingBoard q).link j).B.P.high + -((Witsenhausen.Anchor.Cal.movingBoard q).link j).c * ((Witsenhausen.Anchor.Cal.movingBoard q).link j).t)`

#### E40

`CalibrationCells.final.sheet/∀.plan.pair/∀.ratio`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.finalZone q → ∀ (j : Fin 10), |((Witsenhausen.Anchor.Cal.movingBoard q).link j).t| ≤ ((Witsenhausen.Anchor.Cal.movingBoard q).link j).rates.cap`

#### E41

`CalibrationCells.final.sheet/∀.plan.pair/∀.debit`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.finalZone q → ∀ (j : Fin 10), Witsenhausen.Anchor.Cal.debit ((Witsenhausen.Anchor.Cal.movingBoard q).link j).M ((Witsenhausen.Anchor.Cal.movingBoard q).link j).c ((Witsenhausen.Anchor.Cal.movingBoard q).link j).A.P.signal ((Witsenhausen.Anchor.Cal.movingBoard q).link j).B.P.signal ((Witsenhausen.Anchor.Cal.movingBoard q).link j).t ≤ ((Witsenhausen.Anchor.Cal.movingBoard q).link j).rates.K`

#### E42

`CalibrationCells.final.sheet/∀.plan.pair/∀.avgA`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.finalZone q → ∀ (j : Fin 10), ((Witsenhausen.Anchor.Cal.movingBoard q).link j).sign * Witsenhausen.Anchor.Cal.avg ((Witsenhausen.Anchor.Cal.movingBoard q).link j).hA ∈ Set.Icc ((Witsenhausen.Anchor.Cal.movingBoard q).link j).rates.lowA ((Witsenhausen.Anchor.Cal.movingBoard q).link j).rates.highA`

#### E43

`CalibrationCells.final.sheet/∀.plan.pair/∀.avgB`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.finalZone q → ∀ (j : Fin 10), ((Witsenhausen.Anchor.Cal.movingBoard q).link j).sign * Witsenhausen.Anchor.Cal.avg ((Witsenhausen.Anchor.Cal.movingBoard q).link j).hB ∈ Set.Icc ((Witsenhausen.Anchor.Cal.movingBoard q).link j).rates.lowB ((Witsenhausen.Anchor.Cal.movingBoard q).link j).rates.highB`

#### E44

`CalibrationCells.final.sheet/∀.plan.pair/∀.sdA`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.finalZone q → ∀ (j : Fin 10), Witsenhausen.Anchor.Cal.sd ((Witsenhausen.Anchor.Cal.movingBoard q).link j).hA ≤ ((Witsenhausen.Anchor.Cal.movingBoard q).link j).rates.devA`

#### E45

`CalibrationCells.final.sheet/∀.plan.pair/∀.sdB`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.finalZone q → ∀ (j : Fin 10), Witsenhausen.Anchor.Cal.sd ((Witsenhausen.Anchor.Cal.movingBoard q).link j).hB ≤ ((Witsenhausen.Anchor.Cal.movingBoard q).link j).rates.devB`

#### E46

`CalibrationCells.final.sheet/∀.plan.residual/∀`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.finalZone q → ∀ (i : Fin (10 + 1)), ∀ t ∈ Set.Ioo 0 1, |(Witsenhausen.Anchor.Cal.movingBoard q).error i t| ≤ 3e-14`

#### E47

`CalibrationCells.final.sheet/∀.numeric`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.finalZone q → ∃ (C : (Witsenhausen.Anchor.Cal.movingBoard q).Coordinates 9) (T : Fin (10 + 1) → Witsenhausen.Anchor.Cal.Form 9) (A : Witsenhausen.Anchor.Cal.Vec 9) (B : Witsenhausen.Anchor.Cal.Vec 9), C.Valid ∧ C.Tangent 3e-14 A B ∧ C.Comparison true T (Witsenhausen.Anchor.Cal.Board.endCost Witsenhausen.Anchor.Cal.Endpoint.final q.h) ∧ Witsenhausen.Anchor.Cal.finalBase + 106e-9 * Witsenhausen.Anchor.midpoint q.toFirst ^ 2 ≤ ∑ i : Fin (10 + 1), (Witsenhausen.Anchor.Cal.movingBoard q).principal 3e-14 i - C.priceOfLinear A B ∧ Witsenhausen.Anchor.Cal.finalWeights.Stiff (Witsenhausen.Anchor.Cal.finalDelta q) (Witsenhausen.Anchor.Cal.energy C.Q C.x)`

#### E48

`CalibrationCells.final.ends/∀.left`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.finalZone q → ((Witsenhausen.Anchor.Cal.movingBoard q).tile 0).P.a = -Witsenhausen.Anchor.Cal.Endpoint.final.x`

#### E49

`CalibrationCells.final.ends/∀.right`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.finalZone q → ((Witsenhausen.Anchor.Cal.movingBoard q).tile (Fin.last 10)).P.b = Witsenhausen.Anchor.Cal.Endpoint.final.x`

#### E50

`CalibrationCells.final.ends/∀.l`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.finalZone q → ((Witsenhausen.Anchor.Cal.movingBoard q).tile 0).c = -q.h true`

#### E51

`CalibrationCells.final.ends/∀.r`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.finalZone q → ((Witsenhausen.Anchor.Cal.movingBoard q).tile (Fin.last 10)).e = q.h false`

#### E52

`CalibrationCells.final.ends/∀.lower/∀`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.finalZone q → ∀ z ∈ Set.uIcc Witsenhausen.Anchor.Cal.Endpoint.final.x (q.h true), |(z - -((Witsenhausen.Anchor.Cal.movingBoard q).tile 0).P.signal 0) ^ 2 / 25 + (Witsenhausen.Anchor.Cal.movingBoard q).risk 0 0 - ((z - Witsenhausen.Anchor.Cal.Endpoint.final.b) ^ 2 / 25 + Witsenhausen.Anchor.Cal.Endpoint.final.risk)| + (Witsenhausen.Anchor.Cal.movingBoard q).drag 3e-14 0 ≤ Witsenhausen.Anchor.Cal.Endpoint.final.rate (Witsenhausen.Anchor.midpoint q.toFirst)`

#### E53

`CalibrationCells.final.ends/∀.upper/∀`

`∀ (q : Witsenhausen.Anchor.Six), Witsenhausen.Anchor.Cal.finalZone q → ∀ z ∈ Set.uIcc Witsenhausen.Anchor.Cal.Endpoint.final.x (q.h false), |(z - ((Witsenhausen.Anchor.Cal.movingBoard q).tile (Fin.last 10)).P.signal 1) ^ 2 / 25 + (Witsenhausen.Anchor.Cal.movingBoard q).risk (Fin.last 10) 1 - ((z - Witsenhausen.Anchor.Cal.Endpoint.final.b) ^ 2 / 25 + Witsenhausen.Anchor.Cal.Endpoint.final.risk)| + (Witsenhausen.Anchor.Cal.movingBoard q).drag 3e-14 (Fin.last 10) ≤ Witsenhausen.Anchor.Cal.Endpoint.final.rate (Witsenhausen.Anchor.midpoint q.toFirst)`

#### E54

`CalibrationCells.final.mean/∀`

`∀ (q : Witsenhausen.Anchor.Six), |Witsenhausen.Anchor.midpoint q.toFirst| < 168175e-9 → ∀ (l : Bool), |(Witsenhausen.Anchor.Cal.movingBoard q).target l - 35.89975556| ≤ 3e-9 + 1.27 * |Witsenhausen.Anchor.midpoint q.toFirst|`

#### E55

`CalibrationCells.triples.total/∀`

`∀ (i : Witsenhausen.Anchor.Triple.Index), ∃ (price : Witsenhausen.Anchor.Triple.Node → ℝ), Witsenhausen.Anchor.Triple.part i ≤ ∑ k : Witsenhausen.Anchor.Triple.Node, Witsenhausen.Anchor.Triple.weight * price k ∧ ∀ (k : Witsenhausen.Anchor.Triple.Node) (a b c x y z : ℝ), Witsenhausen.Anchor.Triple.Observation (Witsenhausen.Anchor.Triple.left i) (Witsenhausen.Anchor.Triple.location i k) a x → Witsenhausen.Anchor.Triple.Observation (Witsenhausen.Anchor.Triple.middle i) (Witsenhausen.Anchor.Triple.location i k) b y → Witsenhausen.Anchor.Triple.Observation (Witsenhausen.Anchor.Triple.right i) (Witsenhausen.Anchor.Triple.location i k) c z → price k ≤ Witsenhausen.Anchor.Triple.sample a b c (y - x) (z - y)`

#### E56

`CalibrationCells.strip.binary.left.test/∀`

`∀ (M l r u v t a : ℝ), 0 < M → l ≤ r → u ≤ v → Witsenhausen.Anchor.Binary.Fits Witsenhausen.Anchor.Binary.earlier M l r u v → Witsenhausen.Anchor.Binary.Pivot M l r u v t a → ∫⁻ (z : ℝ), ⨆ (x : { x : ℝ // Witsenhausen.Anchor.Binary.score l r u v t a z x }), ENNReal.ofReal (-↑x) ∂Witsenhausen.Anchor.noise < ∫⁻ (z : ℝ), ⨅ (x : { x : ℝ // Witsenhausen.Anchor.Binary.score l r u v t a z x }), ENNReal.ofReal ↑x ∂Witsenhausen.Anchor.noise`

#### E57

`CalibrationCells.strip.binary.right.test/∀`

`∀ (M l r u v t a : ℝ), 0 < M → l ≤ r → u ≤ v → Witsenhausen.Anchor.Binary.Fits Witsenhausen.Anchor.Binary.reflected M l r u v → Witsenhausen.Anchor.Binary.Pivot M l r u v t a → ∫⁻ (z : ℝ), ⨆ (x : { x : ℝ // Witsenhausen.Anchor.Binary.score l r u v t a z x }), ENNReal.ofReal (-↑x) ∂Witsenhausen.Anchor.noise < ∫⁻ (z : ℝ), ⨅ (x : { x : ℝ // Witsenhausen.Anchor.Binary.score l r u v t a z x }), ENNReal.ofReal ↑x ∂Witsenhausen.Anchor.noise`

#### E58

`CalibrationCells.strip.cells/∀`

`∀ (i : Witsenhausen.Anchor.StripPrice.Index), ∃ (v : ℝ) (p : ℝ) (k : ℝ), Witsenhausen.Anchor.StripPrice.Cell i v p k`

#### F01

`CoreCells.exclusion/∀`

`∀ (j : ℤ), 165119 ≤ j → j < 165608 → ∃ (v : ℝ), Witsenhausen.Anchor.EndGap.Cell (Witsenhausen.Anchor.EndGap.leftEnd j) (Witsenhausen.Anchor.EndGap.rightEnd j) v`

#### F02

`CoreCells.start.tube/∀`

`∀ (t : Witsenhausen.Anchor.Panel.Edges), Witsenhausen.Anchor.Panel.Starting t → ∀ (l : Bool) (i : Witsenhausen.Anchor.Reference.Index) (x u : ℝ), x ∈ Set.Icc (Witsenhausen.Anchor.Panel.low t l i) (t l i) → Witsenhausen.Anchor.Panel.Offset t l i x u → |u - Witsenhausen.Anchor.Panel.phaseAt t l - Witsenhausen.Anchor.Panel.center i| ≤ 0.35`

#### F03

`CoreCells.start.base/∀`

`∀ (i : Witsenhausen.Anchor.Reference.Index), ∀ x ∈ Set.Icc (Witsenhausen.Anchor.Reference.prev i 0) (Witsenhausen.Anchor.Reference.base i), |4e-2 * (Witsenhausen.Anchor.Reference.signal i 0 x - x) + Witsenhausen.Anchor.Panel.fixedGrad (Witsenhausen.Anchor.Reference.signal i 0 x)| ≤ 1e-14`

#### F04

`CoreCells.start.slope/∀`

`∀ (i : Witsenhausen.Anchor.Reference.Index) (x v : ℝ), x ∈ Set.Icc (Witsenhausen.Anchor.Reference.prev i 0) (Witsenhausen.Anchor.Reference.base i) → |v - Witsenhausen.Anchor.Panel.center i| ≤ 0.35 → 1.1 * |v - Witsenhausen.Anchor.Reference.signal i 0 x| ≤ |4e-2 * (v - Witsenhausen.Anchor.Reference.signal i 0 x) + (Witsenhausen.Anchor.Panel.fixedGrad v - Witsenhausen.Anchor.Panel.fixedGrad (Witsenhausen.Anchor.Reference.signal i 0 x))|`

#### F05

`CoreCells.start.price/∀`

`∀ (t : Witsenhausen.Anchor.Panel.Edges), Witsenhausen.Anchor.Panel.Starting t → ∀ (l : Bool) (i : Witsenhausen.Anchor.Reference.Index) (x u w : ℝ), x ∈ Set.Icc (Witsenhausen.Anchor.Panel.low t l i) (t l i) → Witsenhausen.Anchor.Panel.Offset t l i x u → Witsenhausen.Anchor.Panel.firstIntegral t l u w → |w - Witsenhausen.Anchor.Panel.fixedGrad (u - Witsenhausen.Anchor.Panel.phaseAt t l)| ≤ Witsenhausen.Anchor.Panel.direct i`

#### F06

`CoreCells.shrink.axes.scale`

`s.model.tiltCuts 0 = 1`

#### F07

`CoreCells.shrink.axes.positive/∀`

`∀ (s : Witsenhausen.Anchor.Panel.Site), s.Valid → 0 < Witsenhausen.Anchor.Panel.diag s`

#### F08

`CoreCells.shrink.axes.bounded/∀`

`∀ (s : Witsenhausen.Anchor.Panel.Site), s.Valid → |s✝.model.axis s| ≤ s✝.model.tangent s.row`

#### F09

`CoreCells.shrink.axes.nonneg/∀`

`∀ (i : Witsenhausen.Anchor.CentralNorm.Inner), 0 ≤ s.model.tangent i`

#### F10

`CoreCells.shrink.axes.total/∀`

`∀ (i : Witsenhausen.Anchor.CentralNorm.Inner), Witsenhausen.Anchor.CentralNorm.weight (Fin.castSucc i) + Witsenhausen.Anchor.CentralNorm.weight 16 * s.model.tangent i ≤ Witsenhausen.Anchor.CentralNorm.net i`

#### F11

`CoreCells.shrink.identities.phase`

`Matrix.vecMul s.inverse.phase (Witsenhausen.Anchor.Panel.Inverse.antisymmetric s.model) = Witsenhausen.Anchor.Panel.Inverse.centerEntry`

#### F12

`CoreCells.shrink.identities.row/∀`

`∀ (f : Witsenhausen.Anchor.Panel.Feature), Matrix.vecMul (s.inverse.row f) (Witsenhausen.Anchor.Panel.Inverse.transition s.model) = Witsenhausen.Anchor.Panel.Inverse.axisRow s.model f`

#### F13

`CoreCells.shrink.initial`

`s.boxes 0 = Witsenhausen.Anchor.Panel.firstBox s.model`

#### F14

`CoreCells.shrink.steps/∀.rows/∀`

`∀ (j : Fin 12) (s : Witsenhausen.Anchor.Panel.Site), s.Valid → ∃ (c : ℝ) (d : ℝ), ∀ (t u : Witsenhausen.Anchor.Panel.Edges), Witsenhausen.Anchor.Panel.Endpoints s✝.model (Witsenhausen.Anchor.Panel.absolute (s✝.boxes j.castSucc)) t u → ∀ (M : Witsenhausen.Anchor.Panel.Moments) (l : Bool) (v w : Witsenhausen.Anchor.Panel.Pair), Witsenhausen.Anchor.Panel.sitePair s✝.model (Witsenhausen.Anchor.Panel.absolute (s✝.boxes j.castSucc)) t u l s v w → (∀ (y : ℝ), ∃ (z : ℝ), Witsenhausen.Anchor.Panel.possible s✝.model (Witsenhausen.Anchor.Panel.absolute (s✝.boxes j.castSucc)) t u M l s v w y z) → ∀ (z : ℝ), Witsenhausen.Anchor.Quad.Hull Witsenhausen.Anchor.noise (Witsenhausen.Anchor.Panel.possible s✝.model (Witsenhausen.Anchor.Panel.absolute (s✝.boxes j.castSucc)) t u M l s v w) z → |Witsenhausen.Anchor.Panel.residual s✝.model (Witsenhausen.Anchor.Panel.absolute (s✝.boxes j.castSucc)) t u M l s v w z| ≤ (s✝.rates j).ordinary s.row ∧ |Witsenhausen.Anchor.Panel.residual s✝.model (Witsenhausen.Anchor.Panel.absolute (s✝.boxes j.castSucc)) t u M l s v w z - Witsenhausen.Anchor.Panel.evenPart (Witsenhausen.Anchor.Panel.absolute (s✝.boxes j.castSucc)).two c d (Witsenhausen.Anchor.Panel.phaseAt t l) (Witsenhausen.Anchor.Panel.phaseAt u l)| ≤ (s✝.rates j).phase s.row`

#### F15

`CoreCells.shrink.steps/∀.prices.phase`

`∀ (j : Fin 12), Witsenhausen.Anchor.Panel.Inverse.phasePrice s.inverse (s.rates j) ≤ (s.results j).angle`

#### F16

`CoreCells.shrink.steps/∀.prices.cut/∀`

`∀ (j : Fin 12) (l : Bool) (j_1 : Fin 5), Witsenhausen.Anchor.Panel.Inverse.radius s.inverse (s.rates j) (l, Sum.inr j_1) ≤ (s.results j).rad (Witsenhausen.Anchor.CentralNorm.cutRow j_1)`

#### F17

`CoreCells.shrink.steps/∀.prices.profile/∀`

`∀ (j : Fin 12) (l : Bool) (i : Witsenhausen.Anchor.Reference.Index) (r : Bool), ∀ z ∈ Set.Icc 0 1, Witsenhausen.Anchor.Panel.Inverse.bound s.inverse (s.rates j) (s.boxes j.castSucc).edge l i r z + (s.rates j).ordinary (Witsenhausen.Anchor.Panel.Site.face i r z).row ≤ Witsenhausen.Anchor.Panel.diag (Witsenhausen.Anchor.Panel.Site.face i r z) * (s.results j).rad (Witsenhausen.Anchor.Panel.Site.face i r z).row`

#### F18

`CoreCells.shrink.steps/∀.phase`

`∀ (j : Fin 12), min (s.boxes j.castSucc).angle (s.results j).angle ≤ (s.boxes j.succ).angle`

#### F19

`CoreCells.shrink.steps/∀.edge`

`∀ (j : Fin 12), (s.boxes j.castSucc).edge ≤ (s.boxes j.succ).edge`

#### F20

`CoreCells.shrink.steps/∀.offset/∀`

`∀ (j : Fin 12) (i : Witsenhausen.Anchor.CentralNorm.Inner), min ((s.boxes j.castSucc).off i) ((s.results j).rad i) ≤ (s.boxes j.succ).off i`

#### F21

`CoreCells.shrink.steps/∀.raw/∀`

`∀ (j : Fin 12) (i : Witsenhausen.Anchor.CentralNorm.Inner), min ((s.boxes j.castSucc).raw i) ((s.results j).rad i + (s.boxes j.succ).angle * s.model.tangent i) ≤ (s.boxes j.succ).raw i`

#### F22

`CoreCells.shrink.phase`

`s.finish.angle < 457e-10`

#### F23

`CoreCells.shrink.shapes/∀`

`∀ (i : Witsenhausen.Anchor.Reference.Index), ∀ x ∈ Set.Icc (Witsenhausen.Anchor.Reference.prev i 0) (Witsenhausen.Anchor.Reference.base i), s.finish.raw (Witsenhausen.Anchor.CentralNorm.shapeRow i x) ≤ Witsenhausen.Anchor.profileRadius i x`

#### F24

`CoreCells.shrink.cuts/∀`

`∀ (i : Fin 5), s.finish.raw (Witsenhausen.Anchor.CentralNorm.cutRow i) ≤ Witsenhausen.Anchor.cutRadius i.castSucc`

#### F25

`CoreCells.shrink.fifth`

`s.finish.raw (Witsenhausen.Anchor.CentralNorm.cutRow 4) < 36e-6`

#### F26

`CoreCells.shrink.entry`

`s.finish.raw (Witsenhausen.Anchor.CentralNorm.shapeRow 5 (Witsenhausen.Anchor.Reference.prev 5 0)) ≤ 99e-6`

#### F27

`CoreCells.secant.tests/∀/∀`

`∀ (t : ℝ), 0 < t → ∀ (s : Witsenhausen.Anchor.Panel.Site), s.Valid → ∃ (c : ℝ) (d : ℝ), ∀ (t_1 u : Witsenhausen.Anchor.Panel.Edges), Witsenhausen.Anchor.Panel.Endpoints s✝.model (Witsenhausen.Anchor.Panel.sec s✝ t) t_1 u → ∀ (M : Witsenhausen.Anchor.Panel.Moments) (l : Bool) (v w : Witsenhausen.Anchor.Panel.Pair), Witsenhausen.Anchor.Panel.sitePair s✝.model (Witsenhausen.Anchor.Panel.sec s✝ t) t_1 u l s v w → (∀ (y : ℝ), ∃ (z : ℝ), Witsenhausen.Anchor.Panel.possible s✝.model (Witsenhausen.Anchor.Panel.sec s✝ t) t_1 u M l s v w y z) → ∀ (z : ℝ), Witsenhausen.Anchor.Quad.Hull Witsenhausen.Anchor.noise (Witsenhausen.Anchor.Panel.possible s✝.model (Witsenhausen.Anchor.Panel.sec s✝ t) t_1 u M l s v w) z → |Witsenhausen.Anchor.Panel.residual s✝.model (Witsenhausen.Anchor.Panel.sec s✝ t) t_1 u M l s v w z| ≤ (R.times t).ordinary s.row ∧ |Witsenhausen.Anchor.Panel.residual s✝.model (Witsenhausen.Anchor.Panel.sec s✝ t) t_1 u M l s v w z - Witsenhausen.Anchor.Panel.evenPart (Witsenhausen.Anchor.Panel.sec s✝ t).two c d (Witsenhausen.Anchor.Panel.phaseAt t_1 l) (Witsenhausen.Anchor.Panel.phaseAt u l)| ≤ (R.times t).phase s.row`

#### F28

`CoreCells.secant.prices.phase`

`Witsenhausen.Anchor.Panel.Inverse.phasePrice s.inverse R ≤ (Witsenhausen.Anchor.Panel.output 1).angle`

#### F29

`CoreCells.secant.prices.cut/∀`

`∀ (l : Bool) (j : Fin 5), Witsenhausen.Anchor.Panel.Inverse.radius s.inverse R (l, Sum.inr j) ≤ (Witsenhausen.Anchor.Panel.output 1).rad (Witsenhausen.Anchor.CentralNorm.cutRow j)`

#### F30

`CoreCells.secant.prices.profile/∀`

`∀ (l : Bool) (i : Witsenhausen.Anchor.Reference.Index) (r : Bool), ∀ z ∈ Set.Icc 0 1, Witsenhausen.Anchor.Panel.Inverse.bound s.inverse R 0.743 l i r z + R.ordinary (Witsenhausen.Anchor.Panel.Site.face i r z).row ≤ Witsenhausen.Anchor.Panel.diag (Witsenhausen.Anchor.Panel.Site.face i r z) * (Witsenhausen.Anchor.Panel.output 1).rad (Witsenhausen.Anchor.Panel.Site.face i r z).row`

#### G01

`LateralCells.rows.one/∀`

`∀ (c : Witsenhausen.Anchor.Lateral.Ribbon.Single.Test), ∑ n ∈ Finset.range 576, c.cost n + 1e-8 ≤ c.ceiling`

#### G02

`LateralCells.rows.two.floor/∀`

`∀ (D c u : ℝ), 8.4 ≤ D → c ∈ Set.Icc 2.54 (0.38 * D) → u ∈ Set.Icc 0 (0.107 * D) → ∀ (J : ℝ), Witsenhausen.Anchor.Lateral.Ribbon.Nearby.WeightSupport D c u J → J ∈ Set.Icc 0.64 1.15`

#### G03

`LateralCells.rows.two.tests/∀.l.weight`

`∀ (D c u : ℝ), 8.4 ≤ D → c ∈ Set.Icc 2.54 (0.38 * D) → u ∈ Set.Icc 0 (0.107 * D) → ∀ (a : Witsenhausen.Anchor.Lateral.Ribbon.Nearby.Axis) (p q : Witsenhausen.Anchor.Lateral.Ribbon.Packet), Witsenhausen.Anchor.Lateral.Ribbon.Nearby.Support D c u a p q → p.j ∈ Set.Icc 0.65 1.01`

#### G04

`LateralCells.rows.two.tests/∀.l.omega`

`∀ (D c u : ℝ), 8.4 ≤ D → c ∈ Set.Icc 2.54 (0.38 * D) → u ∈ Set.Icc 0 (0.107 * D) → ∀ (a : Witsenhausen.Anchor.Lateral.Ribbon.Nearby.Axis) (p q : Witsenhausen.Anchor.Lateral.Ribbon.Packet), Witsenhausen.Anchor.Lateral.Ribbon.Nearby.Support D c u a p q → p.omega ∈ Set.Icc (-4e-3) 0.44`

#### G05

`LateralCells.rows.two.tests/∀.l.slope`

`∀ (D c u : ℝ), 8.4 ≤ D → c ∈ Set.Icc 2.54 (0.38 * D) → u ∈ Set.Icc 0 (0.107 * D) → ∀ (a : Witsenhausen.Anchor.Lateral.Ribbon.Nearby.Axis) (p q : Witsenhausen.Anchor.Lateral.Ribbon.Packet), Witsenhausen.Anchor.Lateral.Ribbon.Nearby.Support D c u a p q → p.p ∈ Set.Icc (-1e-2) 0.46`

#### G06

`LateralCells.rows.two.tests/∀.r`

`∀ (D c u : ℝ), 8.4 ≤ D → c ∈ Set.Icc 2.54 (0.38 * D) → u ∈ Set.Icc 0 (0.107 * D) → ∀ (a : Witsenhausen.Anchor.Lateral.Ribbon.Nearby.Axis) (p q : Witsenhausen.Anchor.Lateral.Ribbon.Packet), Witsenhausen.Anchor.Lateral.Ribbon.Nearby.Support D c u a p q → match a with | Witsenhausen.Anchor.Lateral.Ribbon.Nearby.Axis.crossing => q.j / p.j ∈ Set.Icc (-7e-2) 3e-2 ∧ p.domega q ∈ Set.Icc (-0.17) 3e-3 ∧ q.p ∈ Set.Icc (-1e-2) 0.14 | Witsenhausen.Anchor.Lateral.Ribbon.Nearby.Axis.spacing => q.j / p.j ∈ Set.Icc (-1e-2) 0.47 ∧ p.domega q ∈ Set.Icc (-0.19) 15e-3 ∧ q.p ∈ Set.Icc (-1.02) 1e-2 | Witsenhausen.Anchor.Lateral.Ribbon.Nearby.Axis.shape => |q.j / p.j| ≤ 6.1 / D ∧ |p.domega q| ≤ 4.4 / D ∧ |q.p| ≤ 3.9 / D`

#### H01

`ValueCells.first.reference`

`Witsenhausen.Anchor.reference13 ≤ Witsenhausen.Anchor.Frozen.small.base`

#### H02

`ValueCells.first.price/∀.width/∀`

`∀ (X : Witsenhausen.Anchor.Frozen.Layout 6), Witsenhausen.Anchor.Frozen.narrow.accepts X → Witsenhausen.Anchor.Frozen.valid X.cuts Witsenhausen.Anchor.Frozen.small.R → ∀ (i : Witsenhausen.Anchor.Frozen.Slot 6), ∀ x ∈ Witsenhausen.Anchor.Frozen.part X.cuts Witsenhausen.Anchor.Frozen.small.R i, ∀ (u : ℝ), X.box Witsenhausen.Anchor.Frozen.small.R i x u → |u| ≤ 46`

#### H03

`ValueCells.first.price/∀.gradient/∀`

`∀ (X : Witsenhausen.Anchor.Frozen.Layout 6), Witsenhausen.Anchor.Frozen.narrow.accepts X → Witsenhausen.Anchor.Frozen.valid X.cuts Witsenhausen.Anchor.Frozen.small.R → ∀ (i : Witsenhausen.Anchor.Frozen.Slot 6), 0 ≤ r.G i`

#### H04

`ValueCells.first.price/∀.quadratic/∀`

`∀ (X : Witsenhausen.Anchor.Frozen.Layout 6), Witsenhausen.Anchor.Frozen.narrow.accepts X → Witsenhausen.Anchor.Frozen.valid X.cuts Witsenhausen.Anchor.Frozen.small.R → ∀ (i : Witsenhausen.Anchor.Frozen.Slot 6), ∀ x ∈ Witsenhausen.Anchor.Frozen.part X.cuts Witsenhausen.Anchor.Frozen.small.R i, ∀ (u : ℝ), X.box Witsenhausen.Anchor.Frozen.small.R i x u → (u - Witsenhausen.Anchor.Frozen.small.curve i x) ^ 2 ≤ Witsenhausen.Anchor.Frozen.small.score r i x u`

#### H05

`ValueCells.first.price/∀.charge/∀`

`∀ (X : Witsenhausen.Anchor.Frozen.Layout 6), Witsenhausen.Anchor.Frozen.narrow.accepts X → Witsenhausen.Anchor.Frozen.valid X.cuts Witsenhausen.Anchor.Frozen.small.R → ∀ (i : Witsenhausen.Anchor.Frozen.Slot 6), r.G i * √(Witsenhausen.Anchor.source.real (Witsenhausen.Anchor.Frozen.part X.cuts Witsenhausen.Anchor.Frozen.small.R i)) ≤ r.debit i`

#### H06

`ValueCells.first.price/∀.slopes/∀`

`∀ (X : Witsenhausen.Anchor.Frozen.Layout 6), Witsenhausen.Anchor.Frozen.narrow.accepts X → Witsenhausen.Anchor.Frozen.valid X.cuts Witsenhausen.Anchor.Frozen.small.R → ∀ (k : Fin 6), 0 < r.c k`

#### H07

`ValueCells.first.price/∀.ties/∀`

`∀ (X : Witsenhausen.Anchor.Frozen.Layout 6), Witsenhausen.Anchor.Frozen.narrow.accepts X → Witsenhausen.Anchor.Frozen.valid X.cuts Witsenhausen.Anchor.Frozen.small.R → ∀ (k : Fin 6), |Witsenhausen.Anchor.Frozen.small.fee k (Witsenhausen.Anchor.Frozen.small.cuts k)| ≤ 2 * r.H k`

#### H08

`ValueCells.first.price/∀.steep/∀`

`∀ (X : Witsenhausen.Anchor.Frozen.Layout 6), Witsenhausen.Anchor.Frozen.narrow.accepts X → Witsenhausen.Anchor.Frozen.valid X.cuts Witsenhausen.Anchor.Frozen.small.R → ∀ (k : Fin 6), ∀ z ∈ Set.uIcc (Witsenhausen.Anchor.Frozen.small.cuts k) (X.cuts k), 2 * r.c k * Witsenhausen.Anchor.sourcePDF z ≤ deriv (Witsenhausen.Anchor.Frozen.small.fee k) z`

#### H09

`ValueCells.first.matrix/∀`

`∀ (X : Witsenhausen.Anchor.Frozen.Layout 6), Witsenhausen.Anchor.Frozen.narrow.accepts X → Witsenhausen.Anchor.Frozen.valid X.cuts Witsenhausen.Anchor.Frozen.small.R → ∃ (C : Fin (60 * 384) → Witsenhausen.Anchor.Frozen.Column 6), (∀ (j : Fin (60 * 384)), Witsenhausen.Anchor.Frozen.ColumnTests Witsenhausen.Anchor.Frozen.small X r j (C j)) ∧ ∀ (i k : Fin (6 + 1 + 6)), ∑ j : Fin (60 * 384), (C j).Z r Witsenhausen.Anchor.Frozen.small.h i * (C j).Z r Witsenhausen.Anchor.Frozen.small.h k ≤ M i k`

#### H10

`ValueCells.first.rows`

`∃ (w : Witsenhausen.Anchor.Frozen.Weights M 1e-2), 2 * Witsenhausen.Anchor.Frozen.allowance r.linear w.c < 612e-29`

#### H11

`ValueCells.coordinates.fifth`

`∃ (w : Witsenhausen.Anchor.Frozen.Weights M 0), Witsenhausen.Anchor.Frozen.coordinateCap r w.c (Witsenhausen.Anchor.Frozen.cutIndex 4) < 439e-8 * √(r.c 4) * Witsenhausen.Anchor.sourcePDF (Witsenhausen.Anchor.Reference.base 4 + 4e-5)`

#### H12

`ValueCells.coordinates.sixth`

`∃ (w : Witsenhausen.Anchor.Frozen.Weights M 0), Witsenhausen.Anchor.Frozen.coordinateCap r w.c (Witsenhausen.Anchor.Frozen.cutIndex 5) < 2823e-6 * √(r.c 5) * Witsenhausen.Anchor.sourcePDF 40.432`

#### H13

`ValueCells.coordinates.profile`

`∃ (w : Witsenhausen.Anchor.Frozen.Weights M 0), ∀ (t : ℝ), |t - 40.371663097874120| < 2823e-6 → let v := Witsenhausen.Anchor.Frozen.release t (Witsenhausen.Anchor.Frozen.coordinateCap r w.c Witsenhausen.Anchor.Frozen.lastIndex); 44.57489 < Witsenhausen.Anchor.Frozen.small.curve 6 t - v ∧ Witsenhausen.Anchor.Frozen.small.curve 6 t + v < 44.60836`

#### H14

`ValueCells.excluded.excluded/∀`

`∀ s ∈ Set.Icc 40.36884 40.37449, ∀ t ∈ Set.Icc 47.55 55.4, ∀ B ∈ Set.Icc 44.57489 44.60836, ∀ d ∈ Set.Icc 8.4 12.125, B + d - t ∈ Set.Icc (0.41 * d) (0.55 * d) → Witsenhausen.Anchor.crossing s t d ∈ Set.Icc 2.6 (0.38 * d) → Witsenhausen.Anchor.SeventhTest.missed d t → 8e-2 * (B + d - t) < Witsenhausen.Anchor.SeventhTest.Window.avg (Witsenhausen.Anchor.SeventhTest.Window.smallForce d (Witsenhausen.Anchor.crossing s t d)) - 1e-3 ∨ Witsenhausen.Anchor.SeventhTest.Window.avg (Witsenhausen.Anchor.SeventhTest.Window.bigForce d (Witsenhausen.Anchor.crossing s t d)) + 1e-3 < 8e-2 * (B + d - t) ∨ Witsenhausen.Anchor.SeventhTest.incomingHi t < (B + d - t) ^ 2 / 25 - Witsenhausen.Anchor.SeventhTest.shift t + Witsenhausen.Anchor.SeventhTest.Window.avg (Witsenhausen.Anchor.SeventhTest.Window.smallPrice d (Witsenhausen.Anchor.crossing s t d)) - 1e-3 ∨ (B + d - t) ^ 2 / 25 - Witsenhausen.Anchor.SeventhTest.shift t + Witsenhausen.Anchor.SeventhTest.Window.avg (Witsenhausen.Anchor.SeventhTest.Window.bigPrice d (Witsenhausen.Anchor.crossing s t d)) + 1e-3 < Witsenhausen.Anchor.SeventhTest.incomingLo t`

#### H15

`ValueCells.second.reference`

`Witsenhausen.Anchor.reference15 - 2e-52 ≤ Witsenhausen.Anchor.Frozen.large.base`

#### H16

`ValueCells.second.price/∀.width/∀`

`∀ (X : Witsenhausen.Anchor.Frozen.Layout 7), Witsenhausen.Anchor.Frozen.wider.accepts X → Witsenhausen.Anchor.Frozen.valid X.cuts Witsenhausen.Anchor.Frozen.large.R → ∀ (i : Witsenhausen.Anchor.Frozen.Slot 7), ∀ x ∈ Witsenhausen.Anchor.Frozen.part X.cuts Witsenhausen.Anchor.Frozen.large.R i, ∀ (u : ℝ), X.box Witsenhausen.Anchor.Frozen.large.R i x u → |u| ≤ 55`

#### H17

`ValueCells.second.price/∀.gradient/∀`

`∀ (X : Witsenhausen.Anchor.Frozen.Layout 7), Witsenhausen.Anchor.Frozen.wider.accepts X → Witsenhausen.Anchor.Frozen.valid X.cuts Witsenhausen.Anchor.Frozen.large.R → ∀ (i : Witsenhausen.Anchor.Frozen.Slot 7), 0 ≤ t.G i`

#### H18

`ValueCells.second.price/∀.quadratic/∀`

`∀ (X : Witsenhausen.Anchor.Frozen.Layout 7), Witsenhausen.Anchor.Frozen.wider.accepts X → Witsenhausen.Anchor.Frozen.valid X.cuts Witsenhausen.Anchor.Frozen.large.R → ∀ (i : Witsenhausen.Anchor.Frozen.Slot 7), ∀ x ∈ Witsenhausen.Anchor.Frozen.part X.cuts Witsenhausen.Anchor.Frozen.large.R i, ∀ (u : ℝ), X.box Witsenhausen.Anchor.Frozen.large.R i x u → (u - Witsenhausen.Anchor.Frozen.large.curve i x) ^ 2 ≤ Witsenhausen.Anchor.Frozen.large.score t i x u`

#### H19

`ValueCells.second.price/∀.charge/∀`

`∀ (X : Witsenhausen.Anchor.Frozen.Layout 7), Witsenhausen.Anchor.Frozen.wider.accepts X → Witsenhausen.Anchor.Frozen.valid X.cuts Witsenhausen.Anchor.Frozen.large.R → ∀ (i : Witsenhausen.Anchor.Frozen.Slot 7), t.G i * √(Witsenhausen.Anchor.source.real (Witsenhausen.Anchor.Frozen.part X.cuts Witsenhausen.Anchor.Frozen.large.R i)) ≤ t.debit i`

#### H20

`ValueCells.second.price/∀.slopes/∀`

`∀ (X : Witsenhausen.Anchor.Frozen.Layout 7), Witsenhausen.Anchor.Frozen.wider.accepts X → Witsenhausen.Anchor.Frozen.valid X.cuts Witsenhausen.Anchor.Frozen.large.R → ∀ (k : Fin 7), 0 < t.c k`

#### H21

`ValueCells.second.price/∀.ties/∀`

`∀ (X : Witsenhausen.Anchor.Frozen.Layout 7), Witsenhausen.Anchor.Frozen.wider.accepts X → Witsenhausen.Anchor.Frozen.valid X.cuts Witsenhausen.Anchor.Frozen.large.R → ∀ (k : Fin 7), |Witsenhausen.Anchor.Frozen.large.fee k (Witsenhausen.Anchor.Frozen.large.cuts k)| ≤ 2 * t.H k`

#### H22

`ValueCells.second.price/∀.steep/∀`

`∀ (X : Witsenhausen.Anchor.Frozen.Layout 7), Witsenhausen.Anchor.Frozen.wider.accepts X → Witsenhausen.Anchor.Frozen.valid X.cuts Witsenhausen.Anchor.Frozen.large.R → ∀ (k : Fin 7), ∀ z ∈ Set.uIcc (Witsenhausen.Anchor.Frozen.large.cuts k) (X.cuts k), 2 * t.c k * Witsenhausen.Anchor.sourcePDF z ≤ deriv (Witsenhausen.Anchor.Frozen.large.fee k) z`

#### H23

`ValueCells.second.matrix/∀`

`∀ (X : Witsenhausen.Anchor.Frozen.Layout 7), Witsenhausen.Anchor.Frozen.wider.accepts X → Witsenhausen.Anchor.Frozen.valid X.cuts Witsenhausen.Anchor.Frozen.large.R → ∃ (C : Fin (72 * 608) → Witsenhausen.Anchor.Frozen.Column 7), (∀ (j : Fin (72 * 608)), Witsenhausen.Anchor.Frozen.ColumnTests Witsenhausen.Anchor.Frozen.large X t j (C j)) ∧ ∀ (i k : Fin (7 + 1 + 7)), ∑ j : Fin (72 * 608), (C j).Z t Witsenhausen.Anchor.Frozen.large.h i * (C j).Z t Witsenhausen.Anchor.Frozen.large.h k ≤ N i k`

#### H24

`ValueCells.second.rows`

`∃ (w : Witsenhausen.Anchor.Frozen.Weights N 874e-5), 2 * Witsenhausen.Anchor.Frozen.allowance t.linear w.c < 180e-54`

#### H25

`ValueCells.witness.base`

`Witsenhausen.Anchor.Frozen.large.base ≤ Witsenhausen.Anchor.reference15 + 2e-52`

#### H26

`ValueCells.witness.exterior`

`2 * Witsenhausen.Anchor.Cal.tailPrice Witsenhausen.Anchor.Frozen.large.finalPoint Witsenhausen.Anchor.Frozen.large.lastRisk Witsenhausen.Anchor.Frozen.large.R ≤ 788377440218226e-45 + 329e-48`
