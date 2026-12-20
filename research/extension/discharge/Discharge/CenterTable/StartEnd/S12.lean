import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem start_s12_0 : checkStartRangeFast 732 9 = true := by decide +kernel
private theorem start_s12_1 : checkStartRangeFast 741 9 = true := by decide +kernel
private theorem start_s12_2 : checkStartRangeFast 750 9 = true := by decide +kernel
private theorem start_s12_3 : checkStartRangeFast 759 9 = true := by decide +kernel
private theorem start_s12_4 : checkStartRangeFast 768 9 = true := by decide +kernel

theorem start_shard_12 (c : Cell) (h1 : 732 ≤ c.i.val) (h2 : c.i.val < 777) (q : Tag) (x : Corner) :
    D.L c q x + (priorJRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.inRay c x - D.p c q * D.h c x := by
  by_cases hc0 : c.i.val < 741
  · exact checkStartRangeFast_sound 732 9 (by omega) (by omega) start_s12_0 c (by omega) hc0 q x
  by_cases hc1 : c.i.val < 750
  · exact checkStartRangeFast_sound 741 9 (by omega) (by omega) start_s12_1 c (by omega) hc1 q x
  by_cases hc2 : c.i.val < 759
  · exact checkStartRangeFast_sound 750 9 (by omega) (by omega) start_s12_2 c (by omega) hc2 q x
  by_cases hc3 : c.i.val < 768
  · exact checkStartRangeFast_sound 759 9 (by omega) (by omega) start_s12_3 c (by omega) hc3 q x
  exact checkStartRangeFast_sound 768 9 (by omega) (by omega) start_s12_4 c (by omega) h2 q x

end Witsenhausen.Anchor.Discharge.CenterTable
