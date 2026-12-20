import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S416
import Discharge.ValueSecondMatrix.S417
import Discharge.ValueSecondMatrix.S418
import Discharge.ValueSecondMatrix.S419
import Discharge.ValueSecondMatrix.S420
import Discharge.ValueSecondMatrix.S421
import Discharge.ValueSecondMatrix.S422
import Discharge.ValueSecondMatrix.S423
import Discharge.ValueSecondMatrix.S424
import Discharge.ValueSecondMatrix.S425
import Discharge.ValueSecondMatrix.S426
import Discharge.ValueSecondMatrix.S427
import Discharge.ValueSecondMatrix.S428
import Discharge.ValueSecondMatrix.S429
import Discharge.ValueSecondMatrix.S430
import Discharge.ValueSecondMatrix.S431

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_26

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S416.totals, S417.totals, S418.totals, S419.totals,
    S420.totals, S421.totals, S422.totals, S423.totals,
    S424.totals, S425.totals, S426.totals, S427.totals,
    S428.totals, S429.totals, S430.totals, S431.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 35313 35953 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S416.valid S417.valid)
                (Valid.join S418.valid S419.valid))
            (Valid.join
                (Valid.join S420.valid S421.valid)
                (Valid.join S422.valid S423.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S424.valid S425.valid)
                (Valid.join S426.valid S427.valid))
            (Valid.join
                (Valid.join S428.valid S429.valid)
                (Valid.join S430.valid S431.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_26
