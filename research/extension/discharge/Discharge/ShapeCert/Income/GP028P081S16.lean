import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP028P081

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P081S16

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_40 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28680 28692 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_41 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28693 28705 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_42 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28706 28718 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_43 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28719 28731 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_44 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28732 28744 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P081S16
