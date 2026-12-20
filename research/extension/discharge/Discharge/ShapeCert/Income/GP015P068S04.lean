import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP015P068

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP015P068S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_19 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 15 68 15472 15523 :=
    scanned GP015P068.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_20 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 15 68 15524 15579 :=
    scanned GP015P068.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_21 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 15 68 15580 15643 :=
    scanned GP015P068.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_22 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 15 68 15644 15719 :=
    scanned GP015P068.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_23 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 15 68 15720 15819 :=
    scanned GP015P068.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_24 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 15 68 15820 15871 :=
    scanned GP015P068.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP015P068S04
