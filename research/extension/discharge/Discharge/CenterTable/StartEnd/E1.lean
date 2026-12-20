import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem endL_s1_0 : checkEndLRangeFast 57 19 = true := by decide +kernel
private theorem endL_s1_1 : checkEndLRangeFast 76 19 = true := by decide +kernel
private theorem endL_s1_2 : checkEndLRangeFast 95 19 = true := by decide +kernel

theorem endL_shard_1 (c : Cell) (h1 : 57 ≤ c.i.val) (h2 : c.i.val < 114) :
    limitInt ≤ closedIRAt c.i.val c.j.val ∧
    ∃ p : Tag, p.val = bestPAt c.i.val c.j.val ∧
      ∀ x : Corner, (closedIRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.L c p x + D.outRay c x := by
  by_cases hc0 : c.i.val < 76
  · exact checkEndLRangeFast_sound 57 19 (by omega) endL_s1_0 c (by omega) hc0
  by_cases hc1 : c.i.val < 95
  · exact checkEndLRangeFast_sound 76 19 (by omega) endL_s1_1 c (by omega) hc1
  exact checkEndLRangeFast_sound 95 19 (by omega) endL_s1_2 c (by omega) h2

end Witsenhausen.Anchor.Discharge.CenterTable
