import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP016P069

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP016P069S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_4 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 16 69 15984 16011 :=
    scanned GP016P069.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_5 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 16 69 16012 16039 :=
    scanned GP016P069.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_6 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 16 69 16040 16067 :=
    scanned GP016P069.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_7 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 16 69 16068 16095 :=
    scanned GP016P069.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_8 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 16 69 16096 16123 :=
    scanned GP016P069.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP016P069S01
