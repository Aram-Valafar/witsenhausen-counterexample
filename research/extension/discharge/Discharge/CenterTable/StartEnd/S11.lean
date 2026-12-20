import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem start_s11_0 : checkStartRangeFast 687 9 = true := by decide +kernel
private theorem start_s11_1 : checkStartRangeFast 696 9 = true := by decide +kernel
private theorem start_s11_2 : checkStartRangeFast 705 9 = true := by decide +kernel
private theorem start_s11_3 : checkStartRangeFast 714 9 = true := by decide +kernel
private theorem start_s11_4 : checkStartRangeFast 723 9 = true := by decide +kernel

theorem start_shard_11 (c : Cell) (h1 : 687 ≤ c.i.val) (h2 : c.i.val < 732) (q : Tag) (x : Corner) :
    D.L c q x + (priorJRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.inRay c x - D.p c q * D.h c x := by
  by_cases hc0 : c.i.val < 696
  · exact checkStartRangeFast_sound 687 9 (by omega) (by omega) start_s11_0 c (by omega) hc0 q x
  by_cases hc1 : c.i.val < 705
  · exact checkStartRangeFast_sound 696 9 (by omega) (by omega) start_s11_1 c (by omega) hc1 q x
  by_cases hc2 : c.i.val < 714
  · exact checkStartRangeFast_sound 705 9 (by omega) (by omega) start_s11_2 c (by omega) hc2 q x
  by_cases hc3 : c.i.val < 723
  · exact checkStartRangeFast_sound 714 9 (by omega) (by omega) start_s11_3 c (by omega) hc3 q x
  exact checkStartRangeFast_sound 723 9 (by omega) (by omega) start_s11_4 c (by omega) h2 q x

end Witsenhausen.Anchor.Discharge.CenterTable
