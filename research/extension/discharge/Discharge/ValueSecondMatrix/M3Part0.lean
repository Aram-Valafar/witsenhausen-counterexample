import Discharge.ValueSecondMatrix.M3States

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M3Part0

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open M3States

theorem p3_0 : step 3 0 (initial 3) = s3_1 := by decide +kernel

theorem p3_1 : step 3 1 s3_1 = s3_2 := by decide +kernel

theorem p3_2 : step 3 2 s3_2 = s3_3 := by decide +kernel

theorem p3_3 : step 3 3 s3_3 = s3_4 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M3Part0
