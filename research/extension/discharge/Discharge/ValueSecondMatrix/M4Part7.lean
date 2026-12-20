import Discharge.ValueSecondMatrix.M4States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M4Part7

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M4States

theorem p4_28 : step 4 28 s4_28 = s4_29 := by decide +kernel

theorem p4_29 : step 4 29 s4_29 = s4_30 := by decide +kernel

theorem p4_30 : step 4 30 s4_30 = s4_31 := by decide +kernel

theorem p4_31 : step 4 31 s4_31 = s4_32 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M4Part7
