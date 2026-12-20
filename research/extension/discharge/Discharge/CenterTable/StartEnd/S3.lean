import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem start_s3_0 : checkStartRangeFast 327 9 = true := by decide +kernel
private theorem start_s3_1 : checkStartRangeFast 336 9 = true := by decide +kernel
private theorem start_s3_2 : checkStartRangeFast 345 9 = true := by decide +kernel
private theorem start_s3_3 : checkStartRangeFast 354 9 = true := by decide +kernel
private theorem start_s3_4 : checkStartRangeFast 363 9 = true := by decide +kernel

theorem start_shard_3 (c : Cell) (h1 : 327 ≤ c.i.val) (h2 : c.i.val < 372) (q : Tag) (x : Corner) :
    D.L c q x + (priorJRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.inRay c x - D.p c q * D.h c x := by
  by_cases hc0 : c.i.val < 336
  · exact checkStartRangeFast_sound 327 9 (by omega) (by omega) start_s3_0 c (by omega) hc0 q x
  by_cases hc1 : c.i.val < 345
  · exact checkStartRangeFast_sound 336 9 (by omega) (by omega) start_s3_1 c (by omega) hc1 q x
  by_cases hc2 : c.i.val < 354
  · exact checkStartRangeFast_sound 345 9 (by omega) (by omega) start_s3_2 c (by omega) hc2 q x
  by_cases hc3 : c.i.val < 363
  · exact checkStartRangeFast_sound 354 9 (by omega) (by omega) start_s3_3 c (by omega) hc3 q x
  exact checkStartRangeFast_sound 363 9 (by omega) (by omega) start_s3_4 c (by omega) h2 q x

end Witsenhausen.Anchor.Discharge.CenterTable
