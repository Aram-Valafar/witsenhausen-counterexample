import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem endL_s9_0 : checkEndLRangeFast 513 19 = true := by decide +kernel
private theorem endL_s9_1 : checkEndLRangeFast 532 19 = true := by decide +kernel
private theorem endL_s9_2 : checkEndLRangeFast 551 19 = true := by decide +kernel

theorem endL_shard_9 (c : Cell) (h1 : 513 ≤ c.i.val) (h2 : c.i.val < 570) :
    limitInt ≤ closedIRAt c.i.val c.j.val ∧
    ∃ p : Tag, p.val = bestPAt c.i.val c.j.val ∧
      ∀ x : Corner, (closedIRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.L c p x + D.outRay c x := by
  by_cases hc0 : c.i.val < 532
  · exact checkEndLRangeFast_sound 513 19 (by omega) endL_s9_0 c (by omega) hc0
  by_cases hc1 : c.i.val < 551
  · exact checkEndLRangeFast_sound 532 19 (by omega) endL_s9_1 c (by omega) hc1
  exact checkEndLRangeFast_sound 551 19 (by omega) endL_s9_2 c (by omega) h2

end Witsenhausen.Anchor.Discharge.CenterTable
