import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem endL_s0_0 : checkEndLRangeFast 0 19 = true := by decide +kernel
private theorem endL_s0_1 : checkEndLRangeFast 19 19 = true := by decide +kernel
private theorem endL_s0_2 : checkEndLRangeFast 38 19 = true := by decide +kernel

theorem endL_shard_0 (c : Cell) (h1 : 0 ≤ c.i.val) (h2 : c.i.val < 57) :
    limitInt ≤ closedIRAt c.i.val c.j.val ∧
    ∃ p : Tag, p.val = bestPAt c.i.val c.j.val ∧
      ∀ x : Corner, (closedIRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.L c p x + D.outRay c x := by
  by_cases hc0 : c.i.val < 19
  · exact checkEndLRangeFast_sound 0 19 (by omega) endL_s0_0 c (by omega) hc0
  by_cases hc1 : c.i.val < 38
  · exact checkEndLRangeFast_sound 19 19 (by omega) endL_s0_1 c (by omega) hc1
  exact checkEndLRangeFast_sound 38 19 (by omega) endL_s0_2 c (by omega) h2

end Witsenhausen.Anchor.Discharge.CenterTable
