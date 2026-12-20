import Discharge.ValueSecondMatrix.M2States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M2Part0

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M2States

theorem p2_0 : step 2 0 (initial 2) = s2_1 := by decide +kernel

theorem p2_1 : step 2 1 s2_1 = s2_2 := by decide +kernel

theorem p2_2 : step 2 2 s2_2 = s2_3 := by decide +kernel

theorem p2_3 : step 2 3 s2_3 = s2_4 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M2Part0
