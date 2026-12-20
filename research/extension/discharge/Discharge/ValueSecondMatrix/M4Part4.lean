import Discharge.ValueSecondMatrix.M4States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M4Part4

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M4States

theorem p4_16 : step 4 16 s4_16 = s4_17 := by decide +kernel

theorem p4_17 : step 4 17 s4_17 = s4_18 := by decide +kernel

theorem p4_18 : step 4 18 s4_18 = s4_19 := by decide +kernel

theorem p4_19 : step 4 19 s4_19 = s4_20 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M4Part4
