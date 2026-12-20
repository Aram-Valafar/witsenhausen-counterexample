import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem start_s14_0 : checkStartRangeFast 822 9 = true := by decide +kernel
private theorem start_s14_1 : checkStartRangeFast 831 9 = true := by decide +kernel
private theorem start_s14_2 : checkStartRangeFast 840 9 = true := by decide +kernel
private theorem start_s14_3 : checkStartRangeFast 849 9 = true := by decide +kernel
private theorem start_s14_4 : checkStartRangeFast 858 9 = true := by decide +kernel

theorem start_shard_14 (c : Cell) (h1 : 822 ≤ c.i.val) (h2 : c.i.val < 867) (q : Tag) (x : Corner) :
    D.L c q x + (priorJRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.inRay c x - D.p c q * D.h c x := by
  by_cases hc0 : c.i.val < 831
  · exact checkStartRangeFast_sound 822 9 (by omega) (by omega) start_s14_0 c (by omega) hc0 q x
  by_cases hc1 : c.i.val < 840
  · exact checkStartRangeFast_sound 831 9 (by omega) (by omega) start_s14_1 c (by omega) hc1 q x
  by_cases hc2 : c.i.val < 849
  · exact checkStartRangeFast_sound 840 9 (by omega) (by omega) start_s14_2 c (by omega) hc2 q x
  by_cases hc3 : c.i.val < 858
  · exact checkStartRangeFast_sound 849 9 (by omega) (by omega) start_s14_3 c (by omega) hc3 q x
  exact checkStartRangeFast_sound 858 9 (by omega) (by omega) start_s14_4 c (by omega) h2 q x

end Witsenhausen.Anchor.Discharge.CenterTable
