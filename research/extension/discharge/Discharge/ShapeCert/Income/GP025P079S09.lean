import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP025P079

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P079S09

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_14 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 79 25930 25942 :=
    scanned GP025P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_15 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 79 25943 25955 :=
    scanned GP025P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_16 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 79 25956 25968 :=
    scanned GP025P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_17 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 79 25969 25981 :=
    scanned GP025P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_18 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 79 25982 25994 :=
    scanned GP025P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P079S09
