import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S96
import Discharge.ValueSecondMatrix.S97
import Discharge.ValueSecondMatrix.S98
import Discharge.ValueSecondMatrix.S99
import Discharge.ValueSecondMatrix.S100
import Discharge.ValueSecondMatrix.S101
import Discharge.ValueSecondMatrix.S102
import Discharge.ValueSecondMatrix.S103
import Discharge.ValueSecondMatrix.S104
import Discharge.ValueSecondMatrix.S105
import Discharge.ValueSecondMatrix.S106
import Discharge.ValueSecondMatrix.S107
import Discharge.ValueSecondMatrix.S108
import Discharge.ValueSecondMatrix.S109
import Discharge.ValueSecondMatrix.S110
import Discharge.ValueSecondMatrix.S111

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_6

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S96.totals, S97.totals, S98.totals, S99.totals,
    S100.totals, S101.totals, S102.totals, S103.totals,
    S104.totals, S105.totals, S106.totals, S107.totals,
    S108.totals, S109.totals, S110.totals, S111.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 15361 17921 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S96.valid S97.valid)
                (Valid.join S98.valid S99.valid))
            (Valid.join
                (Valid.join S100.valid S101.valid)
                (Valid.join S102.valid S103.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S104.valid S105.valid)
                (Valid.join S106.valid S107.valid))
            (Valid.join
                (Valid.join S108.valid S109.valid)
                (Valid.join S110.valid S111.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_6
