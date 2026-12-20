import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem endL_s4_0 : checkEndLRangeFast 228 19 = true := by decide +kernel
private theorem endL_s4_1 : checkEndLRangeFast 247 19 = true := by decide +kernel
private theorem endL_s4_2 : checkEndLRangeFast 266 19 = true := by decide +kernel

theorem endL_shard_4 (c : Cell) (h1 : 228 ≤ c.i.val) (h2 : c.i.val < 285) :
    limitInt ≤ closedIRAt c.i.val c.j.val ∧
    ∃ p : Tag, p.val = bestPAt c.i.val c.j.val ∧
      ∀ x : Corner, (closedIRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.L c p x + D.outRay c x := by
  by_cases hc0 : c.i.val < 247
  · exact checkEndLRangeFast_sound 228 19 (by omega) endL_s4_0 c (by omega) hc0
  by_cases hc1 : c.i.val < 266
  · exact checkEndLRangeFast_sound 247 19 (by omega) endL_s4_1 c (by omega) hc1
  exact checkEndLRangeFast_sound 266 19 (by omega) endL_s4_2 c (by omega) h2

end Witsenhausen.Anchor.Discharge.CenterTable
