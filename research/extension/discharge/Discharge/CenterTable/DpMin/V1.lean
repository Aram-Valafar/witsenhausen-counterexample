import Discharge.CenterTable.DpMinCore

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem v1_0 : checkDpMin0Range 90 30 = true := by decide +kernel
private theorem v1_1 : checkDpMin0Range 120 30 = true := by decide +kernel
private theorem v1_2 : checkDpMin0Range 150 30 = true := by decide +kernel

theorem dpMin0_v1 (idx : ℕ) (h1 : 90 ≤ idx) (h2 : idx < 180) (r : ℕ) (hr : r < 29) (p : ℕ) (hp : p < 12) (x : ℕ) (hx : x < 4) :
    dpMin0At idx r p ≤ dpRaw idx r p x := by
  by_cases hc0 : idx < 120
  · exact checkDpMin0Range_sound 90 30 v1_0 idx (by omega) hc0 r hr p hp x hx
  by_cases hc1 : idx < 150
  · exact checkDpMin0Range_sound 120 30 v1_1 idx (by omega) hc1 r hr p hp x hx
  exact checkDpMin0Range_sound 150 30 v1_2 idx (by omega) h2 r hr p hp x hx

end Witsenhausen.Anchor.Discharge.CenterTable
