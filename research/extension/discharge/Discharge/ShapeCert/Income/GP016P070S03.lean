import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP016P070

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP016P070S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_15 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 16 70 16740 16771 :=
    scanned GP016P070.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_16 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 16 70 16772 16799 :=
    scanned GP016P070.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_17 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 16 70 16800 16827 :=
    scanned GP016P070.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_18 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 16 70 16828 16855 :=
    scanned GP016P070.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_19 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 16 70 16856 16883 :=
    scanned GP016P070.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP016P070S03
