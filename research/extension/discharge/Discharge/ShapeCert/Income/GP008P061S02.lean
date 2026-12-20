import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP008P061

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP008P061S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range110_10 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 8 61 8184 8219 :=
    scanned GP008P061.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_11 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 8 61 8220 8255 :=
    scanned GP008P061.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_12 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 8 61 8256 8291 :=
    scanned GP008P061.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_13 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 8 61 8292 8327 :=
    scanned GP008P061.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_14 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 8 61 8328 8363 :=
    scanned GP008P061.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP008P061S02
