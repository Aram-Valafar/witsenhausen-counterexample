import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S336
import Discharge.ValueSecondMatrix.S337
import Discharge.ValueSecondMatrix.S338
import Discharge.ValueSecondMatrix.S339
import Discharge.ValueSecondMatrix.S340
import Discharge.ValueSecondMatrix.S341
import Discharge.ValueSecondMatrix.S342
import Discharge.ValueSecondMatrix.S343
import Discharge.ValueSecondMatrix.S344
import Discharge.ValueSecondMatrix.S345
import Discharge.ValueSecondMatrix.S346
import Discharge.ValueSecondMatrix.S347
import Discharge.ValueSecondMatrix.S348
import Discharge.ValueSecondMatrix.S349
import Discharge.ValueSecondMatrix.S350
import Discharge.ValueSecondMatrix.S351

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_21

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S336.totals, S337.totals, S338.totals, S339.totals,
    S340.totals, S341.totals, S342.totals, S343.totals,
    S344.totals, S345.totals, S346.totals, S347.totals,
    S348.totals, S349.totals, S350.totals, S351.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 32113 32753 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S336.valid S337.valid)
                (Valid.join S338.valid S339.valid))
            (Valid.join
                (Valid.join S340.valid S341.valid)
                (Valid.join S342.valid S343.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S344.valid S345.valid)
                (Valid.join S346.valid S347.valid))
            (Valid.join
                (Valid.join S348.valid S349.valid)
                (Valid.join S350.valid S351.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_21
