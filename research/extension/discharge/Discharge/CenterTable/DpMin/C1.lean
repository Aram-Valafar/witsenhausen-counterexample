import Discharge.CenterTable.DpMin.C0

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem c1_1_0 : checkCoarsenRange dpMin0CellWord dpMin1CellWord 720 29 15 120 60 = true := by decide +kernel
private theorem c1_1_1 : checkCoarsenRange dpMin0CellWord dpMin1CellWord 720 29 15 180 60 = true := by decide +kernel

theorem coarsen1_s1 (bi br i r p : ℕ) (h1 : 120 ≤ bi) (h2 : bi < 240) (hbr : br < 15)
    (hi0 : 2 * bi ≤ i) (hi1 : i < 2 * (bi + 1)) (hini : i < 720)
    (hr0 : 2 * br ≤ r) (hr1 : r < 2 * (br + 1)) (hrnr : r < 29) (hp : p < 12) :
    dpMin1At bi br p ≤ dpMin0At i r p := by
  by_cases hc : bi < 180
  · exact checkCoarsenRange_sound dpMin0CellWord dpMin1CellWord 720 29 15 120 60 c1_1_0 bi br i r p (by omega) hc hbr hi0 hi1 hini hr0 hr1 hrnr hp
  · exact checkCoarsenRange_sound dpMin0CellWord dpMin1CellWord 720 29 15 180 60 c1_1_1 bi br i r p (by omega) h2 hbr hi0 hi1 hini hr0 hr1 hrnr hp

end Witsenhausen.Anchor.Discharge.CenterTable
