import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem endL_s2_0 : checkEndLRangeFast 114 19 = true := by decide +kernel
private theorem endL_s2_1 : checkEndLRangeFast 133 19 = true := by decide +kernel
private theorem endL_s2_2 : checkEndLRangeFast 152 19 = true := by decide +kernel

theorem endL_shard_2 (c : Cell) (h1 : 114 ≤ c.i.val) (h2 : c.i.val < 171) :
    limitInt ≤ closedIRAt c.i.val c.j.val ∧
    ∃ p : Tag, p.val = bestPAt c.i.val c.j.val ∧
      ∀ x : Corner, (closedIRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.L c p x + D.outRay c x := by
  by_cases hc0 : c.i.val < 133
  · exact checkEndLRangeFast_sound 114 19 (by omega) endL_s2_0 c (by omega) hc0
  by_cases hc1 : c.i.val < 152
  · exact checkEndLRangeFast_sound 133 19 (by omega) endL_s2_1 c (by omega) hc1
  exact checkEndLRangeFast_sound 152 19 (by omega) endL_s2_2 c (by omega) h2

end Witsenhausen.Anchor.Discharge.CenterTable
