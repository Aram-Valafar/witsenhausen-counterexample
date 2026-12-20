import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S64
import Discharge.ValueSecondMatrix.S65
import Discharge.ValueSecondMatrix.S66
import Discharge.ValueSecondMatrix.S67
import Discharge.ValueSecondMatrix.S68
import Discharge.ValueSecondMatrix.S69
import Discharge.ValueSecondMatrix.S70
import Discharge.ValueSecondMatrix.S71
import Discharge.ValueSecondMatrix.S72
import Discharge.ValueSecondMatrix.S73
import Discharge.ValueSecondMatrix.S74
import Discharge.ValueSecondMatrix.S75
import Discharge.ValueSecondMatrix.S76
import Discharge.ValueSecondMatrix.S77
import Discharge.ValueSecondMatrix.S78
import Discharge.ValueSecondMatrix.S79

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_4

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S64.totals, S65.totals, S66.totals, S67.totals,
    S68.totals, S69.totals, S70.totals, S71.totals,
    S72.totals, S73.totals, S74.totals, S75.totals,
    S76.totals, S77.totals, S78.totals, S79.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 10241 12801 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S64.valid S65.valid)
                (Valid.join S66.valid S67.valid))
            (Valid.join
                (Valid.join S68.valid S69.valid)
                (Valid.join S70.valid S71.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S72.valid S73.valid)
                (Valid.join S74.valid S75.valid))
            (Valid.join
                (Valid.join S76.valid S77.valid)
                (Valid.join S78.valid S79.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_4
