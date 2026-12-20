import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem start_s13_0 : checkStartRangeFast 777 9 = true := by decide +kernel
private theorem start_s13_1 : checkStartRangeFast 786 9 = true := by decide +kernel
private theorem start_s13_2 : checkStartRangeFast 795 9 = true := by decide +kernel
private theorem start_s13_3 : checkStartRangeFast 804 9 = true := by decide +kernel
private theorem start_s13_4 : checkStartRangeFast 813 9 = true := by decide +kernel

theorem start_shard_13 (c : Cell) (h1 : 777 ≤ c.i.val) (h2 : c.i.val < 822) (q : Tag) (x : Corner) :
    D.L c q x + (priorJRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.inRay c x - D.p c q * D.h c x := by
  by_cases hc0 : c.i.val < 786
  · exact checkStartRangeFast_sound 777 9 (by omega) (by omega) start_s13_0 c (by omega) hc0 q x
  by_cases hc1 : c.i.val < 795
  · exact checkStartRangeFast_sound 786 9 (by omega) (by omega) start_s13_1 c (by omega) hc1 q x
  by_cases hc2 : c.i.val < 804
  · exact checkStartRangeFast_sound 795 9 (by omega) (by omega) start_s13_2 c (by omega) hc2 q x
  by_cases hc3 : c.i.val < 813
  · exact checkStartRangeFast_sound 804 9 (by omega) (by omega) start_s13_3 c (by omega) hc3 q x
  exact checkStartRangeFast_sound 813 9 (by omega) (by omega) start_s13_4 c (by omega) h2 q x

end Witsenhausen.Anchor.Discharge.CenterTable
