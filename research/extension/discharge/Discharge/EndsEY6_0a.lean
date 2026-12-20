import Discharge.EndsEBand6

/-! The y cells 0–79 of box 6 of the early pair, one kernel check each. -/

namespace Witsenhausen.Anchor.Discharge.EndsTM

set_option maxRecDepth 100000

theorem yE6_0 : cellG (PE 6) BdE6 5 (-128550747763663437824) =
    { c := [(567648, -37879)], e0 := 11167, e1 := 25288, ok := true } := by
  decide +kernel

theorem yE6_1 : cellG (PE 6) BdE6 5 (-127397826259056590848) =
    { c := [(874535, -58350)], e0 := 11154, e1 := 38161, ok := true } := by
  decide +kernel

theorem yE6_2 : cellG (PE 6) BdE6 5 (-126244904754449743872) =
    { c := [(1344182, -89677)], e0 := 11140, e1 := 57566, ok := true } := by
  decide +kernel

theorem yE6_3 : cellG (PE 6) BdE6 5 (-125091983249842896896) =
    { c := [(2049096, -136690)], e0 := 11127, e1 := 86240, ok := true } := by
  decide +kernel

theorem yE6_4 : cellG (PE 6) BdE6 5 (-123939061745236049920) =
    { c := [(3134227, -209055)], e0 := 11113, e1 := 129740, ok := true } := by
  decide +kernel

theorem yE6_5 : cellG (PE 6) BdE6 5 (-122786140240629202944) =
    { c := [(4762940, -317662)], e0 := 11100, e1 := 194027, ok := true } := by
  decide +kernel

theorem yE6_6 : cellG (PE 6) BdE6 5 (-121633218736022355968) =
    { c := [(7207512, -480655)], e0 := 11086, e1 := 289056, ok := true } := by
  decide +kernel

theorem yE6_7 : cellG (PE 6) BdE6 5 (-120480297231415508992) =
    { c := [(10867560, -724668)], e0 := 11073, e1 := 429187, ok := true } := by
  decide +kernel

theorem yE6_8 : cellG (PE 6) BdE6 5 (-119327375726808662016) =
    { c := [(16324727, -1088459)], e0 := 11059, e1 := 634976, ok := true } := by
  decide +kernel

theorem yE6_9 : cellG (PE 6) BdE6 5 (-118174454222201815040) =
    { c := [(24415711, -1627775)], e0 := 11046, e1 := 935477, ok := true } := by
  decide +kernel

theorem yE6_10 : cellG (PE 6) BdE6 5 (-117021532717594968064) =
    { c := [(36378054, -2425065)], e0 := 11032, e1 := 1373084, ok := true } := by
  decide +kernel

theorem yE6_11 : cellG (PE 6) BdE6 5 (-115868611212988121088) =
    { c := [(54014583, -3600428)], e0 := 11019, e1 := 2008610, ok := true } := by
  decide +kernel

theorem yE6_12 : cellG (PE 6) BdE6 5 (-114715689708381274112) =
    { c := [(79876591, -5323799)], e0 := 11005, e1 := 2926565, ok := true } := by
  decide +kernel

theorem yE6_13 : cellG (PE 6) BdE6 5 (-113562768203774427136) =
    { c := [(117665594, -7841706)], e0 := 10992, e1 := 4247815, ok := true } := by
  decide +kernel

theorem yE6_14 : cellG (PE 6) BdE6 5 (-112409846699167580160) =
    { c := [(172636490, -11504096)], e0 := 10978, e1 := 6141114, ok := true } := by
  decide +kernel

theorem yE6_15 : cellG (PE 6) BdE6 5 (-111256925194560733184) =
    { c := [(252311248, -16811839)], e0 := 10965, e1 := 8844420, ok := true } := by
  decide +kernel

theorem yE6_16 : cellG (PE 6) BdE6 5 (-110104003689953886208) =
    { c := [(367340628, -24474069)], e0 := 10951, e1 := 12689329, ok := true } := by
  decide +kernel

theorem yE6_17 : cellG (PE 6) BdE6 5 (-108951082185347039232) =
    { c := [(532696556, -35487516)], e0 := 10938, e1 := 18134469, ok := true } := by
  decide +kernel

theorem yE6_18 : cellG (PE 6) BdE6 5 (-107798160680740192256) =
    { c := [(769487953, -51257322)], e0 := 10925, e1 := 25816667, ok := true } := by
  decide +kernel

theorem yE6_19 : cellG (PE 6) BdE6 5 (-106645239176133345280) =
    { c := [(1107202011, -73746128)], e0 := 10911, e1 := 36611430, ok := true } := by
  decide +kernel

end Witsenhausen.Anchor.Discharge.EndsTM
