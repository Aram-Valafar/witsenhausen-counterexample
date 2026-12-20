import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP041P095

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP041P095S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range120_5 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 41 95 42072 42191 :=
    scanned GP041P095.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_6 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 41 95 42192 42327 :=
    scanned GP041P095.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_7 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 41 95 42328 42487 :=
    scanned GP041P095.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_8 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 41 95 42488 42495 :=
    scanned GP041P095.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range220_0 : Slice (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 41 95 41472 42495 :=
    scanned GP041P095.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP041P095S01
