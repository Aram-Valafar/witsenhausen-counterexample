import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S112
import Discharge.ValueSecondMatrix.S113
import Discharge.ValueSecondMatrix.S114
import Discharge.ValueSecondMatrix.S115
import Discharge.ValueSecondMatrix.S116
import Discharge.ValueSecondMatrix.S117
import Discharge.ValueSecondMatrix.S118
import Discharge.ValueSecondMatrix.S119
import Discharge.ValueSecondMatrix.S120
import Discharge.ValueSecondMatrix.S121
import Discharge.ValueSecondMatrix.S122
import Discharge.ValueSecondMatrix.S123
import Discharge.ValueSecondMatrix.S124
import Discharge.ValueSecondMatrix.S125
import Discharge.ValueSecondMatrix.S126
import Discharge.ValueSecondMatrix.S127

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_7

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S112.totals, S113.totals, S114.totals, S115.totals,
    S116.totals, S117.totals, S118.totals, S119.totals,
    S120.totals, S121.totals, S122.totals, S123.totals,
    S124.totals, S125.totals, S126.totals, S127.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 17921 20481 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S112.valid S113.valid)
                (Valid.join S114.valid S115.valid))
            (Valid.join
                (Valid.join S116.valid S117.valid)
                (Valid.join S118.valid S119.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S120.valid S121.valid)
                (Valid.join S122.valid S123.valid))
            (Valid.join
                (Valid.join S124.valid S125.valid)
                (Valid.join S126.valid S127.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_7
