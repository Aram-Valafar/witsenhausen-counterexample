import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem start_s7_0 : checkStartRangeFast 507 9 = true := by decide +kernel
private theorem start_s7_1 : checkStartRangeFast 516 9 = true := by decide +kernel
private theorem start_s7_2 : checkStartRangeFast 525 9 = true := by decide +kernel
private theorem start_s7_3 : checkStartRangeFast 534 9 = true := by decide +kernel
private theorem start_s7_4 : checkStartRangeFast 543 9 = true := by decide +kernel

theorem start_shard_7 (c : Cell) (h1 : 507 ≤ c.i.val) (h2 : c.i.val < 552) (q : Tag) (x : Corner) :
    D.L c q x + (priorJRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.inRay c x - D.p c q * D.h c x := by
  by_cases hc0 : c.i.val < 516
  · exact checkStartRangeFast_sound 507 9 (by omega) (by omega) start_s7_0 c (by omega) hc0 q x
  by_cases hc1 : c.i.val < 525
  · exact checkStartRangeFast_sound 516 9 (by omega) (by omega) start_s7_1 c (by omega) hc1 q x
  by_cases hc2 : c.i.val < 534
  · exact checkStartRangeFast_sound 525 9 (by omega) (by omega) start_s7_2 c (by omega) hc2 q x
  by_cases hc3 : c.i.val < 543
  · exact checkStartRangeFast_sound 534 9 (by omega) (by omega) start_s7_3 c (by omega) hc3 q x
  exact checkStartRangeFast_sound 543 9 (by omega) (by omega) start_s7_4 c (by omega) h2 q x

end Witsenhausen.Anchor.Discharge.CenterTable
