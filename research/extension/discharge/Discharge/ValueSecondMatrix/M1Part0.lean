import Discharge.ValueSecondMatrix.M1States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M1Part0

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M1States

theorem p1_0 : step 1 0 (initial 1) = s1_1 := by decide +kernel

theorem p1_1 : step 1 1 s1_1 = s1_2 := by decide +kernel

theorem p1_2 : step 1 2 s1_2 = s1_3 := by decide +kernel

theorem p1_3 : step 1 3 s1_3 = s1_4 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M1Part0
