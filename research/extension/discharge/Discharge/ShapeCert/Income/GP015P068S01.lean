import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP015P068

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP015P068S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_4 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 15 68 14960 14987 :=
    scanned GP015P068.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_5 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 15 68 14988 15015 :=
    scanned GP015P068.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_6 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 15 68 15016 15043 :=
    scanned GP015P068.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_7 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 15 68 15044 15071 :=
    scanned GP015P068.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_8 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 15 68 15072 15099 :=
    scanned GP015P068.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP015P068S01
