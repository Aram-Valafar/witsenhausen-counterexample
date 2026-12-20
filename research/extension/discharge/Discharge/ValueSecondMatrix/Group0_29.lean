import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S464
import Discharge.ValueSecondMatrix.S465
import Discharge.ValueSecondMatrix.S466
import Discharge.ValueSecondMatrix.S467
import Discharge.ValueSecondMatrix.S468
import Discharge.ValueSecondMatrix.S469
import Discharge.ValueSecondMatrix.S470
import Discharge.ValueSecondMatrix.S471
import Discharge.ValueSecondMatrix.S472
import Discharge.ValueSecondMatrix.S473
import Discharge.ValueSecondMatrix.S474
import Discharge.ValueSecondMatrix.S475
import Discharge.ValueSecondMatrix.S476
import Discharge.ValueSecondMatrix.S477
import Discharge.ValueSecondMatrix.S478
import Discharge.ValueSecondMatrix.S479

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_29

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S464.totals, S465.totals, S466.totals, S467.totals,
    S468.totals, S469.totals, S470.totals, S471.totals,
    S472.totals, S473.totals, S474.totals, S475.totals,
    S476.totals, S477.totals, S478.totals, S479.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 37233 37873 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S464.valid S465.valid)
                (Valid.join S466.valid S467.valid))
            (Valid.join
                (Valid.join S468.valid S469.valid)
                (Valid.join S470.valid S471.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S472.valid S473.valid)
                (Valid.join S474.valid S475.valid))
            (Valid.join
                (Valid.join S476.valid S477.valid)
                (Valid.join S478.valid S479.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_29
