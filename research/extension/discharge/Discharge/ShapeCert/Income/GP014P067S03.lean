import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP014P067

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP014P067S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_14 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 14 67 14240 14275 :=
    scanned GP014P067.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_15 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 14 67 14276 14315 :=
    scanned GP014P067.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_16 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 14 67 14316 14355 :=
    scanned GP014P067.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_17 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 14 67 14356 14399 :=
    scanned GP014P067.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_18 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 14 67 14400 14447 :=
    scanned GP014P067.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP014P067S03
