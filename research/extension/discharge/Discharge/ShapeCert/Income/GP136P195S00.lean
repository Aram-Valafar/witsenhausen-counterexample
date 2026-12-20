import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP136P195

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P195S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range031_0 : Slice (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 136 195 138752 139775 :=
    scanned GP136P195.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range041_0 : Slice (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 195 138752 139775 :=
    scanned GP136P195.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range141_0 : Slice (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 195 138752 139775 :=
    scanned GP136P195.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range231_0 : Slice (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 136 195 138752 139775 :=
    scanned GP136P195.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range241_0 : Slice (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 195 138752 139775 :=
    scanned GP136P195.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 195 138752 139711 :=
    scanned GP136P195.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 195 139712 139775 :=
    scanned GP136P195.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range341_0 : Slice (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 195 138752 139775 :=
    scanned GP136P195.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 195 138752 139711 :=
    scanned GP136P195.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 195 139712 139775 :=
    scanned GP136P195.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range530_0 : Slice (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 136 195 138752 138991 :=
    scanned GP136P195.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range530_1 : Slice (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 136 195 138992 139231 :=
    scanned GP136P195.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P195S00
