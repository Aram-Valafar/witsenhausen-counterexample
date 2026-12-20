import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP068P123

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP068P123S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range420_7 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 68 123 69960 70079 :=
    scanned GP068P123.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_8 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 68 123 70080 70143 :=
    scanned GP068P123.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP068P123S03
