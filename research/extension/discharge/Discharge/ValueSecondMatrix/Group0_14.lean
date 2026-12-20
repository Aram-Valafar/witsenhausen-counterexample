import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S224
import Discharge.ValueSecondMatrix.S225
import Discharge.ValueSecondMatrix.S226
import Discharge.ValueSecondMatrix.S227
import Discharge.ValueSecondMatrix.S228
import Discharge.ValueSecondMatrix.S229
import Discharge.ValueSecondMatrix.S230
import Discharge.ValueSecondMatrix.S231
import Discharge.ValueSecondMatrix.S232
import Discharge.ValueSecondMatrix.S233
import Discharge.ValueSecondMatrix.S234
import Discharge.ValueSecondMatrix.S235
import Discharge.ValueSecondMatrix.S236
import Discharge.ValueSecondMatrix.S237
import Discharge.ValueSecondMatrix.S238
import Discharge.ValueSecondMatrix.S239

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_14

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S224.totals, S225.totals, S226.totals, S227.totals,
    S228.totals, S229.totals, S230.totals, S231.totals,
    S232.totals, S233.totals, S234.totals, S235.totals,
    S236.totals, S237.totals, S238.totals, S239.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 27633 28273 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S224.valid S225.valid)
                (Valid.join S226.valid S227.valid))
            (Valid.join
                (Valid.join S228.valid S229.valid)
                (Valid.join S230.valid S231.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S232.valid S233.valid)
                (Valid.join S234.valid S235.valid))
            (Valid.join
                (Valid.join S236.valid S237.valid)
                (Valid.join S238.valid S239.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_14
