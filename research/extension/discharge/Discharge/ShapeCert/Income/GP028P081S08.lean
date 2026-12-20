import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP028P081

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P081S08

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_17 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 28 81 29136 29183 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_0 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28160 28172 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_1 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28173 28185 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_2 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28186 28198 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_3 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28199 28211 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_4 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28212 28224 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P081S08
