import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN026P026

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN026P026S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_4 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 26 (-27040) (-27017) :=
    scanned GN026P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_5 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 26 (-27016) (-26993) :=
    scanned GN026P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_6 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 26 (-26992) (-26969) :=
    scanned GN026P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_7 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 26 (-26968) (-26945) :=
    scanned GN026P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_8 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 26 (-26944) (-26921) :=
    scanned GN026P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN026P026S04
