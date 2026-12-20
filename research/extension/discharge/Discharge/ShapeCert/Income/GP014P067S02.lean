import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP014P067

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP014P067S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_9 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 14 67 14076 14107 :=
    scanned GP014P067.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_10 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 14 67 14108 14139 :=
    scanned GP014P067.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_11 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 14 67 14140 14171 :=
    scanned GP014P067.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_12 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 14 67 14172 14203 :=
    scanned GP014P067.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_13 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 14 67 14204 14239 :=
    scanned GP014P067.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP014P067S02
