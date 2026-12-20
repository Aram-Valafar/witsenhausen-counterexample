import Discharge.ValueSecondMatrix.M5States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M5Part5

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M5States

theorem p5_20 : step 5 20 s5_20 = s5_21 := by decide +kernel

theorem p5_21 : step 5 21 s5_21 = s5_22 := by decide +kernel

theorem p5_22 : step 5 22 s5_22 = s5_23 := by decide +kernel

theorem p5_23 : step 5 23 s5_23 = s5_24 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M5Part5
