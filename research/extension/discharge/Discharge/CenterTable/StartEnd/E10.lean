import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem endL_s10_0 : checkEndLRangeFast 570 19 = true := by decide +kernel
private theorem endL_s10_1 : checkEndLRangeFast 589 19 = true := by decide +kernel
private theorem endL_s10_2 : checkEndLRangeFast 608 19 = true := by decide +kernel

theorem endL_shard_10 (c : Cell) (h1 : 570 ≤ c.i.val) (h2 : c.i.val < 627) :
    limitInt ≤ closedIRAt c.i.val c.j.val ∧
    ∃ p : Tag, p.val = bestPAt c.i.val c.j.val ∧
      ∀ x : Corner, (closedIRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.L c p x + D.outRay c x := by
  by_cases hc0 : c.i.val < 589
  · exact checkEndLRangeFast_sound 570 19 (by omega) endL_s10_0 c (by omega) hc0
  by_cases hc1 : c.i.val < 608
  · exact checkEndLRangeFast_sound 589 19 (by omega) endL_s10_1 c (by omega) hc1
  exact checkEndLRangeFast_sound 608 19 (by omega) endL_s10_2 c (by omega) h2

end Witsenhausen.Anchor.Discharge.CenterTable
