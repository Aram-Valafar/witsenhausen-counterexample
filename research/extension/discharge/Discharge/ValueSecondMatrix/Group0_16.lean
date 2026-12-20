import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S256
import Discharge.ValueSecondMatrix.S257
import Discharge.ValueSecondMatrix.S258
import Discharge.ValueSecondMatrix.S259
import Discharge.ValueSecondMatrix.S260
import Discharge.ValueSecondMatrix.S261
import Discharge.ValueSecondMatrix.S262
import Discharge.ValueSecondMatrix.S263
import Discharge.ValueSecondMatrix.S264
import Discharge.ValueSecondMatrix.S265
import Discharge.ValueSecondMatrix.S266
import Discharge.ValueSecondMatrix.S267
import Discharge.ValueSecondMatrix.S268
import Discharge.ValueSecondMatrix.S269
import Discharge.ValueSecondMatrix.S270
import Discharge.ValueSecondMatrix.S271

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_16

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S256.totals, S257.totals, S258.totals, S259.totals,
    S260.totals, S261.totals, S262.totals, S263.totals,
    S264.totals, S265.totals, S266.totals, S267.totals,
    S268.totals, S269.totals, S270.totals, S271.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 28913 29553 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S256.valid S257.valid)
                (Valid.join S258.valid S259.valid))
            (Valid.join
                (Valid.join S260.valid S261.valid)
                (Valid.join S262.valid S263.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S264.valid S265.valid)
                (Valid.join S266.valid S267.valid))
            (Valid.join
                (Valid.join S268.valid S269.valid)
                (Valid.join S270.valid S271.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_16
