import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.Group0_16
import Discharge.ValueSecondMatrix.Group0_17
import Discharge.ValueSecondMatrix.Group0_18
import Discharge.ValueSecondMatrix.Group0_19
import Discharge.ValueSecondMatrix.Group0_20
import Discharge.ValueSecondMatrix.Group0_21
import Discharge.ValueSecondMatrix.Group0_22
import Discharge.ValueSecondMatrix.Group0_23
import Discharge.ValueSecondMatrix.Group0_24
import Discharge.ValueSecondMatrix.Group0_25
import Discharge.ValueSecondMatrix.Group0_26
import Discharge.ValueSecondMatrix.Group0_27
import Discharge.ValueSecondMatrix.Group0_28
import Discharge.ValueSecondMatrix.Group0_29
import Discharge.ValueSecondMatrix.Group0_30
import Discharge.ValueSecondMatrix.Group0_31

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group1_1

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    Group0_16.totals, Group0_17.totals, Group0_18.totals, Group0_19.totals,
    Group0_20.totals, Group0_21.totals, Group0_22.totals, Group0_23.totals,
    Group0_24.totals, Group0_25.totals, Group0_26.totals, Group0_27.totals,
    Group0_28.totals, Group0_29.totals, Group0_30.totals, Group0_31.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 28913 39873 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join Group0_16.valid Group0_17.valid)
                (Valid.join Group0_18.valid Group0_19.valid))
            (Valid.join
                (Valid.join Group0_20.valid Group0_21.valid)
                (Valid.join Group0_22.valid Group0_23.valid)))
        (Valid.join
            (Valid.join
                (Valid.join Group0_24.valid Group0_25.valid)
                (Valid.join Group0_26.valid Group0_27.valid))
            (Valid.join
                (Valid.join Group0_28.valid Group0_29.valid)
                (Valid.join Group0_30.valid Group0_31.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group1_1
