import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S304
import Discharge.ValueSecondMatrix.S305
import Discharge.ValueSecondMatrix.S306
import Discharge.ValueSecondMatrix.S307
import Discharge.ValueSecondMatrix.S308
import Discharge.ValueSecondMatrix.S309
import Discharge.ValueSecondMatrix.S310
import Discharge.ValueSecondMatrix.S311
import Discharge.ValueSecondMatrix.S312
import Discharge.ValueSecondMatrix.S313
import Discharge.ValueSecondMatrix.S314
import Discharge.ValueSecondMatrix.S315
import Discharge.ValueSecondMatrix.S316
import Discharge.ValueSecondMatrix.S317
import Discharge.ValueSecondMatrix.S318
import Discharge.ValueSecondMatrix.S319

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_19

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S304.totals, S305.totals, S306.totals, S307.totals,
    S308.totals, S309.totals, S310.totals, S311.totals,
    S312.totals, S313.totals, S314.totals, S315.totals,
    S316.totals, S317.totals, S318.totals, S319.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 30833 31473 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S304.valid S305.valid)
                (Valid.join S306.valid S307.valid))
            (Valid.join
                (Valid.join S308.valid S309.valid)
                (Valid.join S310.valid S311.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S312.valid S313.valid)
                (Valid.join S314.valid S315.valid))
            (Valid.join
                (Valid.join S316.valid S317.valid)
                (Valid.join S318.valid S319.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_19
