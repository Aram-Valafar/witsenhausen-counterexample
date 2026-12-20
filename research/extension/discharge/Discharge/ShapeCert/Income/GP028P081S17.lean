import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP028P081

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P081S17

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_45 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28745 28757 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_46 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28758 28771 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_47 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28772 28787 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_48 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28788 28807 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_49 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28808 28833 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_50 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28834 29183 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P081S17
