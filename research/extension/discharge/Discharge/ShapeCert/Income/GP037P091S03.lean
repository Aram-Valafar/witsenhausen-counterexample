import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP037P091

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP037P091S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_15 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 37 91 38244 38275 :=
    scanned GP037P091.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_16 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 37 91 38276 38303 :=
    scanned GP037P091.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_17 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 37 91 38304 38331 :=
    scanned GP037P091.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_18 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 37 91 38332 38359 :=
    scanned GP037P091.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_19 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 37 91 38360 38387 :=
    scanned GP037P091.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP037P091S03
