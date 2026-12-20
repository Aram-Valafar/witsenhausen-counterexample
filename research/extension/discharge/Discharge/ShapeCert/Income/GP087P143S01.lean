import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP087P143

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP087P143S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range320_4 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 87 143 89056 89175 :=
    scanned GP087P143.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_5 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 87 143 89176 89295 :=
    scanned GP087P143.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_6 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 87 143 89296 89415 :=
    scanned GP087P143.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_7 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 87 143 89416 89535 :=
    scanned GP087P143.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_8 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 87 143 89536 89599 :=
    scanned GP087P143.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_0 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 87 143 88576 88695 :=
    scanned GP087P143.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP087P143S01
