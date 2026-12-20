import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S368
import Discharge.ValueSecondMatrix.S369
import Discharge.ValueSecondMatrix.S370
import Discharge.ValueSecondMatrix.S371
import Discharge.ValueSecondMatrix.S372
import Discharge.ValueSecondMatrix.S373
import Discharge.ValueSecondMatrix.S374
import Discharge.ValueSecondMatrix.S375
import Discharge.ValueSecondMatrix.S376
import Discharge.ValueSecondMatrix.S377
import Discharge.ValueSecondMatrix.S378
import Discharge.ValueSecondMatrix.S379
import Discharge.ValueSecondMatrix.S380
import Discharge.ValueSecondMatrix.S381
import Discharge.ValueSecondMatrix.S382
import Discharge.ValueSecondMatrix.S383

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_23

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S368.totals, S369.totals, S370.totals, S371.totals,
    S372.totals, S373.totals, S374.totals, S375.totals,
    S376.totals, S377.totals, S378.totals, S379.totals,
    S380.totals, S381.totals, S382.totals, S383.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 33393 34033 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S368.valid S369.valid)
                (Valid.join S370.valid S371.valid))
            (Valid.join
                (Valid.join S372.valid S373.valid)
                (Valid.join S374.valid S375.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S376.valid S377.valid)
                (Valid.join S378.valid S379.valid))
            (Valid.join
                (Valid.join S380.valid S381.valid)
                (Valid.join S382.valid S383.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_23
