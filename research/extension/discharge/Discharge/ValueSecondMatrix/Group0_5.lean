import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S80
import Discharge.ValueSecondMatrix.S81
import Discharge.ValueSecondMatrix.S82
import Discharge.ValueSecondMatrix.S83
import Discharge.ValueSecondMatrix.S84
import Discharge.ValueSecondMatrix.S85
import Discharge.ValueSecondMatrix.S86
import Discharge.ValueSecondMatrix.S87
import Discharge.ValueSecondMatrix.S88
import Discharge.ValueSecondMatrix.S89
import Discharge.ValueSecondMatrix.S90
import Discharge.ValueSecondMatrix.S91
import Discharge.ValueSecondMatrix.S92
import Discharge.ValueSecondMatrix.S93
import Discharge.ValueSecondMatrix.S94
import Discharge.ValueSecondMatrix.S95

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_5

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S80.totals, S81.totals, S82.totals, S83.totals,
    S84.totals, S85.totals, S86.totals, S87.totals,
    S88.totals, S89.totals, S90.totals, S91.totals,
    S92.totals, S93.totals, S94.totals, S95.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 12801 15361 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S80.valid S81.valid)
                (Valid.join S82.valid S83.valid))
            (Valid.join
                (Valid.join S84.valid S85.valid)
                (Valid.join S86.valid S87.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S88.valid S89.valid)
                (Valid.join S90.valid S91.valid))
            (Valid.join
                (Valid.join S92.valid S93.valid)
                (Valid.join S94.valid S95.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_5
