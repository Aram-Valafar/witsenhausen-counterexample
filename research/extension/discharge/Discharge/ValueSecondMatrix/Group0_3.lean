import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S48
import Discharge.ValueSecondMatrix.S49
import Discharge.ValueSecondMatrix.S50
import Discharge.ValueSecondMatrix.S51
import Discharge.ValueSecondMatrix.S52
import Discharge.ValueSecondMatrix.S53
import Discharge.ValueSecondMatrix.S54
import Discharge.ValueSecondMatrix.S55
import Discharge.ValueSecondMatrix.S56
import Discharge.ValueSecondMatrix.S57
import Discharge.ValueSecondMatrix.S58
import Discharge.ValueSecondMatrix.S59
import Discharge.ValueSecondMatrix.S60
import Discharge.ValueSecondMatrix.S61
import Discharge.ValueSecondMatrix.S62
import Discharge.ValueSecondMatrix.S63

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_3

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S48.totals, S49.totals, S50.totals, S51.totals,
    S52.totals, S53.totals, S54.totals, S55.totals,
    S56.totals, S57.totals, S58.totals, S59.totals,
    S60.totals, S61.totals, S62.totals, S63.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 7681 10241 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S48.valid S49.valid)
                (Valid.join S50.valid S51.valid))
            (Valid.join
                (Valid.join S52.valid S53.valid)
                (Valid.join S54.valid S55.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S56.valid S57.valid)
                (Valid.join S58.valid S59.valid))
            (Valid.join
                (Valid.join S60.valid S61.valid)
                (Valid.join S62.valid S63.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_3
