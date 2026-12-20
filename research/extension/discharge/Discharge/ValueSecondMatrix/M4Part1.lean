import Discharge.ValueSecondMatrix.M4States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M4Part1

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M4States

theorem p4_4 : step 4 4 s4_4 = s4_5 := by decide +kernel

theorem p4_5 : step 4 5 s4_5 = s4_6 := by decide +kernel

theorem p4_6 : step 4 6 s4_6 = s4_7 := by decide +kernel

theorem p4_7 : step 4 7 s4_7 = s4_8 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M4Part1
