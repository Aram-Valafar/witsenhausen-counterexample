import Discharge.ValueSecondMatrix.M3States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M3Part2

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M3States

theorem p3_8 : step 3 8 s3_8 = s3_9 := by decide +kernel

theorem p3_9 : step 3 9 s3_9 = s3_10 := by decide +kernel

theorem p3_10 : step 3 10 s3_10 = s3_11 := by decide +kernel

theorem p3_11 : step 3 11 s3_11 = s3_12 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M3Part2
