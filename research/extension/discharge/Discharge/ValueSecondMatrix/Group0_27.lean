import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S432
import Discharge.ValueSecondMatrix.S433
import Discharge.ValueSecondMatrix.S434
import Discharge.ValueSecondMatrix.S435
import Discharge.ValueSecondMatrix.S436
import Discharge.ValueSecondMatrix.S437
import Discharge.ValueSecondMatrix.S438
import Discharge.ValueSecondMatrix.S439
import Discharge.ValueSecondMatrix.S440
import Discharge.ValueSecondMatrix.S441
import Discharge.ValueSecondMatrix.S442
import Discharge.ValueSecondMatrix.S443
import Discharge.ValueSecondMatrix.S444
import Discharge.ValueSecondMatrix.S445
import Discharge.ValueSecondMatrix.S446
import Discharge.ValueSecondMatrix.S447

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_27

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S432.totals, S433.totals, S434.totals, S435.totals,
    S436.totals, S437.totals, S438.totals, S439.totals,
    S440.totals, S441.totals, S442.totals, S443.totals,
    S444.totals, S445.totals, S446.totals, S447.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 35953 36593 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S432.valid S433.valid)
                (Valid.join S434.valid S435.valid))
            (Valid.join
                (Valid.join S436.valid S437.valid)
                (Valid.join S438.valid S439.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S440.valid S441.valid)
                (Valid.join S442.valid S443.valid))
            (Valid.join
                (Valid.join S444.valid S445.valid)
                (Valid.join S446.valid S447.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_27
