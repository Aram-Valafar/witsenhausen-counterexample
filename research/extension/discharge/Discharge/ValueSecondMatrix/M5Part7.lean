import Discharge.ValueSecondMatrix.M5States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M5Part7

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M5States

theorem p5_28 : step 5 28 s5_28 = s5_29 := by decide +kernel

theorem p5_29 : step 5 29 s5_29 = s5_30 := by decide +kernel

theorem p5_30 : step 5 30 s5_30 = s5_31 := by decide +kernel

theorem p5_31 : step 5 31 s5_31 = s5_32 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M5Part7
