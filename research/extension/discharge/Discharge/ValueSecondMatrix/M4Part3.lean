import Discharge.ValueSecondMatrix.M4States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M4Part3

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M4States

theorem p4_12 : step 4 12 s4_12 = s4_13 := by decide +kernel

theorem p4_13 : step 4 13 s4_13 = s4_14 := by decide +kernel

theorem p4_14 : step 4 14 s4_14 = s4_15 := by decide +kernel

theorem p4_15 : step 4 15 s4_15 = s4_16 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M4Part3
