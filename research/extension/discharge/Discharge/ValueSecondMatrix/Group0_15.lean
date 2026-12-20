import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S240
import Discharge.ValueSecondMatrix.S241
import Discharge.ValueSecondMatrix.S242
import Discharge.ValueSecondMatrix.S243
import Discharge.ValueSecondMatrix.S244
import Discharge.ValueSecondMatrix.S245
import Discharge.ValueSecondMatrix.S246
import Discharge.ValueSecondMatrix.S247
import Discharge.ValueSecondMatrix.S248
import Discharge.ValueSecondMatrix.S249
import Discharge.ValueSecondMatrix.S250
import Discharge.ValueSecondMatrix.S251
import Discharge.ValueSecondMatrix.S252
import Discharge.ValueSecondMatrix.S253
import Discharge.ValueSecondMatrix.S254
import Discharge.ValueSecondMatrix.S255

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_15

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S240.totals, S241.totals, S242.totals, S243.totals,
    S244.totals, S245.totals, S246.totals, S247.totals,
    S248.totals, S249.totals, S250.totals, S251.totals,
    S252.totals, S253.totals, S254.totals, S255.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 28273 28913 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S240.valid S241.valid)
                (Valid.join S242.valid S243.valid))
            (Valid.join
                (Valid.join S244.valid S245.valid)
                (Valid.join S246.valid S247.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S248.valid S249.valid)
                (Valid.join S250.valid S251.valid))
            (Valid.join
                (Valid.join S252.valid S253.valid)
                (Valid.join S254.valid S255.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_15
