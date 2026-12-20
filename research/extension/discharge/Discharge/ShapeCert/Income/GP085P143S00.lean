import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP085P143

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP085P143S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range020_0 : Slice (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 85 143 86528 87551 :=
    scanned GP085P143.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range030_0 : Slice (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 85 143 86528 87551 :=
    scanned GP085P143.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range220_0 : Slice (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 85 143 86528 87551 :=
    scanned GP085P143.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range230_0 : Slice (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 85 143 86528 87551 :=
    scanned GP085P143.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_0 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 85 143 86528 86935 :=
    scanned GP085P143.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_1 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 85 143 86936 87135 :=
    scanned GP085P143.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_2 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 85 143 87136 87287 :=
    scanned GP085P143.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_3 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 85 143 87288 87415 :=
    scanned GP085P143.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP085P143S00
