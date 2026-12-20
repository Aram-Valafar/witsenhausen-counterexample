import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem start_s6_0 : checkStartRangeFast 462 9 = true := by decide +kernel
private theorem start_s6_1 : checkStartRangeFast 471 9 = true := by decide +kernel
private theorem start_s6_2 : checkStartRangeFast 480 9 = true := by decide +kernel
private theorem start_s6_3 : checkStartRangeFast 489 9 = true := by decide +kernel
private theorem start_s6_4 : checkStartRangeFast 498 9 = true := by decide +kernel

theorem start_shard_6 (c : Cell) (h1 : 462 ≤ c.i.val) (h2 : c.i.val < 507) (q : Tag) (x : Corner) :
    D.L c q x + (priorJRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.inRay c x - D.p c q * D.h c x := by
  by_cases hc0 : c.i.val < 471
  · exact checkStartRangeFast_sound 462 9 (by omega) (by omega) start_s6_0 c (by omega) hc0 q x
  by_cases hc1 : c.i.val < 480
  · exact checkStartRangeFast_sound 471 9 (by omega) (by omega) start_s6_1 c (by omega) hc1 q x
  by_cases hc2 : c.i.val < 489
  · exact checkStartRangeFast_sound 480 9 (by omega) (by omega) start_s6_2 c (by omega) hc2 q x
  by_cases hc3 : c.i.val < 498
  · exact checkStartRangeFast_sound 489 9 (by omega) (by omega) start_s6_3 c (by omega) hc3 q x
  exact checkStartRangeFast_sound 498 9 (by omega) (by omega) start_s6_4 c (by omega) h2 q x

end Witsenhausen.Anchor.Discharge.CenterTable
