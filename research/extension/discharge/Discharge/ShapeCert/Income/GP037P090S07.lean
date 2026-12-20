import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP037P090

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP037P090S07

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_11 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 37 90 37800 37851 :=
    scanned GP037P090.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_12 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 37 90 37852 37907 :=
    scanned GP037P090.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_13 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 37 90 37908 37971 :=
    scanned GP037P090.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_14 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 37 90 37972 38047 :=
    scanned GP037P090.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_15 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 37 90 38048 38147 :=
    scanned GP037P090.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_16 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 37 90 38148 38351 :=
    scanned GP037P090.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP037P090S07
