import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.S192
import Discharge.ValueSecondMatrix.S193
import Discharge.ValueSecondMatrix.S194
import Discharge.ValueSecondMatrix.S195
import Discharge.ValueSecondMatrix.S196
import Discharge.ValueSecondMatrix.S197
import Discharge.ValueSecondMatrix.S198
import Discharge.ValueSecondMatrix.S199
import Discharge.ValueSecondMatrix.S200
import Discharge.ValueSecondMatrix.S201
import Discharge.ValueSecondMatrix.S202
import Discharge.ValueSecondMatrix.S203
import Discharge.ValueSecondMatrix.S204
import Discharge.ValueSecondMatrix.S205
import Discharge.ValueSecondMatrix.S206
import Discharge.ValueSecondMatrix.S207

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_12

open Chunks SiteEval

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S192.totals, S193.totals, S194.totals, S195.totals,
    S196.totals, S197.totals, S198.totals, S199.totals,
    S200.totals, S201.totals, S202.totals, S203.totals,
    S204.totals, S205.totals, S206.totals, S207.totals]
  let sum := values.foldl (List.zipWith Nat.add) zeroAcc
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 26001 26993 totals :=
  Valid.sum_eq
    (Valid.join
        (Valid.join
            (Valid.join
                (Valid.join S192.valid S193.valid)
                (Valid.join S194.valid S195.valid))
            (Valid.join
                (Valid.join S196.valid S197.valid)
                (Valid.join S198.valid S199.valid)))
        (Valid.join
            (Valid.join
                (Valid.join S200.valid S201.valid)
                (Valid.join S202.valid S203.valid))
            (Valid.join
                (Valid.join S204.valid S205.valid)
                (Valid.join S206.valid S207.valid)))) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Group0_12
