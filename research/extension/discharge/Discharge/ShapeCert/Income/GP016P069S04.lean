import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP016P069

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP016P069S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_19 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 16 69 16496 16547 :=
    scanned GP016P069.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_20 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 16 69 16548 16603 :=
    scanned GP016P069.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_21 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 16 69 16604 16667 :=
    scanned GP016P069.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_22 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 16 69 16668 16743 :=
    scanned GP016P069.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_23 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 16 69 16744 16843 :=
    scanned GP016P069.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_24 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 16 69 16844 16895 :=
    scanned GP016P069.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP016P069S04
