import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S208
import Discharge.ValueSecondMatrix.S209
import Discharge.ValueSecondMatrix.S210
import Discharge.ValueSecondMatrix.S211
import Discharge.ValueSecondMatrix.S212
import Discharge.ValueSecondMatrix.S213
import Discharge.ValueSecondMatrix.S214
import Discharge.ValueSecondMatrix.S215
import Discharge.ValueSecondMatrix.S216
import Discharge.ValueSecondMatrix.S217
import Discharge.ValueSecondMatrix.S218
import Discharge.ValueSecondMatrix.S219
import Discharge.ValueSecondMatrix.S220
import Discharge.ValueSecondMatrix.S221
import Discharge.ValueSecondMatrix.S222
import Discharge.ValueSecondMatrix.S223

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_13

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S208.totals, S209.totals, S210.totals, S211.totals,
    S212.totals, S213.totals, S214.totals, S215.totals,
    S216.totals, S217.totals, S218.totals, S219.totals,
    S220.totals, S221.totals, S222.totals, S223.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 26993 27633 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S208.valid S209.valid)
                (Valid.join S210.valid S211.valid))
            (Valid.join
                (Valid.join S212.valid S213.valid)
                (Valid.join S214.valid S215.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S216.valid S217.valid)
                (Valid.join S218.valid S219.valid))
            (Valid.join
                (Valid.join S220.valid S221.valid)
                (Valid.join S222.valid S223.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_13
