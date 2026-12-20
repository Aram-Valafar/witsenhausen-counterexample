import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem endL_s15_0 : checkEndLRangeFast 855 19 = true := by decide +kernel
private theorem endL_s15_1 : checkEndLRangeFast 874 19 = true := by decide +kernel
private theorem endL_s15_2 : checkEndLRangeFast 893 19 = true := by decide +kernel

theorem endL_shard_15 (c : Cell) (h1 : 855 ≤ c.i.val) (h2 : c.i.val < 912) :
    limitInt ≤ closedIRAt c.i.val c.j.val ∧
    ∃ p : Tag, p.val = bestPAt c.i.val c.j.val ∧
      ∀ x : Corner, (closedIRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.L c p x + D.outRay c x := by
  by_cases hc0 : c.i.val < 874
  · exact checkEndLRangeFast_sound 855 19 (by omega) endL_s15_0 c (by omega) hc0
  by_cases hc1 : c.i.val < 893
  · exact checkEndLRangeFast_sound 874 19 (by omega) endL_s15_1 c (by omega) hc1
  exact checkEndLRangeFast_sound 893 19 (by omega) endL_s15_2 c (by omega) h2

end Witsenhausen.Anchor.Discharge.CenterTable
