import Discharge.CenterTable.DpMinCore

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem v4_0 : checkDpMin0Range 360 30 = true := by decide +kernel
private theorem v4_1 : checkDpMin0Range 390 30 = true := by decide +kernel
private theorem v4_2 : checkDpMin0Range 420 30 = true := by decide +kernel

theorem dpMin0_v4 (idx : ℕ) (h1 : 360 ≤ idx) (h2 : idx < 450) (r : ℕ) (hr : r < 29) (p : ℕ) (hp : p < 12) (x : ℕ) (hx : x < 4) :
    dpMin0At idx r p ≤ dpRaw idx r p x := by
  by_cases hc0 : idx < 390
  · exact checkDpMin0Range_sound 360 30 v4_0 idx (by omega) hc0 r hr p hp x hx
  by_cases hc1 : idx < 420
  · exact checkDpMin0Range_sound 390 30 v4_1 idx (by omega) hc1 r hr p hp x hx
  exact checkDpMin0Range_sound 420 30 v4_2 idx (by omega) h2 r hr p hp x hx

end Witsenhausen.Anchor.Discharge.CenterTable
