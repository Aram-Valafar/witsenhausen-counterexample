import Discharge.CenterTable.DpMinCore

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem v6_0 : checkDpMin0Range 540 30 = true := by decide +kernel
private theorem v6_1 : checkDpMin0Range 570 30 = true := by decide +kernel
private theorem v6_2 : checkDpMin0Range 600 30 = true := by decide +kernel

theorem dpMin0_v6 (idx : ℕ) (h1 : 540 ≤ idx) (h2 : idx < 630) (r : ℕ) (hr : r < 29) (p : ℕ) (hp : p < 12) (x : ℕ) (hx : x < 4) :
    dpMin0At idx r p ≤ dpRaw idx r p x := by
  by_cases hc0 : idx < 570
  · exact checkDpMin0Range_sound 540 30 v6_0 idx (by omega) hc0 r hr p hp x hx
  by_cases hc1 : idx < 600
  · exact checkDpMin0Range_sound 570 30 v6_1 idx (by omega) hc1 r hr p hp x hx
  exact checkDpMin0Range_sound 600 30 v6_2 idx (by omega) h2 r hr p hp x hx

end Witsenhausen.Anchor.Discharge.CenterTable
