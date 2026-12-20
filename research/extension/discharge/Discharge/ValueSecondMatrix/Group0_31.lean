import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S496
import Discharge.ValueSecondMatrix.S497
import Discharge.ValueSecondMatrix.S498
import Discharge.ValueSecondMatrix.S499
import Discharge.ValueSecondMatrix.S500
import Discharge.ValueSecondMatrix.S501
import Discharge.ValueSecondMatrix.S502
import Discharge.ValueSecondMatrix.S503
import Discharge.ValueSecondMatrix.S504
import Discharge.ValueSecondMatrix.S505
import Discharge.ValueSecondMatrix.S506
import Discharge.ValueSecondMatrix.S507
import Discharge.ValueSecondMatrix.S508
import Discharge.ValueSecondMatrix.S509
import Discharge.ValueSecondMatrix.S510
import Discharge.ValueSecondMatrix.S511

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_31

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S496.totals, S497.totals, S498.totals, S499.totals,
    S500.totals, S501.totals, S502.totals, S503.totals,
    S504.totals, S505.totals, S506.totals, S507.totals,
    S508.totals, S509.totals, S510.totals, S511.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 38513 39873 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S496.valid S497.valid)
                (Valid.join S498.valid S499.valid))
            (Valid.join
                (Valid.join S500.valid S501.valid)
                (Valid.join S502.valid S503.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S504.valid S505.valid)
                (Valid.join S506.valid S507.valid))
            (Valid.join
                (Valid.join S508.valid S509.valid)
                (Valid.join S510.valid S511.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_31
