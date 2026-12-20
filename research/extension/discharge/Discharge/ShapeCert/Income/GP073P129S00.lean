import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP073P129

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP073P129S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range020_0 : Slice (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 73 129 74240 75263 :=
    scanned GP073P129.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range220_0 : Slice (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 73 129 74240 75263 :=
    scanned GP073P129.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_0 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 73 129 74240 74359 :=
    scanned GP073P129.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_1 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 73 129 74360 74479 :=
    scanned GP073P129.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_2 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 73 129 74480 74599 :=
    scanned GP073P129.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_3 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 73 129 74600 74719 :=
    scanned GP073P129.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_4 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 73 129 74720 74839 :=
    scanned GP073P129.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP073P129S00
