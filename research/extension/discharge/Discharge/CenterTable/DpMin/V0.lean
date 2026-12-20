import Discharge.CenterTable.DpMinCore

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem v0_0 : checkDpMin0Range 0 30 = true := by decide +kernel
private theorem v0_1 : checkDpMin0Range 30 30 = true := by decide +kernel
private theorem v0_2 : checkDpMin0Range 60 30 = true := by decide +kernel

theorem dpMin0_v0 (idx : ℕ) (h1 : 0 ≤ idx) (h2 : idx < 90) (r : ℕ) (hr : r < 29) (p : ℕ) (hp : p < 12) (x : ℕ) (hx : x < 4) :
    dpMin0At idx r p ≤ dpRaw idx r p x := by
  by_cases hc0 : idx < 30
  · exact checkDpMin0Range_sound 0 30 v0_0 idx (by omega) hc0 r hr p hp x hx
  by_cases hc1 : idx < 60
  · exact checkDpMin0Range_sound 30 30 v0_1 idx (by omega) hc1 r hr p hp x hx
  exact checkDpMin0Range_sound 60 30 v0_2 idx (by omega) h2 r hr p hp x hx

end Witsenhausen.Anchor.Discharge.CenterTable
