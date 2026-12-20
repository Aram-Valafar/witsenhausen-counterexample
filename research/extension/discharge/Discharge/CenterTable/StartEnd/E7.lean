import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem endL_s7_0 : checkEndLRangeFast 399 19 = true := by decide +kernel
private theorem endL_s7_1 : checkEndLRangeFast 418 19 = true := by decide +kernel
private theorem endL_s7_2 : checkEndLRangeFast 437 19 = true := by decide +kernel

theorem endL_shard_7 (c : Cell) (h1 : 399 ≤ c.i.val) (h2 : c.i.val < 456) :
    limitInt ≤ closedIRAt c.i.val c.j.val ∧
    ∃ p : Tag, p.val = bestPAt c.i.val c.j.val ∧
      ∀ x : Corner, (closedIRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.L c p x + D.outRay c x := by
  by_cases hc0 : c.i.val < 418
  · exact checkEndLRangeFast_sound 399 19 (by omega) endL_s7_0 c (by omega) hc0
  by_cases hc1 : c.i.val < 437
  · exact checkEndLRangeFast_sound 418 19 (by omega) endL_s7_1 c (by omega) hc1
  exact checkEndLRangeFast_sound 437 19 (by omega) endL_s7_2 c (by omega) h2

end Witsenhausen.Anchor.Discharge.CenterTable
