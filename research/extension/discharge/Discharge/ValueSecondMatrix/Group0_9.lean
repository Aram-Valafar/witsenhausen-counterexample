import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S144
import Discharge.ValueSecondMatrix.S145
import Discharge.ValueSecondMatrix.S146
import Discharge.ValueSecondMatrix.S147
import Discharge.ValueSecondMatrix.S148
import Discharge.ValueSecondMatrix.S149
import Discharge.ValueSecondMatrix.S150
import Discharge.ValueSecondMatrix.S151
import Discharge.ValueSecondMatrix.S152
import Discharge.ValueSecondMatrix.S153
import Discharge.ValueSecondMatrix.S154
import Discharge.ValueSecondMatrix.S155
import Discharge.ValueSecondMatrix.S156
import Discharge.ValueSecondMatrix.S157
import Discharge.ValueSecondMatrix.S158
import Discharge.ValueSecondMatrix.S159

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_9

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S144.totals, S145.totals, S146.totals, S147.totals,
    S148.totals, S149.totals, S150.totals, S151.totals,
    S152.totals, S153.totals, S154.totals, S155.totals,
    S156.totals, S157.totals, S158.totals, S159.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 22161 23441 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S144.valid S145.valid)
                (Valid.join S146.valid S147.valid))
            (Valid.join
                (Valid.join S148.valid S149.valid)
                (Valid.join S150.valid S151.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S152.valid S153.valid)
                (Valid.join S154.valid S155.valid))
            (Valid.join
                (Valid.join S156.valid S157.valid)
                (Valid.join S158.valid S159.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_9
