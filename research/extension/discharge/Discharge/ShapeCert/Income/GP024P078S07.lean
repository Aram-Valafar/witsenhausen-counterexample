import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP024P078

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP024P078S07

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_4 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 24 78 24801 24813 :=
    scanned GP024P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_5 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 24 78 24814 24826 :=
    scanned GP024P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_6 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 24 78 24827 24839 :=
    scanned GP024P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_7 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 24 78 24840 24852 :=
    scanned GP024P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_8 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 24 78 24853 24865 :=
    scanned GP024P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP024P078S07
