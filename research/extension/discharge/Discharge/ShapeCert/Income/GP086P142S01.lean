import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP086P142

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP086P142S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range320_4 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 86 142 88032 88151 :=
    scanned GP086P142.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_5 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 86 142 88152 88271 :=
    scanned GP086P142.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_6 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 86 142 88272 88391 :=
    scanned GP086P142.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_7 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 86 142 88392 88511 :=
    scanned GP086P142.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_8 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 86 142 88512 88575 :=
    scanned GP086P142.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_0 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 86 142 87552 87671 :=
    scanned GP086P142.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP086P142S01
