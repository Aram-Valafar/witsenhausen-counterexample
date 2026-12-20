import Discharge.CenterTable.StartEndFast

open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem endL_s12_0 : checkEndLRangeFast 684 19 = true := by decide +kernel
private theorem endL_s12_1 : checkEndLRangeFast 703 19 = true := by decide +kernel
private theorem endL_s12_2 : checkEndLRangeFast 722 19 = true := by decide +kernel

theorem endL_shard_12 (c : Cell) (h1 : 684 ≤ c.i.val) (h2 : c.i.val < 741) :
    limitInt ≤ closedIRAt c.i.val c.j.val ∧
    ∃ p : Tag, p.val = bestPAt c.i.val c.j.val ∧
      ∀ x : Corner, (closedIRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.L c p x + D.outRay c x := by
  by_cases hc0 : c.i.val < 703
  · exact checkEndLRangeFast_sound 684 19 (by omega) endL_s12_0 c (by omega) hc0
  by_cases hc1 : c.i.val < 722
  · exact checkEndLRangeFast_sound 703 19 (by omega) endL_s12_1 c (by omega) hc1
  exact checkEndLRangeFast_sound 722 19 (by omega) endL_s12_2 c (by omega) h2

end Witsenhausen.Anchor.Discharge.CenterTable
