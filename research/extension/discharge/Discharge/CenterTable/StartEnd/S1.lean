import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem start_s1_0 : checkStartRangeFast 237 9 = true := by decide +kernel
private theorem start_s1_1 : checkStartRangeFast 246 9 = true := by decide +kernel
private theorem start_s1_2 : checkStartRangeFast 255 9 = true := by decide +kernel
private theorem start_s1_3 : checkStartRangeFast 264 9 = true := by decide +kernel
private theorem start_s1_4 : checkStartRangeFast 273 9 = true := by decide +kernel

theorem start_shard_1 (c : Cell) (h1 : 237 ≤ c.i.val) (h2 : c.i.val < 282) (q : Tag) (x : Corner) :
    D.L c q x + (priorJRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.inRay c x - D.p c q * D.h c x := by
  by_cases hc0 : c.i.val < 246
  · exact checkStartRangeFast_sound 237 9 (by omega) (by omega) start_s1_0 c (by omega) hc0 q x
  by_cases hc1 : c.i.val < 255
  · exact checkStartRangeFast_sound 246 9 (by omega) (by omega) start_s1_1 c (by omega) hc1 q x
  by_cases hc2 : c.i.val < 264
  · exact checkStartRangeFast_sound 255 9 (by omega) (by omega) start_s1_2 c (by omega) hc2 q x
  by_cases hc3 : c.i.val < 273
  · exact checkStartRangeFast_sound 264 9 (by omega) (by omega) start_s1_3 c (by omega) hc3 q x
  exact checkStartRangeFast_sound 273 9 (by omega) (by omega) start_s1_4 c (by omega) h2 q x

end Witsenhausen.Anchor.Discharge.CenterTable
