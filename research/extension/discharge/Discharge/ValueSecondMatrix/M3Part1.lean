import Discharge.ValueSecondMatrix.M3States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M3Part1

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M3States

theorem p3_4 : step 3 4 s3_4 = s3_5 := by decide +kernel

theorem p3_5 : step 3 5 s3_5 = s3_6 := by decide +kernel

theorem p3_6 : step 3 6 s3_6 = s3_7 := by decide +kernel

theorem p3_7 : step 3 7 s3_7 = s3_8 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M3Part1
