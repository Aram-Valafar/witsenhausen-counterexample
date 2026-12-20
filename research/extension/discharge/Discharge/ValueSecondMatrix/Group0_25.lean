import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S400
import Discharge.ValueSecondMatrix.S401
import Discharge.ValueSecondMatrix.S402
import Discharge.ValueSecondMatrix.S403
import Discharge.ValueSecondMatrix.S404
import Discharge.ValueSecondMatrix.S405
import Discharge.ValueSecondMatrix.S406
import Discharge.ValueSecondMatrix.S407
import Discharge.ValueSecondMatrix.S408
import Discharge.ValueSecondMatrix.S409
import Discharge.ValueSecondMatrix.S410
import Discharge.ValueSecondMatrix.S411
import Discharge.ValueSecondMatrix.S412
import Discharge.ValueSecondMatrix.S413
import Discharge.ValueSecondMatrix.S414
import Discharge.ValueSecondMatrix.S415

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_25

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S400.totals, S401.totals, S402.totals, S403.totals,
    S404.totals, S405.totals, S406.totals, S407.totals,
    S408.totals, S409.totals, S410.totals, S411.totals,
    S412.totals, S413.totals, S414.totals, S415.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 34673 35313 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S400.valid S401.valid)
                (Valid.join S402.valid S403.valid))
            (Valid.join
                (Valid.join S404.valid S405.valid)
                (Valid.join S406.valid S407.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S408.valid S409.valid)
                (Valid.join S410.valid S411.valid))
            (Valid.join
                (Valid.join S412.valid S413.valid)
                (Valid.join S414.valid S415.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_25
