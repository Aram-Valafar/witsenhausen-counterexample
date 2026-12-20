import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S128
import Discharge.ValueSecondMatrix.S129
import Discharge.ValueSecondMatrix.S130
import Discharge.ValueSecondMatrix.S131
import Discharge.ValueSecondMatrix.S132
import Discharge.ValueSecondMatrix.S133
import Discharge.ValueSecondMatrix.S134
import Discharge.ValueSecondMatrix.S135
import Discharge.ValueSecondMatrix.S136
import Discharge.ValueSecondMatrix.S137
import Discharge.ValueSecondMatrix.S138
import Discharge.ValueSecondMatrix.S139
import Discharge.ValueSecondMatrix.S140
import Discharge.ValueSecondMatrix.S141
import Discharge.ValueSecondMatrix.S142
import Discharge.ValueSecondMatrix.S143

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_8

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S128.totals, S129.totals, S130.totals, S131.totals,
    S132.totals, S133.totals, S134.totals, S135.totals,
    S136.totals, S137.totals, S138.totals, S139.totals,
    S140.totals, S141.totals, S142.totals, S143.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 20481 22161 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S128.valid S129.valid)
                (Valid.join S130.valid S131.valid))
            (Valid.join
                (Valid.join S132.valid S133.valid)
                (Valid.join S134.valid S135.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S136.valid S137.valid)
                (Valid.join S138.valid S139.valid))
            (Valid.join
                (Valid.join S140.valid S141.valid)
                (Valid.join S142.valid S143.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_8
