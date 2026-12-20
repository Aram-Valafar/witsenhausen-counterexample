import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem endL_s11_0 : checkEndLRangeFast 627 19 = true := by decide +kernel
private theorem endL_s11_1 : checkEndLRangeFast 646 19 = true := by decide +kernel
private theorem endL_s11_2 : checkEndLRangeFast 665 19 = true := by decide +kernel

theorem endL_shard_11 (c : Cell) (h1 : 627 ≤ c.i.val) (h2 : c.i.val < 684) :
    limitInt ≤ closedIRAt c.i.val c.j.val ∧
    ∃ p : Tag, p.val = bestPAt c.i.val c.j.val ∧
      ∀ x : Corner, (closedIRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.L c p x + D.outRay c x := by
  by_cases hc0 : c.i.val < 646
  · exact checkEndLRangeFast_sound 627 19 (by omega) endL_s11_0 c (by omega) hc0
  by_cases hc1 : c.i.val < 665
  · exact checkEndLRangeFast_sound 646 19 (by omega) endL_s11_1 c (by omega) hc1
  exact checkEndLRangeFast_sound 665 19 (by omega) endL_s11_2 c (by omega) h2

end Witsenhausen.Anchor.Discharge.CenterTable
