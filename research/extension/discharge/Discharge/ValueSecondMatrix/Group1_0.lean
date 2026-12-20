import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.Group0_0
import Discharge.ValueSecondMatrix.Group0_1
import Discharge.ValueSecondMatrix.Group0_2
import Discharge.ValueSecondMatrix.Group0_3
import Discharge.ValueSecondMatrix.Group0_4
import Discharge.ValueSecondMatrix.Group0_5
import Discharge.ValueSecondMatrix.Group0_6
import Discharge.ValueSecondMatrix.Group0_7
import Discharge.ValueSecondMatrix.Group0_8
import Discharge.ValueSecondMatrix.Group0_9
import Discharge.ValueSecondMatrix.Group0_10
import Discharge.ValueSecondMatrix.Group0_11
import Discharge.ValueSecondMatrix.Group0_12
import Discharge.ValueSecondMatrix.Group0_13
import Discharge.ValueSecondMatrix.Group0_14
import Discharge.ValueSecondMatrix.Group0_15

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group1_0

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    Group0_0.totals, Group0_1.totals, Group0_2.totals, Group0_3.totals,
    Group0_4.totals, Group0_5.totals, Group0_6.totals, Group0_7.totals,
    Group0_8.totals, Group0_9.totals, Group0_10.totals, Group0_11.totals,
    Group0_12.totals, Group0_13.totals, Group0_14.totals, Group0_15.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 1 28913 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join Group0_0.valid Group0_1.valid)
                (Valid.join Group0_2.valid Group0_3.valid))
            (Valid.join
                (Valid.join Group0_4.valid Group0_5.valid)
                (Valid.join Group0_6.valid Group0_7.valid)))
        (Valid.join
            (Valid.join
                (Valid.join Group0_8.valid Group0_9.valid)
                (Valid.join Group0_10.valid Group0_11.valid))
            (Valid.join
                (Valid.join Group0_12.valid Group0_13.valid)
                (Valid.join Group0_14.valid Group0_15.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group1_0
