import Discharge.ValueSecondMatrix.M5States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M5Part4

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M5States

theorem p5_16 : step 5 16 s5_16 = s5_17 := by decide +kernel

theorem p5_17 : step 5 17 s5_17 = s5_18 := by decide +kernel

theorem p5_18 : step 5 18 s5_18 = s5_19 := by decide +kernel

theorem p5_19 : step 5 19 s5_19 = s5_20 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M5Part4
