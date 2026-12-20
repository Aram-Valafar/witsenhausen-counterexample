import Discharge.ValueSecondMatrix.M5States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M5Part1

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M5States

theorem p5_4 : step 5 4 s5_4 = s5_5 := by decide +kernel

theorem p5_5 : step 5 5 s5_5 = s5_6 := by decide +kernel

theorem p5_6 : step 5 6 s5_6 = s5_7 := by decide +kernel

theorem p5_7 : step 5 7 s5_7 = s5_8 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M5Part1
