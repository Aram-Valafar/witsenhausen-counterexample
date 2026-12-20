import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem endL_s6_0 : checkEndLRangeFast 342 19 = true := by decide +kernel
private theorem endL_s6_1 : checkEndLRangeFast 361 19 = true := by decide +kernel
private theorem endL_s6_2 : checkEndLRangeFast 380 19 = true := by decide +kernel

theorem endL_shard_6 (c : Cell) (h1 : 342 ≤ c.i.val) (h2 : c.i.val < 399) :
    limitInt ≤ closedIRAt c.i.val c.j.val ∧
    ∃ p : Tag, p.val = bestPAt c.i.val c.j.val ∧
      ∀ x : Corner, (closedIRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.L c p x + D.outRay c x := by
  by_cases hc0 : c.i.val < 361
  · exact checkEndLRangeFast_sound 342 19 (by omega) endL_s6_0 c (by omega) hc0
  by_cases hc1 : c.i.val < 380
  · exact checkEndLRangeFast_sound 361 19 (by omega) endL_s6_1 c (by omega) hc1
  exact checkEndLRangeFast_sound 380 19 (by omega) endL_s6_2 c (by omega) h2

end Witsenhausen.Anchor.Discharge.CenterTable
