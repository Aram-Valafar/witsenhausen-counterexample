import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S16
import Discharge.ValueSecondMatrix.S17
import Discharge.ValueSecondMatrix.S18
import Discharge.ValueSecondMatrix.S19
import Discharge.ValueSecondMatrix.S20
import Discharge.ValueSecondMatrix.S21
import Discharge.ValueSecondMatrix.S22
import Discharge.ValueSecondMatrix.S23
import Discharge.ValueSecondMatrix.S24
import Discharge.ValueSecondMatrix.S25
import Discharge.ValueSecondMatrix.S26
import Discharge.ValueSecondMatrix.S27
import Discharge.ValueSecondMatrix.S28
import Discharge.ValueSecondMatrix.S29
import Discharge.ValueSecondMatrix.S30
import Discharge.ValueSecondMatrix.S31

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_1

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S16.totals, S17.totals, S18.totals, S19.totals,
    S20.totals, S21.totals, S22.totals, S23.totals,
    S24.totals, S25.totals, S26.totals, S27.totals,
    S28.totals, S29.totals, S30.totals, S31.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 2561 5121 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S16.valid S17.valid)
                (Valid.join S18.valid S19.valid))
            (Valid.join
                (Valid.join S20.valid S21.valid)
                (Valid.join S22.valid S23.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S24.valid S25.valid)
                (Valid.join S26.valid S27.valid))
            (Valid.join
                (Valid.join S28.valid S29.valid)
                (Valid.join S30.valid S31.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_1
