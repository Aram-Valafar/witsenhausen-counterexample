import Discharge.ValueSecondMatrix.M5States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M5Part2

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M5States

theorem p5_8 : step 5 8 s5_8 = s5_9 := by decide +kernel

theorem p5_9 : step 5 9 s5_9 = s5_10 := by decide +kernel

theorem p5_10 : step 5 10 s5_10 = s5_11 := by decide +kernel

theorem p5_11 : step 5 11 s5_11 = s5_12 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M5Part2
