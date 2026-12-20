import Discharge.CenterTable.DpMinCore

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem v7_0 : checkDpMin0Range 630 30 = true := by decide +kernel
private theorem v7_1 : checkDpMin0Range 660 30 = true := by decide +kernel
private theorem v7_2 : checkDpMin0Range 690 30 = true := by decide +kernel

theorem dpMin0_v7 (idx : ℕ) (h1 : 630 ≤ idx) (h2 : idx < 720) (r : ℕ) (hr : r < 29) (p : ℕ) (hp : p < 12) (x : ℕ) (hx : x < 4) :
    dpMin0At idx r p ≤ dpRaw idx r p x := by
  by_cases hc0 : idx < 660
  · exact checkDpMin0Range_sound 630 30 v7_0 idx (by omega) hc0 r hr p hp x hx
  by_cases hc1 : idx < 690
  · exact checkDpMin0Range_sound 660 30 v7_1 idx (by omega) hc1 r hr p hp x hx
  exact checkDpMin0Range_sound 690 30 v7_2 idx (by omega) h2 r hr p hp x hx

end Witsenhausen.Anchor.Discharge.CenterTable
