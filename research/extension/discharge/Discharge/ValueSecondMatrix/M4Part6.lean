import Discharge.ValueSecondMatrix.M4States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M4Part6

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M4States

theorem p4_24 : step 4 24 s4_24 = s4_25 := by decide +kernel

theorem p4_25 : step 4 25 s4_25 = s4_26 := by decide +kernel

theorem p4_26 : step 4 26 s4_26 = s4_27 := by decide +kernel

theorem p4_27 : step 4 27 s4_27 = s4_28 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M4Part6
