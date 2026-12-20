import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem start_s10_0 : checkStartRangeFast 642 9 = true := by decide +kernel
private theorem start_s10_1 : checkStartRangeFast 651 9 = true := by decide +kernel
private theorem start_s10_2 : checkStartRangeFast 660 9 = true := by decide +kernel
private theorem start_s10_3 : checkStartRangeFast 669 9 = true := by decide +kernel
private theorem start_s10_4 : checkStartRangeFast 678 9 = true := by decide +kernel

theorem start_shard_10 (c : Cell) (h1 : 642 ≤ c.i.val) (h2 : c.i.val < 687) (q : Tag) (x : Corner) :
    D.L c q x + (priorJRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.inRay c x - D.p c q * D.h c x := by
  by_cases hc0 : c.i.val < 651
  · exact checkStartRangeFast_sound 642 9 (by omega) (by omega) start_s10_0 c (by omega) hc0 q x
  by_cases hc1 : c.i.val < 660
  · exact checkStartRangeFast_sound 651 9 (by omega) (by omega) start_s10_1 c (by omega) hc1 q x
  by_cases hc2 : c.i.val < 669
  · exact checkStartRangeFast_sound 660 9 (by omega) (by omega) start_s10_2 c (by omega) hc2 q x
  by_cases hc3 : c.i.val < 678
  · exact checkStartRangeFast_sound 669 9 (by omega) (by omega) start_s10_3 c (by omega) hc3 q x
  exact checkStartRangeFast_sound 678 9 (by omega) (by omega) start_s10_4 c (by omega) h2 q x

end Witsenhausen.Anchor.Discharge.CenterTable
