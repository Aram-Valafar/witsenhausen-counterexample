import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP007P060

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP007P060S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range110_10 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 7 60 7160 7195 :=
    scanned GP007P060.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_11 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 7 60 7196 7231 :=
    scanned GP007P060.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_12 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 7 60 7232 7267 :=
    scanned GP007P060.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_13 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 7 60 7268 7303 :=
    scanned GP007P060.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_14 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 7 60 7304 7339 :=
    scanned GP007P060.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP007P060S02
