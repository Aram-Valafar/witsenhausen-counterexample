import Discharge.ValueSecondMatrix.M3States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M3Part3

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M3States

theorem p3_12 : step 3 12 s3_12 = s3_13 := by decide +kernel

theorem p3_13 : step 3 13 s3_13 = s3_14 := by decide +kernel

theorem p3_14 : step 3 14 s3_14 = s3_15 := by decide +kernel

theorem p3_15 : step 3 15 s3_15 = s3_16 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M3Part3
