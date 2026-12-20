import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP026P079

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P079S14

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_30 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26502 26514 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_31 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26515 26527 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_32 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26528 26540 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_33 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26541 26553 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_34 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26554 26566 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P079S14
