import Discharge.CenterTable.DpMinCore

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem v5_0 : checkDpMin0Range 450 30 = true := by decide +kernel
private theorem v5_1 : checkDpMin0Range 480 30 = true := by decide +kernel
private theorem v5_2 : checkDpMin0Range 510 30 = true := by decide +kernel

theorem dpMin0_v5 (idx : ℕ) (h1 : 450 ≤ idx) (h2 : idx < 540) (r : ℕ) (hr : r < 29) (p : ℕ) (hp : p < 12) (x : ℕ) (hx : x < 4) :
    dpMin0At idx r p ≤ dpRaw idx r p x := by
  by_cases hc0 : idx < 480
  · exact checkDpMin0Range_sound 450 30 v5_0 idx (by omega) hc0 r hr p hp x hx
  by_cases hc1 : idx < 510
  · exact checkDpMin0Range_sound 480 30 v5_1 idx (by omega) hc1 r hr p hp x hx
  exact checkDpMin0Range_sound 510 30 v5_2 idx (by omega) h2 r hr p hp x hx

end Witsenhausen.Anchor.Discharge.CenterTable
