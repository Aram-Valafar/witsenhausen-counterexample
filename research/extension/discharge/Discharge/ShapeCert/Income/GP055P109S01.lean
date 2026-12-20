import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP055P109

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP055P109S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range120_5 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 55 109 56408 56527 :=
    scanned GP055P109.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_6 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 55 109 56528 56663 :=
    scanned GP055P109.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_7 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 55 109 56664 56823 :=
    scanned GP055P109.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_8 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 55 109 56824 56831 :=
    scanned GP055P109.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range220_0 : Slice (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 55 109 55808 56831 :=
    scanned GP055P109.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP055P109S01
