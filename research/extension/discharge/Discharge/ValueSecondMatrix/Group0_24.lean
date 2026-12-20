import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S384
import Discharge.ValueSecondMatrix.S385
import Discharge.ValueSecondMatrix.S386
import Discharge.ValueSecondMatrix.S387
import Discharge.ValueSecondMatrix.S388
import Discharge.ValueSecondMatrix.S389
import Discharge.ValueSecondMatrix.S390
import Discharge.ValueSecondMatrix.S391
import Discharge.ValueSecondMatrix.S392
import Discharge.ValueSecondMatrix.S393
import Discharge.ValueSecondMatrix.S394
import Discharge.ValueSecondMatrix.S395
import Discharge.ValueSecondMatrix.S396
import Discharge.ValueSecondMatrix.S397
import Discharge.ValueSecondMatrix.S398
import Discharge.ValueSecondMatrix.S399

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_24

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S384.totals, S385.totals, S386.totals, S387.totals,
    S388.totals, S389.totals, S390.totals, S391.totals,
    S392.totals, S393.totals, S394.totals, S395.totals,
    S396.totals, S397.totals, S398.totals, S399.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 34033 34673 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S384.valid S385.valid)
                (Valid.join S386.valid S387.valid))
            (Valid.join
                (Valid.join S388.valid S389.valid)
                (Valid.join S390.valid S391.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S392.valid S393.valid)
                (Valid.join S394.valid S395.valid))
            (Valid.join
                (Valid.join S396.valid S397.valid)
                (Valid.join S398.valid S399.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_24
