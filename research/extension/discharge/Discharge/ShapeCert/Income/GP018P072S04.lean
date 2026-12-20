import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP018P072

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP018P072S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_20 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 18 72 18932 18943 :=
    scanned GP018P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_0 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 18 72 17920 18351 :=
    scanned GP018P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_1 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 18 72 18352 18451 :=
    scanned GP018P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_2 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 18 72 18452 18531 :=
    scanned GP018P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_3 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 18 72 18532 18595 :=
    scanned GP018P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_4 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 18 72 18596 18651 :=
    scanned GP018P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP018P072S04
