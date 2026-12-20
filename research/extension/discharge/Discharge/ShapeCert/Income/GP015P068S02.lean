import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP015P068

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP015P068S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_9 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 15 68 15100 15131 :=
    scanned GP015P068.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_10 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 15 68 15132 15163 :=
    scanned GP015P068.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_11 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 15 68 15164 15195 :=
    scanned GP015P068.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_12 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 15 68 15196 15227 :=
    scanned GP015P068.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_13 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 15 68 15228 15263 :=
    scanned GP015P068.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP015P068S02
