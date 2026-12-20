import Discharge.ValueSecondMatrix.M5States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M5Part6

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M5States

theorem p5_24 : step 5 24 s5_24 = s5_25 := by decide +kernel

theorem p5_25 : step 5 25 s5_25 = s5_26 := by decide +kernel

theorem p5_26 : step 5 26 s5_26 = s5_27 := by decide +kernel

theorem p5_27 : step 5 27 s5_27 = s5_28 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M5Part6
