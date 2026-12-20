import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP133P192

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P192S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range031_0 : Slice (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 133 192 135680 136703 :=
    scanned GP133P192.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range041_0 : Slice (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 133 192 135680 136703 :=
    scanned GP133P192.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range141_0 : Slice (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 133 192 135680 136703 :=
    scanned GP133P192.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range231_0 : Slice (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 133 192 135680 136703 :=
    scanned GP133P192.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range241_0 : Slice (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 133 192 135680 136703 :=
    scanned GP133P192.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 192 135680 136639 :=
    scanned GP133P192.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 192 136640 136703 :=
    scanned GP133P192.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range341_0 : Slice (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 133 192 135680 136703 :=
    scanned GP133P192.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 192 135680 136639 :=
    scanned GP133P192.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 192 136640 136703 :=
    scanned GP133P192.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range530_0 : Slice (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 133 192 135680 136031 :=
    scanned GP133P192.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range530_1 : Slice (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 133 192 136032 136271 :=
    scanned GP133P192.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P192S00
