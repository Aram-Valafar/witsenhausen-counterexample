import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem start_s2_0 : checkStartRangeFast 282 9 = true := by decide +kernel
private theorem start_s2_1 : checkStartRangeFast 291 9 = true := by decide +kernel
private theorem start_s2_2 : checkStartRangeFast 300 9 = true := by decide +kernel
private theorem start_s2_3 : checkStartRangeFast 309 9 = true := by decide +kernel
private theorem start_s2_4 : checkStartRangeFast 318 9 = true := by decide +kernel

theorem start_shard_2 (c : Cell) (h1 : 282 ≤ c.i.val) (h2 : c.i.val < 327) (q : Tag) (x : Corner) :
    D.L c q x + (priorJRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.inRay c x - D.p c q * D.h c x := by
  by_cases hc0 : c.i.val < 291
  · exact checkStartRangeFast_sound 282 9 (by omega) (by omega) start_s2_0 c (by omega) hc0 q x
  by_cases hc1 : c.i.val < 300
  · exact checkStartRangeFast_sound 291 9 (by omega) (by omega) start_s2_1 c (by omega) hc1 q x
  by_cases hc2 : c.i.val < 309
  · exact checkStartRangeFast_sound 300 9 (by omega) (by omega) start_s2_2 c (by omega) hc2 q x
  by_cases hc3 : c.i.val < 318
  · exact checkStartRangeFast_sound 309 9 (by omega) (by omega) start_s2_3 c (by omega) hc3 q x
  exact checkStartRangeFast_sound 318 9 (by omega) (by omega) start_s2_4 c (by omega) h2 q x

end Witsenhausen.Anchor.Discharge.CenterTable
