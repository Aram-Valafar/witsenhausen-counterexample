import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP010P063

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP010P063S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range110_20 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 10 63 10624 10675 :=
    scanned GP010P063.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_21 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 10 63 10676 10735 :=
    scanned GP010P063.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_22 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 10 63 10736 10751 :=
    scanned GP010P063.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range210_0 : Slice (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 10 63 9728 10751 :=
    scanned GP010P063.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP010P063S04
