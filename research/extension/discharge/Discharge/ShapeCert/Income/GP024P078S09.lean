import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP024P078

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP024P078S09

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_14 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 24 78 24931 24943 :=
    scanned GP024P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_15 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 24 78 24944 24956 :=
    scanned GP024P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_16 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 24 78 24957 24969 :=
    scanned GP024P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_17 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 24 78 24970 24982 :=
    scanned GP024P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_18 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 24 78 24983 24995 :=
    scanned GP024P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP024P078S09
