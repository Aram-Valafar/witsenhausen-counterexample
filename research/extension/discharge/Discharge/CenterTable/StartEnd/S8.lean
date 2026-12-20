import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem start_s8_0 : checkStartRangeFast 552 9 = true := by decide +kernel
private theorem start_s8_1 : checkStartRangeFast 561 9 = true := by decide +kernel
private theorem start_s8_2 : checkStartRangeFast 570 9 = true := by decide +kernel
private theorem start_s8_3 : checkStartRangeFast 579 9 = true := by decide +kernel
private theorem start_s8_4 : checkStartRangeFast 588 9 = true := by decide +kernel

theorem start_shard_8 (c : Cell) (h1 : 552 ≤ c.i.val) (h2 : c.i.val < 597) (q : Tag) (x : Corner) :
    D.L c q x + (priorJRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.inRay c x - D.p c q * D.h c x := by
  by_cases hc0 : c.i.val < 561
  · exact checkStartRangeFast_sound 552 9 (by omega) (by omega) start_s8_0 c (by omega) hc0 q x
  by_cases hc1 : c.i.val < 570
  · exact checkStartRangeFast_sound 561 9 (by omega) (by omega) start_s8_1 c (by omega) hc1 q x
  by_cases hc2 : c.i.val < 579
  · exact checkStartRangeFast_sound 570 9 (by omega) (by omega) start_s8_2 c (by omega) hc2 q x
  by_cases hc3 : c.i.val < 588
  · exact checkStartRangeFast_sound 579 9 (by omega) (by omega) start_s8_3 c (by omega) hc3 q x
  exact checkStartRangeFast_sound 588 9 (by omega) (by omega) start_s8_4 c (by omega) h2 q x

end Witsenhausen.Anchor.Discharge.CenterTable
