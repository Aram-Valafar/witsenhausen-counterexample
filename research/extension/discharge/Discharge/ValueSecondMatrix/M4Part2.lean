import Discharge.ValueSecondMatrix.M4States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M4Part2

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M4States

theorem p4_8 : step 4 8 s4_8 = s4_9 := by decide +kernel

theorem p4_9 : step 4 9 s4_9 = s4_10 := by decide +kernel

theorem p4_10 : step 4 10 s4_10 = s4_11 := by decide +kernel

theorem p4_11 : step 4 11 s4_11 = s4_12 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M4Part2
