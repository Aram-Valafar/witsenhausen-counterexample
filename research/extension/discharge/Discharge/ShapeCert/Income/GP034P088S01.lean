import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP034P088

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP034P088S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_5 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 34 88 34780 34831 :=
    scanned GP034P088.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_6 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 34 88 34832 34879 :=
    scanned GP034P088.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_7 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 34 88 34880 34923 :=
    scanned GP034P088.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_8 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 34 88 34924 34963 :=
    scanned GP034P088.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_9 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 34 88 34964 35003 :=
    scanned GP034P088.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP034P088S01
