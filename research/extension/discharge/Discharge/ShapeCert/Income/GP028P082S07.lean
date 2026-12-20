import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP028P082

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P082S07

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_4 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 28871 28884 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_5 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 28885 28897 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_6 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 28898 28910 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_7 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 28911 28923 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_8 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 28924 28936 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P082S07
