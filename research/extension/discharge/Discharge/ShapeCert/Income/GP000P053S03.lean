import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP000P053

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP000P053S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range110_15 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 0 53 172 207 :=
    scanned GP000P053.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_16 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 0 53 208 247 :=
    scanned GP000P053.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_17 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 0 53 248 291 :=
    scanned GP000P053.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_18 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 0 53 292 335 :=
    scanned GP000P053.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_19 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 0 53 336 383 :=
    scanned GP000P053.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP000P053S03
