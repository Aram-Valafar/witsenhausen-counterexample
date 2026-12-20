import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP027P080

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P080S17

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_45 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27721 27733 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_46 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27734 27747 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_47 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27748 27763 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_48 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27764 27783 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_49 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27784 27809 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_50 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27810 28159 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P080S17
