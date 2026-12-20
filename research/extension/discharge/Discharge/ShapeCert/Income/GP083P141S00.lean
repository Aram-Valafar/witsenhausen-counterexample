import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP083P141

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P141S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range020_0 : Slice (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 83 141 84480 85503 :=
    scanned GP083P141.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range030_0 : Slice (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 83 141 84480 85503 :=
    scanned GP083P141.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range220_0 : Slice (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 83 141 84480 85503 :=
    scanned GP083P141.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range230_0 : Slice (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 83 141 84480 85503 :=
    scanned GP083P141.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_0 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 83 141 84480 84887 :=
    scanned GP083P141.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_1 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 83 141 84888 85087 :=
    scanned GP083P141.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_2 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 83 141 85088 85239 :=
    scanned GP083P141.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_3 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 83 141 85240 85367 :=
    scanned GP083P141.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P141S00
