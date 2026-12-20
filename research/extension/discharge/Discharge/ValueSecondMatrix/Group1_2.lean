import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.Group0_32
import Discharge.ValueSecondMatrix.Group0_33

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group1_2

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    Group0_32.totals, Group0_33.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 39873 43777 totals :=
  Valid.sum_eq
    (Valid.join Group0_32.valid Group0_33.valid) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group1_2
