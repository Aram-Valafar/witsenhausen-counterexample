import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S32
import Discharge.ValueSecondMatrix.S33
import Discharge.ValueSecondMatrix.S34
import Discharge.ValueSecondMatrix.S35
import Discharge.ValueSecondMatrix.S36
import Discharge.ValueSecondMatrix.S37
import Discharge.ValueSecondMatrix.S38
import Discharge.ValueSecondMatrix.S39
import Discharge.ValueSecondMatrix.S40
import Discharge.ValueSecondMatrix.S41
import Discharge.ValueSecondMatrix.S42
import Discharge.ValueSecondMatrix.S43
import Discharge.ValueSecondMatrix.S44
import Discharge.ValueSecondMatrix.S45
import Discharge.ValueSecondMatrix.S46
import Discharge.ValueSecondMatrix.S47

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_2

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S32.totals, S33.totals, S34.totals, S35.totals,
    S36.totals, S37.totals, S38.totals, S39.totals,
    S40.totals, S41.totals, S42.totals, S43.totals,
    S44.totals, S45.totals, S46.totals, S47.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 5121 7681 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S32.valid S33.valid)
                (Valid.join S34.valid S35.valid))
            (Valid.join
                (Valid.join S36.valid S37.valid)
                (Valid.join S38.valid S39.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S40.valid S41.valid)
                (Valid.join S42.valid S43.valid))
            (Valid.join
                (Valid.join S44.valid S45.valid)
                (Valid.join S46.valid S47.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_2
