import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP019P072

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP019P072S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_14 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 19 72 19360 19395 :=
    scanned GP019P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_15 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 19 72 19396 19435 :=
    scanned GP019P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_16 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 19 72 19436 19475 :=
    scanned GP019P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_17 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 19 72 19476 19519 :=
    scanned GP019P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_18 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 19 72 19520 19567 :=
    scanned GP019P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP019P072S03
