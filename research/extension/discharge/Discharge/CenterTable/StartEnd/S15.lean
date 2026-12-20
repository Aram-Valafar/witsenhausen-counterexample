import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem start_s15_0 : checkStartRangeFast 867 9 = true := by decide +kernel
private theorem start_s15_1 : checkStartRangeFast 876 9 = true := by decide +kernel
private theorem start_s15_2 : checkStartRangeFast 885 9 = true := by decide +kernel
private theorem start_s15_3 : checkStartRangeFast 894 9 = true := by decide +kernel
private theorem start_s15_4 : checkStartRangeFast 903 9 = true := by decide +kernel

theorem start_shard_15 (c : Cell) (h1 : 867 ≤ c.i.val) (h2 : c.i.val < 912) (q : Tag) (x : Corner) :
    D.L c q x + (priorJRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.inRay c x - D.p c q * D.h c x := by
  by_cases hc0 : c.i.val < 876
  · exact checkStartRangeFast_sound 867 9 (by omega) (by omega) start_s15_0 c (by omega) hc0 q x
  by_cases hc1 : c.i.val < 885
  · exact checkStartRangeFast_sound 876 9 (by omega) (by omega) start_s15_1 c (by omega) hc1 q x
  by_cases hc2 : c.i.val < 894
  · exact checkStartRangeFast_sound 885 9 (by omega) (by omega) start_s15_2 c (by omega) hc2 q x
  by_cases hc3 : c.i.val < 903
  · exact checkStartRangeFast_sound 894 9 (by omega) (by omega) start_s15_3 c (by omega) hc3 q x
  exact checkStartRangeFast_sound 903 9 (by omega) (by omega) start_s15_4 c (by omega) h2 q x

end Witsenhausen.Anchor.Discharge.CenterTable
