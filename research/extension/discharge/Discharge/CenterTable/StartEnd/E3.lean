import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem endL_s3_0 : checkEndLRangeFast 171 19 = true := by decide +kernel
private theorem endL_s3_1 : checkEndLRangeFast 190 19 = true := by decide +kernel
private theorem endL_s3_2 : checkEndLRangeFast 209 19 = true := by decide +kernel

theorem endL_shard_3 (c : Cell) (h1 : 171 ≤ c.i.val) (h2 : c.i.val < 228) :
    limitInt ≤ closedIRAt c.i.val c.j.val ∧
    ∃ p : Tag, p.val = bestPAt c.i.val c.j.val ∧
      ∀ x : Corner, (closedIRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.L c p x + D.outRay c x := by
  by_cases hc0 : c.i.val < 190
  · exact checkEndLRangeFast_sound 171 19 (by omega) endL_s3_0 c (by omega) hc0
  by_cases hc1 : c.i.val < 209
  · exact checkEndLRangeFast_sound 190 19 (by omega) endL_s3_1 c (by omega) hc1
  exact checkEndLRangeFast_sound 209 19 (by omega) endL_s3_2 c (by omega) h2

end Witsenhausen.Anchor.Discharge.CenterTable
