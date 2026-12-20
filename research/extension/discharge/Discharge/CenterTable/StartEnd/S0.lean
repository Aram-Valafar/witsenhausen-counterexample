import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem start_s0_0 : checkStartRangeFast 192 9 = true := by decide +kernel
private theorem start_s0_1 : checkStartRangeFast 201 9 = true := by decide +kernel
private theorem start_s0_2 : checkStartRangeFast 210 9 = true := by decide +kernel
private theorem start_s0_3 : checkStartRangeFast 219 9 = true := by decide +kernel
private theorem start_s0_4 : checkStartRangeFast 228 9 = true := by decide +kernel

theorem start_shard_0 (c : Cell) (h1 : 192 ≤ c.i.val) (h2 : c.i.val < 237) (q : Tag) (x : Corner) :
    D.L c q x + (priorJRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.inRay c x - D.p c q * D.h c x := by
  by_cases hc0 : c.i.val < 201
  · exact checkStartRangeFast_sound 192 9 (by omega) (by omega) start_s0_0 c (by omega) hc0 q x
  by_cases hc1 : c.i.val < 210
  · exact checkStartRangeFast_sound 201 9 (by omega) (by omega) start_s0_1 c (by omega) hc1 q x
  by_cases hc2 : c.i.val < 219
  · exact checkStartRangeFast_sound 210 9 (by omega) (by omega) start_s0_2 c (by omega) hc2 q x
  by_cases hc3 : c.i.val < 228
  · exact checkStartRangeFast_sound 219 9 (by omega) (by omega) start_s0_3 c (by omega) hc3 q x
  exact checkStartRangeFast_sound 228 9 (by omega) (by omega) start_s0_4 c (by omega) h2 q x

end Witsenhausen.Anchor.Discharge.CenterTable
