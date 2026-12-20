import Discharge.ValueSecondMatrix.M4States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M4Part0

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M4States

theorem p4_0 : step 4 0 (initial 4) = s4_1 := by decide +kernel

theorem p4_1 : step 4 1 s4_1 = s4_2 := by decide +kernel

theorem p4_2 : step 4 2 s4_2 = s4_3 := by decide +kernel

theorem p4_3 : step 4 3 s4_3 = s4_4 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M4Part0
