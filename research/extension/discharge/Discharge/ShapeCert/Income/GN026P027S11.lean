import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN026P027

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN026P027S11

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_12 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 27 (-26554) (-26531) :=
    scanned GN026P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_13 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 27 (-26530) (-26507) :=
    scanned GN026P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_14 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 27 (-26506) (-26483) :=
    scanned GN026P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_15 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 27 (-26482) (-26459) :=
    scanned GN026P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_16 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 27 (-26458) (-26435) :=
    scanned GN026P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN026P027S11
