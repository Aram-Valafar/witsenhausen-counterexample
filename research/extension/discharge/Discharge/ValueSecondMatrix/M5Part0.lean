import Discharge.ValueSecondMatrix.M5States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M5Part0

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M5States

theorem p5_0 : step 5 0 (initial 5) = s5_1 := by decide +kernel

theorem p5_1 : step 5 1 s5_1 = s5_2 := by decide +kernel

theorem p5_2 : step 5 2 s5_2 = s5_3 := by decide +kernel

theorem p5_3 : step 5 3 s5_3 = s5_4 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M5Part0
