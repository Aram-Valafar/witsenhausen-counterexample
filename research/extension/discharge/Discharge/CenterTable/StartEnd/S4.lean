import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem start_s4_0 : checkStartRangeFast 372 9 = true := by decide +kernel
private theorem start_s4_1 : checkStartRangeFast 381 9 = true := by decide +kernel
private theorem start_s4_2 : checkStartRangeFast 390 9 = true := by decide +kernel
private theorem start_s4_3 : checkStartRangeFast 399 9 = true := by decide +kernel
private theorem start_s4_4 : checkStartRangeFast 408 9 = true := by decide +kernel

theorem start_shard_4 (c : Cell) (h1 : 372 ≤ c.i.val) (h2 : c.i.val < 417) (q : Tag) (x : Corner) :
    D.L c q x + (priorJRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.inRay c x - D.p c q * D.h c x := by
  by_cases hc0 : c.i.val < 381
  · exact checkStartRangeFast_sound 372 9 (by omega) (by omega) start_s4_0 c (by omega) hc0 q x
  by_cases hc1 : c.i.val < 390
  · exact checkStartRangeFast_sound 381 9 (by omega) (by omega) start_s4_1 c (by omega) hc1 q x
  by_cases hc2 : c.i.val < 399
  · exact checkStartRangeFast_sound 390 9 (by omega) (by omega) start_s4_2 c (by omega) hc2 q x
  by_cases hc3 : c.i.val < 408
  · exact checkStartRangeFast_sound 399 9 (by omega) (by omega) start_s4_3 c (by omega) hc3 q x
  exact checkStartRangeFast_sound 408 9 (by omega) (by omega) start_s4_4 c (by omega) h2 q x

end Witsenhausen.Anchor.Discharge.CenterTable
