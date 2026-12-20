import Discharge.ValueSecondMatrix.M2States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M2Part1

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M2States

theorem p2_4 : step 2 4 s2_4 = s2_5 := by decide +kernel

theorem p2_5 : step 2 5 s2_5 = s2_6 := by decide +kernel

theorem p2_6 : step 2 6 s2_6 = s2_7 := by decide +kernel

theorem p2_7 : step 2 7 s2_7 = s2_8 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M2Part1
