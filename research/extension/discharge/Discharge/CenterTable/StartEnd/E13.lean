import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem endL_s13_0 : checkEndLRangeFast 741 19 = true := by decide +kernel
private theorem endL_s13_1 : checkEndLRangeFast 760 19 = true := by decide +kernel
private theorem endL_s13_2 : checkEndLRangeFast 779 19 = true := by decide +kernel

theorem endL_shard_13 (c : Cell) (h1 : 741 ≤ c.i.val) (h2 : c.i.val < 798) :
    limitInt ≤ closedIRAt c.i.val c.j.val ∧
    ∃ p : Tag, p.val = bestPAt c.i.val c.j.val ∧
      ∀ x : Corner, (closedIRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.L c p x + D.outRay c x := by
  by_cases hc0 : c.i.val < 760
  · exact checkEndLRangeFast_sound 741 19 (by omega) endL_s13_0 c (by omega) hc0
  by_cases hc1 : c.i.val < 779
  · exact checkEndLRangeFast_sound 760 19 (by omega) endL_s13_1 c (by omega) hc1
  exact checkEndLRangeFast_sound 779 19 (by omega) endL_s13_2 c (by omega) h2

end Witsenhausen.Anchor.Discharge.CenterTable
