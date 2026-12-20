import Discharge.CenterTable.DpMinCore

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem v3_0 : checkDpMin0Range 270 30 = true := by decide +kernel
private theorem v3_1 : checkDpMin0Range 300 30 = true := by decide +kernel
private theorem v3_2 : checkDpMin0Range 330 30 = true := by decide +kernel

theorem dpMin0_v3 (idx : ℕ) (h1 : 270 ≤ idx) (h2 : idx < 360) (r : ℕ) (hr : r < 29) (p : ℕ) (hp : p < 12) (x : ℕ) (hx : x < 4) :
    dpMin0At idx r p ≤ dpRaw idx r p x := by
  by_cases hc0 : idx < 300
  · exact checkDpMin0Range_sound 270 30 v3_0 idx (by omega) hc0 r hr p hp x hx
  by_cases hc1 : idx < 330
  · exact checkDpMin0Range_sound 300 30 v3_1 idx (by omega) hc1 r hr p hp x hx
  exact checkDpMin0Range_sound 330 30 v3_2 idx (by omega) h2 r hr p hp x hx

end Witsenhausen.Anchor.Discharge.CenterTable
