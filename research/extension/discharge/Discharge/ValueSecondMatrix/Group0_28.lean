import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S448
import Discharge.ValueSecondMatrix.S449
import Discharge.ValueSecondMatrix.S450
import Discharge.ValueSecondMatrix.S451
import Discharge.ValueSecondMatrix.S452
import Discharge.ValueSecondMatrix.S453
import Discharge.ValueSecondMatrix.S454
import Discharge.ValueSecondMatrix.S455
import Discharge.ValueSecondMatrix.S456
import Discharge.ValueSecondMatrix.S457
import Discharge.ValueSecondMatrix.S458
import Discharge.ValueSecondMatrix.S459
import Discharge.ValueSecondMatrix.S460
import Discharge.ValueSecondMatrix.S461
import Discharge.ValueSecondMatrix.S462
import Discharge.ValueSecondMatrix.S463

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_28

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S448.totals, S449.totals, S450.totals, S451.totals,
    S452.totals, S453.totals, S454.totals, S455.totals,
    S456.totals, S457.totals, S458.totals, S459.totals,
    S460.totals, S461.totals, S462.totals, S463.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 36593 37233 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S448.valid S449.valid)
                (Valid.join S450.valid S451.valid))
            (Valid.join
                (Valid.join S452.valid S453.valid)
                (Valid.join S454.valid S455.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S456.valid S457.valid)
                (Valid.join S458.valid S459.valid))
            (Valid.join
                (Valid.join S460.valid S461.valid)
                (Valid.join S462.valid S463.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_28
