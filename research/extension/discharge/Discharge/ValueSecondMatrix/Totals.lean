import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.Group1_0
import Discharge.ValueSecondMatrix.Group1_1
import Discharge.ValueSecondMatrix.Group1_2

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Totals

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    Group1_0.totals, Group1_1.totals, Group1_2.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 1 43777 totals :=
  Valid.sum_eq
    (Valid.join
        Group1_0.valid
        (Valid.join Group1_1.valid Group1_2.valid)) (by decide +kernel)

theorem bound : checkGram totals = true := by
  unfold checkGram
  apply List.all_eq_true.mpr
  intro i _
  fin_cases i <;> decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Totals
