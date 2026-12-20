import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem endL_s14_0 : checkEndLRangeFast 798 19 = true := by decide +kernel
private theorem endL_s14_1 : checkEndLRangeFast 817 19 = true := by decide +kernel
private theorem endL_s14_2 : checkEndLRangeFast 836 19 = true := by decide +kernel

theorem endL_shard_14 (c : Cell) (h1 : 798 ≤ c.i.val) (h2 : c.i.val < 855) :
    limitInt ≤ closedIRAt c.i.val c.j.val ∧
    ∃ p : Tag, p.val = bestPAt c.i.val c.j.val ∧
      ∀ x : Corner, (closedIRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.L c p x + D.outRay c x := by
  by_cases hc0 : c.i.val < 817
  · exact checkEndLRangeFast_sound 798 19 (by omega) endL_s14_0 c (by omega) hc0
  by_cases hc1 : c.i.val < 836
  · exact checkEndLRangeFast_sound 817 19 (by omega) endL_s14_1 c (by omega) hc1
  exact checkEndLRangeFast_sound 836 19 (by omega) endL_s14_2 c (by omega) h2

end Witsenhausen.Anchor.Discharge.CenterTable
