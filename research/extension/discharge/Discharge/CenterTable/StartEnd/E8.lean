import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem endL_s8_0 : checkEndLRangeFast 456 19 = true := by decide +kernel
private theorem endL_s8_1 : checkEndLRangeFast 475 19 = true := by decide +kernel
private theorem endL_s8_2 : checkEndLRangeFast 494 19 = true := by decide +kernel

theorem endL_shard_8 (c : Cell) (h1 : 456 ≤ c.i.val) (h2 : c.i.val < 513) :
    limitInt ≤ closedIRAt c.i.val c.j.val ∧
    ∃ p : Tag, p.val = bestPAt c.i.val c.j.val ∧
      ∀ x : Corner, (closedIRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.L c p x + D.outRay c x := by
  by_cases hc0 : c.i.val < 475
  · exact checkEndLRangeFast_sound 456 19 (by omega) endL_s8_0 c (by omega) hc0
  by_cases hc1 : c.i.val < 494
  · exact checkEndLRangeFast_sound 475 19 (by omega) endL_s8_1 c (by omega) hc1
  exact checkEndLRangeFast_sound 494 19 (by omega) endL_s8_2 c (by omega) h2

end Witsenhausen.Anchor.Discharge.CenterTable
