import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S352
import Discharge.ValueSecondMatrix.S353
import Discharge.ValueSecondMatrix.S354
import Discharge.ValueSecondMatrix.S355
import Discharge.ValueSecondMatrix.S356
import Discharge.ValueSecondMatrix.S357
import Discharge.ValueSecondMatrix.S358
import Discharge.ValueSecondMatrix.S359
import Discharge.ValueSecondMatrix.S360
import Discharge.ValueSecondMatrix.S361
import Discharge.ValueSecondMatrix.S362
import Discharge.ValueSecondMatrix.S363
import Discharge.ValueSecondMatrix.S364
import Discharge.ValueSecondMatrix.S365
import Discharge.ValueSecondMatrix.S366
import Discharge.ValueSecondMatrix.S367

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_22

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S352.totals, S353.totals, S354.totals, S355.totals,
    S356.totals, S357.totals, S358.totals, S359.totals,
    S360.totals, S361.totals, S362.totals, S363.totals,
    S364.totals, S365.totals, S366.totals, S367.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 32753 33393 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S352.valid S353.valid)
                (Valid.join S354.valid S355.valid))
            (Valid.join
                (Valid.join S356.valid S357.valid)
                (Valid.join S358.valid S359.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S360.valid S361.valid)
                (Valid.join S362.valid S363.valid))
            (Valid.join
                (Valid.join S364.valid S365.valid)
                (Valid.join S366.valid S367.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_22
