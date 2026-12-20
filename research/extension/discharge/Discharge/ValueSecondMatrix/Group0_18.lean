import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S288
import Discharge.ValueSecondMatrix.S289
import Discharge.ValueSecondMatrix.S290
import Discharge.ValueSecondMatrix.S291
import Discharge.ValueSecondMatrix.S292
import Discharge.ValueSecondMatrix.S293
import Discharge.ValueSecondMatrix.S294
import Discharge.ValueSecondMatrix.S295
import Discharge.ValueSecondMatrix.S296
import Discharge.ValueSecondMatrix.S297
import Discharge.ValueSecondMatrix.S298
import Discharge.ValueSecondMatrix.S299
import Discharge.ValueSecondMatrix.S300
import Discharge.ValueSecondMatrix.S301
import Discharge.ValueSecondMatrix.S302
import Discharge.ValueSecondMatrix.S303

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_18

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S288.totals, S289.totals, S290.totals, S291.totals,
    S292.totals, S293.totals, S294.totals, S295.totals,
    S296.totals, S297.totals, S298.totals, S299.totals,
    S300.totals, S301.totals, S302.totals, S303.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 30193 30833 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S288.valid S289.valid)
                (Valid.join S290.valid S291.valid))
            (Valid.join
                (Valid.join S292.valid S293.valid)
                (Valid.join S294.valid S295.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S296.valid S297.valid)
                (Valid.join S298.valid S299.valid))
            (Valid.join
                (Valid.join S300.valid S301.valid)
                (Valid.join S302.valid S303.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_18
