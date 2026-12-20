import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP069P125

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP069P125S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range020_0 : Slice (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 69 125 70144 71167 :=
    scanned GP069P125.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range220_0 : Slice (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 69 125 70144 71167 :=
    scanned GP069P125.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_0 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 69 125 70144 70263 :=
    scanned GP069P125.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_1 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 69 125 70264 70383 :=
    scanned GP069P125.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_2 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 69 125 70384 70503 :=
    scanned GP069P125.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_3 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 69 125 70504 70623 :=
    scanned GP069P125.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_4 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 69 125 70624 70743 :=
    scanned GP069P125.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP069P125S00
