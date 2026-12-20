import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP018P072

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP018P072S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range010_0 : Slice (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 18 72 17920 18943 :=
    scanned GP018P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range210_0 : Slice (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 18 72 17920 18943 :=
    scanned GP018P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_0 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 18 72 17920 18099 :=
    scanned GP018P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_1 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 18 72 18100 18199 :=
    scanned GP018P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_2 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 18 72 18200 18275 :=
    scanned GP018P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_3 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 18 72 18276 18339 :=
    scanned GP018P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_4 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 18 72 18340 18395 :=
    scanned GP018P072.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP018P072S00
