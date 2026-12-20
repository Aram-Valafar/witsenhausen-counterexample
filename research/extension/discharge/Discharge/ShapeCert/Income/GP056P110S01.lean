import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP056P110

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP056P110S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range120_5 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 56 110 57432 57551 :=
    scanned GP056P110.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_6 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 56 110 57552 57687 :=
    scanned GP056P110.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_7 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 56 110 57688 57847 :=
    scanned GP056P110.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_8 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 56 110 57848 57855 :=
    scanned GP056P110.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range220_0 : Slice (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 56 110 56832 57855 :=
    scanned GP056P110.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP056P110S01
