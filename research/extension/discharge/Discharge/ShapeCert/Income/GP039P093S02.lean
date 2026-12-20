import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP039P093

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP039P093S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_10 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 39 93 40124 40159 :=
    scanned GP039P093.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_11 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 39 93 40160 40195 :=
    scanned GP039P093.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_12 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 39 93 40196 40227 :=
    scanned GP039P093.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_13 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 39 93 40228 40259 :=
    scanned GP039P093.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_14 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 39 93 40260 40291 :=
    scanned GP039P093.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP039P093S02
