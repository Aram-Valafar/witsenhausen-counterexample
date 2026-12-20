import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP026P079

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P079S11

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_15 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26307 26319 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_16 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26320 26332 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_17 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26333 26345 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_18 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26346 26358 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_19 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26359 26371 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P079S11
