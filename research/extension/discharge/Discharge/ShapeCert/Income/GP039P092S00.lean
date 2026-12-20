import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP039P092

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP039P092S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range210_0 : Slice (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 39 92 39424 40447 :=
    scanned GP039P092.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_0 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 39 92 39424 39451 :=
    scanned GP039P092.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_1 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 39 92 39452 39479 :=
    scanned GP039P092.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_2 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 39 92 39480 39507 :=
    scanned GP039P092.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_3 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 39 92 39508 39535 :=
    scanned GP039P092.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_4 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 39 92 39536 39563 :=
    scanned GP039P092.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP039P092S00
