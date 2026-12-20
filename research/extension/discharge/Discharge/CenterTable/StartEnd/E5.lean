import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem endL_s5_0 : checkEndLRangeFast 285 19 = true := by decide +kernel
private theorem endL_s5_1 : checkEndLRangeFast 304 19 = true := by decide +kernel
private theorem endL_s5_2 : checkEndLRangeFast 323 19 = true := by decide +kernel

theorem endL_shard_5 (c : Cell) (h1 : 285 ≤ c.i.val) (h2 : c.i.val < 342) :
    limitInt ≤ closedIRAt c.i.val c.j.val ∧
    ∃ p : Tag, p.val = bestPAt c.i.val c.j.val ∧
      ∀ x : Corner, (closedIRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.L c p x + D.outRay c x := by
  by_cases hc0 : c.i.val < 304
  · exact checkEndLRangeFast_sound 285 19 (by omega) endL_s5_0 c (by omega) hc0
  by_cases hc1 : c.i.val < 323
  · exact checkEndLRangeFast_sound 304 19 (by omega) endL_s5_1 c (by omega) hc1
  exact checkEndLRangeFast_sound 323 19 (by omega) endL_s5_2 c (by omega) h2

end Witsenhausen.Anchor.Discharge.CenterTable
