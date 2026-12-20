import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S528
import Discharge.ValueSecondMatrix.S529
import Discharge.ValueSecondMatrix.S530
import Discharge.ValueSecondMatrix.S531
import Discharge.ValueSecondMatrix.S532
import Discharge.ValueSecondMatrix.S533
import Discharge.ValueSecondMatrix.S534
import Discharge.ValueSecondMatrix.S535
import Discharge.ValueSecondMatrix.S536

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_33

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S528.totals, S529.totals, S530.totals, S531.totals,
    S532.totals, S533.totals, S534.totals, S535.totals,
    S536.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 42433 43777 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join S528.valid S529.valid)
            (Valid.join S530.valid S531.valid))
        (Valid.join
            (Valid.join S532.valid S533.valid)
            (Valid.join
                S534.valid
                (Valid.join S535.valid S536.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_33
