import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP068P123

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP068P123S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range420_2 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 68 123 69360 69479 :=
    scanned GP068P123.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_3 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 68 123 69480 69599 :=
    scanned GP068P123.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_4 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 68 123 69600 69719 :=
    scanned GP068P123.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_5 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 68 123 69720 69839 :=
    scanned GP068P123.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_6 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 68 123 69840 69959 :=
    scanned GP068P123.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP068P123S02
