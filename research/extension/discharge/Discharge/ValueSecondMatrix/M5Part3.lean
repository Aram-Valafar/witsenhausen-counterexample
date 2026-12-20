import Discharge.ValueSecondMatrix.M5States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M5Part3

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M5States

theorem p5_12 : step 5 12 s5_12 = s5_13 := by decide +kernel

theorem p5_13 : step 5 13 s5_13 = s5_14 := by decide +kernel

theorem p5_14 : step 5 14 s5_14 = s5_15 := by decide +kernel

theorem p5_15 : step 5 15 s5_15 = s5_16 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M5Part3
