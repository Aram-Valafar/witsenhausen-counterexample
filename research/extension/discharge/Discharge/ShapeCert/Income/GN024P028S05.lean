import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN024P028

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN024P028S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_9 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-24) 28 (-24872) (-24849) :=
    scanned GN024P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_10 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-24) 28 (-24848) (-24825) :=
    scanned GN024P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_11 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-24) 28 (-24824) (-24796) :=
    scanned GN024P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_12 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-24) 28 (-24795) (-24065) :=
    scanned GN024P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN024P028S05
