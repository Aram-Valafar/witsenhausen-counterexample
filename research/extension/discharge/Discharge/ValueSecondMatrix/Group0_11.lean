import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S176
import Discharge.ValueSecondMatrix.S177
import Discharge.ValueSecondMatrix.S178
import Discharge.ValueSecondMatrix.S179
import Discharge.ValueSecondMatrix.S180
import Discharge.ValueSecondMatrix.S181
import Discharge.ValueSecondMatrix.S182
import Discharge.ValueSecondMatrix.S183
import Discharge.ValueSecondMatrix.S184
import Discharge.ValueSecondMatrix.S185
import Discharge.ValueSecondMatrix.S186
import Discharge.ValueSecondMatrix.S187
import Discharge.ValueSecondMatrix.S188
import Discharge.ValueSecondMatrix.S189
import Discharge.ValueSecondMatrix.S190
import Discharge.ValueSecondMatrix.S191

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_11

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S176.totals, S177.totals, S178.totals, S179.totals,
    S180.totals, S181.totals, S182.totals, S183.totals,
    S184.totals, S185.totals, S186.totals, S187.totals,
    S188.totals, S189.totals, S190.totals, S191.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 24721 26001 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S176.valid S177.valid)
                (Valid.join S178.valid S179.valid))
            (Valid.join
                (Valid.join S180.valid S181.valid)
                (Valid.join S182.valid S183.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S184.valid S185.valid)
                (Valid.join S186.valid S187.valid))
            (Valid.join
                (Valid.join S188.valid S189.valid)
                (Valid.join S190.valid S191.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_11
