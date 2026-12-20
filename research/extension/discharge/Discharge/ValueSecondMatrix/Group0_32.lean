import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S512
import Discharge.ValueSecondMatrix.S513
import Discharge.ValueSecondMatrix.S514
import Discharge.ValueSecondMatrix.S515
import Discharge.ValueSecondMatrix.S516
import Discharge.ValueSecondMatrix.S517
import Discharge.ValueSecondMatrix.S518
import Discharge.ValueSecondMatrix.S519
import Discharge.ValueSecondMatrix.S520
import Discharge.ValueSecondMatrix.S521
import Discharge.ValueSecondMatrix.S522
import Discharge.ValueSecondMatrix.S523
import Discharge.ValueSecondMatrix.S524
import Discharge.ValueSecondMatrix.S525
import Discharge.ValueSecondMatrix.S526
import Discharge.ValueSecondMatrix.S527

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_32

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S512.totals, S513.totals, S514.totals, S515.totals,
    S516.totals, S517.totals, S518.totals, S519.totals,
    S520.totals, S521.totals, S522.totals, S523.totals,
    S524.totals, S525.totals, S526.totals, S527.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 39873 42433 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S512.valid S513.valid)
                (Valid.join S514.valid S515.valid))
            (Valid.join
                (Valid.join S516.valid S517.valid)
                (Valid.join S518.valid S519.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S520.valid S521.valid)
                (Valid.join S522.valid S523.valid))
            (Valid.join
                (Valid.join S524.valid S525.valid)
                (Valid.join S526.valid S527.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_32
