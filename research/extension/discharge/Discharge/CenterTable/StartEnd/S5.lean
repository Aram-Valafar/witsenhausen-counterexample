import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem start_s5_0 : checkStartRangeFast 417 9 = true := by decide +kernel
private theorem start_s5_1 : checkStartRangeFast 426 9 = true := by decide +kernel
private theorem start_s5_2 : checkStartRangeFast 435 9 = true := by decide +kernel
private theorem start_s5_3 : checkStartRangeFast 444 9 = true := by decide +kernel
private theorem start_s5_4 : checkStartRangeFast 453 9 = true := by decide +kernel

theorem start_shard_5 (c : Cell) (h1 : 417 ≤ c.i.val) (h2 : c.i.val < 462) (q : Tag) (x : Corner) :
    D.L c q x + (priorJRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.inRay c x - D.p c q * D.h c x := by
  by_cases hc0 : c.i.val < 426
  · exact checkStartRangeFast_sound 417 9 (by omega) (by omega) start_s5_0 c (by omega) hc0 q x
  by_cases hc1 : c.i.val < 435
  · exact checkStartRangeFast_sound 426 9 (by omega) (by omega) start_s5_1 c (by omega) hc1 q x
  by_cases hc2 : c.i.val < 444
  · exact checkStartRangeFast_sound 435 9 (by omega) (by omega) start_s5_2 c (by omega) hc2 q x
  by_cases hc3 : c.i.val < 453
  · exact checkStartRangeFast_sound 444 9 (by omega) (by omega) start_s5_3 c (by omega) hc3 q x
  exact checkStartRangeFast_sound 453 9 (by omega) (by omega) start_s5_4 c (by omega) h2 q x

end Witsenhausen.Anchor.Discharge.CenterTable
