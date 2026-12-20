import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP008P061

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP008P061S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range110_20 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 8 61 8576 8627 :=
    scanned GP008P061.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_21 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 8 61 8628 8687 :=
    scanned GP008P061.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_22 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 8 61 8688 8703 :=
    scanned GP008P061.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range210_0 : Slice (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 8 61 7680 8703 :=
    scanned GP008P061.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP008P061S04
