import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP030P084

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP030P084S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_15 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 30 84 31076 31107 :=
    scanned GP030P084.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_16 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 30 84 31108 31135 :=
    scanned GP030P084.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_17 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 30 84 31136 31163 :=
    scanned GP030P084.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_18 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 30 84 31164 31191 :=
    scanned GP030P084.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_19 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 30 84 31192 31219 :=
    scanned GP030P084.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP030P084S03
