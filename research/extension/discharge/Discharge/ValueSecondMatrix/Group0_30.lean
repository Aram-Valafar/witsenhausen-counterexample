import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S480
import Discharge.ValueSecondMatrix.S481
import Discharge.ValueSecondMatrix.S482
import Discharge.ValueSecondMatrix.S483
import Discharge.ValueSecondMatrix.S484
import Discharge.ValueSecondMatrix.S485
import Discharge.ValueSecondMatrix.S486
import Discharge.ValueSecondMatrix.S487
import Discharge.ValueSecondMatrix.S488
import Discharge.ValueSecondMatrix.S489
import Discharge.ValueSecondMatrix.S490
import Discharge.ValueSecondMatrix.S491
import Discharge.ValueSecondMatrix.S492
import Discharge.ValueSecondMatrix.S493
import Discharge.ValueSecondMatrix.S494
import Discharge.ValueSecondMatrix.S495

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_30

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S480.totals, S481.totals, S482.totals, S483.totals,
    S484.totals, S485.totals, S486.totals, S487.totals,
    S488.totals, S489.totals, S490.totals, S491.totals,
    S492.totals, S493.totals, S494.totals, S495.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 37873 38513 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S480.valid S481.valid)
                (Valid.join S482.valid S483.valid))
            (Valid.join
                (Valid.join S484.valid S485.valid)
                (Valid.join S486.valid S487.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S488.valid S489.valid)
                (Valid.join S490.valid S491.valid))
            (Valid.join
                (Valid.join S492.valid S493.valid)
                (Valid.join S494.valid S495.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_30
