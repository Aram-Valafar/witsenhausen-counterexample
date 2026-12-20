import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP019P072

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP019P072S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_9 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 19 72 19196 19227 :=
    scanned GP019P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_10 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 19 72 19228 19259 :=
    scanned GP019P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_11 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 19 72 19260 19291 :=
    scanned GP019P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_12 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 19 72 19292 19323 :=
    scanned GP019P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_13 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 19 72 19324 19359 :=
    scanned GP019P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP019P072S02
