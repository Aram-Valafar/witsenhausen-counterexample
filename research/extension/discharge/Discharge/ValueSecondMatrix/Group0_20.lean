import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S320
import Discharge.ValueSecondMatrix.S321
import Discharge.ValueSecondMatrix.S322
import Discharge.ValueSecondMatrix.S323
import Discharge.ValueSecondMatrix.S324
import Discharge.ValueSecondMatrix.S325
import Discharge.ValueSecondMatrix.S326
import Discharge.ValueSecondMatrix.S327
import Discharge.ValueSecondMatrix.S328
import Discharge.ValueSecondMatrix.S329
import Discharge.ValueSecondMatrix.S330
import Discharge.ValueSecondMatrix.S331
import Discharge.ValueSecondMatrix.S332
import Discharge.ValueSecondMatrix.S333
import Discharge.ValueSecondMatrix.S334
import Discharge.ValueSecondMatrix.S335

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_20

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S320.totals, S321.totals, S322.totals, S323.totals,
    S324.totals, S325.totals, S326.totals, S327.totals,
    S328.totals, S329.totals, S330.totals, S331.totals,
    S332.totals, S333.totals, S334.totals, S335.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 31473 32113 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S320.valid S321.valid)
                (Valid.join S322.valid S323.valid))
            (Valid.join
                (Valid.join S324.valid S325.valid)
                (Valid.join S326.valid S327.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S328.valid S329.valid)
                (Valid.join S330.valid S331.valid))
            (Valid.join
                (Valid.join S332.valid S333.valid)
                (Valid.join S334.valid S335.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_20
