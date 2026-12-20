import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S160
import Discharge.ValueSecondMatrix.S161
import Discharge.ValueSecondMatrix.S162
import Discharge.ValueSecondMatrix.S163
import Discharge.ValueSecondMatrix.S164
import Discharge.ValueSecondMatrix.S165
import Discharge.ValueSecondMatrix.S166
import Discharge.ValueSecondMatrix.S167
import Discharge.ValueSecondMatrix.S168
import Discharge.ValueSecondMatrix.S169
import Discharge.ValueSecondMatrix.S170
import Discharge.ValueSecondMatrix.S171
import Discharge.ValueSecondMatrix.S172
import Discharge.ValueSecondMatrix.S173
import Discharge.ValueSecondMatrix.S174
import Discharge.ValueSecondMatrix.S175

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_10

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S160.totals, S161.totals, S162.totals, S163.totals,
    S164.totals, S165.totals, S166.totals, S167.totals,
    S168.totals, S169.totals, S170.totals, S171.totals,
    S172.totals, S173.totals, S174.totals, S175.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 23441 24721 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S160.valid S161.valid)
                (Valid.join S162.valid S163.valid))
            (Valid.join
                (Valid.join S164.valid S165.valid)
                (Valid.join S166.valid S167.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S168.valid S169.valid)
                (Valid.join S170.valid S171.valid))
            (Valid.join
                (Valid.join S172.valid S173.valid)
                (Valid.join S174.valid S175.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_10
