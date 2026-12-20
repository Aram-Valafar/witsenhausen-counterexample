import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP071P125

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP071P125S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range020_0 : Slice (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 71 125 72192 73215 :=
    scanned GP071P125.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range220_0 : Slice (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 71 125 72192 73215 :=
    scanned GP071P125.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_0 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 71 125 72192 72311 :=
    scanned GP071P125.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_1 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 71 125 72312 72431 :=
    scanned GP071P125.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_2 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 71 125 72432 72551 :=
    scanned GP071P125.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_3 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 71 125 72552 72671 :=
    scanned GP071P125.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_4 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 71 125 72672 72799 :=
    scanned GP071P125.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP071P125S00
