import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP027P081

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P081S08

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_9 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 81 27913 27925 :=
    scanned GP027P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_10 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 81 27926 27938 :=
    scanned GP027P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_11 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 81 27939 27951 :=
    scanned GP027P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_12 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 81 27952 27964 :=
    scanned GP027P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_13 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 81 27965 27977 :=
    scanned GP027P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P081S08
