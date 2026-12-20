import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP037P090

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP037P090S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_15 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 37 90 37828 37867 :=
    scanned GP037P090.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_16 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 37 90 37868 37907 :=
    scanned GP037P090.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_17 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 37 90 37908 37951 :=
    scanned GP037P090.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_18 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 37 90 37952 37999 :=
    scanned GP037P090.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_19 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 37 90 38000 38051 :=
    scanned GP037P090.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP037P090S03
