import Discharge.CenterTable.DpMinCore

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem v2_0 : checkDpMin0Range 180 30 = true := by decide +kernel
private theorem v2_1 : checkDpMin0Range 210 30 = true := by decide +kernel
private theorem v2_2 : checkDpMin0Range 240 30 = true := by decide +kernel

theorem dpMin0_v2 (idx : ℕ) (h1 : 180 ≤ idx) (h2 : idx < 270) (r : ℕ) (hr : r < 29) (p : ℕ) (hp : p < 12) (x : ℕ) (hx : x < 4) :
    dpMin0At idx r p ≤ dpRaw idx r p x := by
  by_cases hc0 : idx < 210
  · exact checkDpMin0Range_sound 180 30 v2_0 idx (by omega) hc0 r hr p hp x hx
  by_cases hc1 : idx < 240
  · exact checkDpMin0Range_sound 210 30 v2_1 idx (by omega) hc1 r hr p hp x hx
  exact checkDpMin0Range_sound 240 30 v2_2 idx (by omega) h2 r hr p hp x hx

end Witsenhausen.Anchor.Discharge.CenterTable
