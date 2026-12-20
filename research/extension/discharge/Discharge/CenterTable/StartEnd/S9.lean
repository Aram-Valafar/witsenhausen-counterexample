import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem start_s9_0 : checkStartRangeFast 597 9 = true := by decide +kernel
private theorem start_s9_1 : checkStartRangeFast 606 9 = true := by decide +kernel
private theorem start_s9_2 : checkStartRangeFast 615 9 = true := by decide +kernel
private theorem start_s9_3 : checkStartRangeFast 624 9 = true := by decide +kernel
private theorem start_s9_4 : checkStartRangeFast 633 9 = true := by decide +kernel

theorem start_shard_9 (c : Cell) (h1 : 597 ≤ c.i.val) (h2 : c.i.val < 642) (q : Tag) (x : Corner) :
    D.L c q x + (priorJRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.inRay c x - D.p c q * D.h c x := by
  by_cases hc0 : c.i.val < 606
  · exact checkStartRangeFast_sound 597 9 (by omega) (by omega) start_s9_0 c (by omega) hc0 q x
  by_cases hc1 : c.i.val < 615
  · exact checkStartRangeFast_sound 606 9 (by omega) (by omega) start_s9_1 c (by omega) hc1 q x
  by_cases hc2 : c.i.val < 624
  · exact checkStartRangeFast_sound 615 9 (by omega) (by omega) start_s9_2 c (by omega) hc2 q x
  by_cases hc3 : c.i.val < 633
  · exact checkStartRangeFast_sound 624 9 (by omega) (by omega) start_s9_3 c (by omega) hc3 q x
  exact checkStartRangeFast_sound 633 9 (by omega) (by omega) start_s9_4 c (by omega) h2 q x

end Witsenhausen.Anchor.Discharge.CenterTable
