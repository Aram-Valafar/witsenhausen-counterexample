import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN024P028

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN024P028S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_4 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-24) 28 (-24992) (-24969) :=
    scanned GN024P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_5 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-24) 28 (-24968) (-24945) :=
    scanned GN024P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_6 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-24) 28 (-24944) (-24921) :=
    scanned GN024P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_7 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-24) 28 (-24920) (-24897) :=
    scanned GN024P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_8 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-24) 28 (-24896) (-24873) :=
    scanned GN024P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN024P028S04
