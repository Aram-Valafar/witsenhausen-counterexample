import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP001P054

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP001P054S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range110_15 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 1 54 1196 1231 :=
    scanned GP001P054.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_16 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 1 54 1232 1271 :=
    scanned GP001P054.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_17 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 1 54 1272 1315 :=
    scanned GP001P054.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_18 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 1 54 1316 1359 :=
    scanned GP001P054.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_19 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 1 54 1360 1407 :=
    scanned GP001P054.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP001P054S03
