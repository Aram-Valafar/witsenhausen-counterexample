import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S272
import Discharge.ValueSecondMatrix.S273
import Discharge.ValueSecondMatrix.S274
import Discharge.ValueSecondMatrix.S275
import Discharge.ValueSecondMatrix.S276
import Discharge.ValueSecondMatrix.S277
import Discharge.ValueSecondMatrix.S278
import Discharge.ValueSecondMatrix.S279
import Discharge.ValueSecondMatrix.S280
import Discharge.ValueSecondMatrix.S281
import Discharge.ValueSecondMatrix.S282
import Discharge.ValueSecondMatrix.S283
import Discharge.ValueSecondMatrix.S284
import Discharge.ValueSecondMatrix.S285
import Discharge.ValueSecondMatrix.S286
import Discharge.ValueSecondMatrix.S287

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_17

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S272.totals, S273.totals, S274.totals, S275.totals,
    S276.totals, S277.totals, S278.totals, S279.totals,
    S280.totals, S281.totals, S282.totals, S283.totals,
    S284.totals, S285.totals, S286.totals, S287.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 29553 30193 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S272.valid S273.valid)
                (Valid.join S274.valid S275.valid))
            (Valid.join
                (Valid.join S276.valid S277.valid)
                (Valid.join S278.valid S279.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S280.valid S281.valid)
                (Valid.join S282.valid S283.valid))
            (Valid.join
                (Valid.join S284.valid S285.valid)
                (Valid.join S286.valid S287.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_17
