import Discharge.ValueSecondMatrix.M4States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M4Part5

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M4States

theorem p4_20 : step 4 20 s4_20 = s4_21 := by decide +kernel

theorem p4_21 : step 4 21 s4_21 = s4_22 := by decide +kernel

theorem p4_22 : step 4 22 s4_22 = s4_23 := by decide +kernel

theorem p4_23 : step 4 23 s4_23 = s4_24 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M4Part5
