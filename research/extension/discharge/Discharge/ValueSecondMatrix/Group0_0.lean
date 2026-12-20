import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S0
import Discharge.ValueSecondMatrix.S1
import Discharge.ValueSecondMatrix.S2
import Discharge.ValueSecondMatrix.S3
import Discharge.ValueSecondMatrix.S4
import Discharge.ValueSecondMatrix.S5
import Discharge.ValueSecondMatrix.S6
import Discharge.ValueSecondMatrix.S7
import Discharge.ValueSecondMatrix.S8
import Discharge.ValueSecondMatrix.S9
import Discharge.ValueSecondMatrix.S10
import Discharge.ValueSecondMatrix.S11
import Discharge.ValueSecondMatrix.S12
import Discharge.ValueSecondMatrix.S13
import Discharge.ValueSecondMatrix.S14
import Discharge.ValueSecondMatrix.S15

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_0

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S0.totals, S1.totals, S2.totals, S3.totals,
    S4.totals, S5.totals, S6.totals, S7.totals,
    S8.totals, S9.totals, S10.totals, S11.totals,
    S12.totals, S13.totals, S14.totals, S15.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 1 2561 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S0.valid S1.valid)
                (Valid.join S2.valid S3.valid))
            (Valid.join
                (Valid.join S4.valid S5.valid)
                (Valid.join S6.valid S7.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S8.valid S9.valid)
                (Valid.join S10.valid S11.valid))
            (Valid.join
                (Valid.join S12.valid S13.valid)
                (Valid.join S14.valid S15.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_0
